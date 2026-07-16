`timescale 1ns / 1ps

module tb_AHB_top;

    // DUT Inputs
    reg HCLK;
    reg HRESET;
    reg HSEL;
    reg HWRITE;
    reg [31:0] HWDATA;
    reg [31:0] HADDR;
    reg [1:0]  HSIZE;
    reg [2:0]  HBURST;
    reg [1:0]  HTRANS;

    // DUT Outputs
    wire [31:0] HRDATA;
    wire HREADYOUT;
    wire HRESP;

    // Instantiate the AHB Slave
    AHB_top uut (
        .HCLK(HCLK),
        .HRESET(HRESET),
        .HSEL(HSEL),
        .HWRITE(HWRITE),
        .HWDATA(HWDATA),
        .HADDR(HADDR),
        .HSIZE(HSIZE),
        .HBURST(HBURST),
        .HTRANS(HTRANS),
        .HRDATA(HRDATA),
        .HREADYOUT(HREADYOUT),
        .HRESP(HRESP)
    );

    // Clock Generation (100 MHz)
    initial begin
        HCLK = 0;
        forever #5 HCLK = ~HCLK;
    end

    // Test Sequence
    initial begin
        // 1. Initialize Default States
        HRESET = 0;
        HSEL = 0;
        HWRITE = 0;
        HWDATA = 0;
        HADDR = 0;
        HSIZE = 0;
        HBURST = 0;
        HTRANS = 0;

        // 2. Release Reset
        #15;
        HRESET = 1;

        // =====================================================
        // TRANSACTION 1: 32-BIT WRITE to Address 0x10
        // =====================================================
        
        // -- CYCLE 1: Address Phase --
        @(posedge HCLK);
        #2;              // Offset inputs to mimic clock-to-Q delay
        HSEL = 1;
        HTRANS = 2'b10;  // NONSEQ (Valid transfer)
        HWRITE = 1;      // 1 = Write
        HADDR = 32'h0000_0010;
        HSIZE = 2'b10;   // 32-bit word
        
        // -- CYCLE 2: Data Phase --
        @(posedge HCLK);
        #2; 
        HSEL = 0;        // Deselect bus 
        HTRANS = 2'b00;  // IDLE
        HWRITE = 0;
        HWDATA = 32'hAABBCCDD; // Master puts data on the bus

        // -- CLEAR --
        @(posedge HCLK);
        #2;
        HWDATA = 32'h0;  // Clear bus to prove data was latched
        
        // Let the bus sit idle for one cycle
        @(posedge HCLK);

        // =====================================================
        // TRANSACTION 2: 32-BIT READ from Address 0x10
        // =====================================================
        
        // -- CYCLE 1: Address Phase --
        @(posedge HCLK);
        #2;
        HSEL = 1;
        HTRANS = 2'b10;  // NONSEQ
        HWRITE = 0;      // 0 = Read
        HADDR = 32'h0000_0010;
        HSIZE = 2'b10;   // 32-bit word

        // -- CYCLE 2: Data Phase --
        @(posedge HCLK);
        #2;
        HSEL = 0;
        HTRANS = 2'b00;  // IDLE

        // Wait one more clock edge for the Slave to output HRDATA
        @(negedge HCLK);
        #2;              // Strobe slightly after the edge for a clean read
        
        // 3. Automated Verification
        if (HRDATA == 32'hAABBCCDD) begin
            $display("-------------------------------------------------");
            $display(" SUCCESS: Read Data Matches Written Data!");
            $display(" Expected: %h | Got: %h", 32'hAABBCCDD, HRDATA);
            $display("-------------------------------------------------");
        end else begin
            $display("-------------------------------------------------");
            $display(" ERROR: Data Mismatch!");
            $display(" Expected: %h | Got: %h", 32'hAABBCCDD, HRDATA);
            $display("-------------------------------------------------");
        end

        #20 $finish;
    end

    // Dump waveforms for Verdi
    //initial begin
        //$fsdbDumpfile("ahb_wave.fsdb");
        //$fsdbDumpvars(0, tb_AHB_top);
    //end

endmodule
