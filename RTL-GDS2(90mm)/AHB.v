`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.07.2026 11:38:24
// Design Name: 
// Module Name: AHB_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module AHB_top(
input HCLK,
input HRESET,
input HSEL,
input HWRITE,
input [31:0] HWDATA,
input [31:0] HADDR,
input [1:0] HSIZE,
input [2:0] HBURST,
input [1:0] HTRANS,
output reg [31:0] HRDATA,
output reg HREADYOUT,
output reg HRESP
    );
    

reg [7:0] mem [255:0];
reg [31:0] addr;
reg write_phase;
reg read_phase;
reg [1:0] size;

always@(*) begin
    if(read_phase && HRESET) begin
        case(size)
            2'b00: HRDATA = {24'b0,mem[addr]};
            2'b01: HRDATA = {16'b0,mem[addr],mem[addr+1]};
            2'b10: HRDATA = {mem[addr],mem[addr+1],mem[addr+2],mem[addr+3]};
            default : HRDATA = 0;                
        endcase
    end else HRDATA = 0; 
end

always@(posedge HCLK or negedge HRESET) begin
        if(!HRESET) begin
            HREADYOUT <= 1;
            HRESP <= 0;
            size <= 0;
            addr <= 0;
        end else begin
            if(write_phase) begin
                case(size)
                2'b00: mem[addr] <= HWDATA[7:0];
                2'b01: begin mem[addr] <= HWDATA[15:8]; mem[addr+1] <= HWDATA[7:0]; end
                2'b10: begin mem[addr] <= HWDATA[31:24]; mem[addr+1] <= HWDATA[23:16]; mem[addr+2] <= HWDATA[15:8]; mem[addr+3] <= HWDATA[7:0]; end
                default :  ;
                endcase
            end 
            if(HSEL) begin
                if(HTRANS[1]) begin
                     addr <= HADDR;
                     size <= HSIZE;
                     write_phase <= HWRITE;
                     read_phase <= !HWRITE;
                end else begin  write_phase <= 0; read_phase <= 0; end   
            end else begin  write_phase <= 0; read_phase <= 0; end  
        end 
    end    
endmodule

