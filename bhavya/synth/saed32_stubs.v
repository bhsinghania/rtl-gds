// --- Sequential ---
module DFFX1_RVT (input D, input CLK, output reg Q, output QN); initial Q = 1'b0; always @(posedge CLK) Q <= #1 D; assign QN = ~Q; endmodule
module DFFX2_RVT (input D, input CLK, output reg Q, output QN); initial Q = 1'b0; always @(posedge CLK) Q <= #1 D; assign QN = ~Q; endmodule

// --- Buffers/Inverters ---
module INVX0_RVT (input A, output Y); assign Y = ~A; endmodule
module INVX1_RVT (input A, output Y); assign Y = ~A; endmodule
module INVX2_RVT (input A, output Y); assign Y = ~A; endmodule
module INVX8_RVT (input A, output Y); assign Y = ~A; endmodule
module BUFX2_RVT (input A, output Y); assign Y = A; endmodule
module NBUFFX2_RVT (input A, output Y); assign Y = A; endmodule
module NBUFFX4_RVT (input A, output Y); assign Y = A; endmodule
module NBUFFX8_RVT (input A, output Y); assign Y = A; endmodule

// --- Logic Gates ---
module AND2X1_RVT (input A1, input A2, output Y); assign Y = A1 & A2; endmodule
module AND2X4_RVT (input A1, input A2, output Y); assign Y = A1 & A2; endmodule
module AND3X1_RVT (input A1, input A2, input A3, output Y); assign Y = A1 & A2 & A3; endmodule
module AND3X2_RVT (input A1, input A2, input A3, output Y); assign Y = A1 & A2 & A3; endmodule
module AND3X4_RVT (input A1, input A2, input A3, output Y); assign Y = A1 & A2 & A3; endmodule
module AND4X1_RVT (input A1, input A2, input A3, input A4, output Y); assign Y = A1 & A2 & A3 & A4; endmodule


module OR3X1_RVT (input A1, input A2, input A3, output Y); assign Y = A1 | A2 | A3; endmodule
module OR4X1_RVT (input A1, input A2, input A3, input A4, output Y); assign Y = A1 | A2 | A3 | A4; endmodule

module NAND2X0_RVT (input A1, input A2, output Y); assign Y = ~(A1 & A2); endmodule
module NAND3X0_RVT (input A1, input A2, input A3, output Y); assign Y = ~(A1 & A2 & A3); endmodule
module NAND4X0_RVT (input A1, input A2, input A3, input A4, output Y); assign Y = ~(A1 & A2 & A3 & A4); endmodule

module NOR2X0_RVT (input A1, input A2, output Y); assign Y = ~(A1 | A2); endmodule

module NOR3X0_RVT (input A1, input A2, input A3, output Y); assign Y = ~(A1 | A2 | A3); endmodule
module NOR4X0_RVT (input A1, input A2, input A3, input A4, output Y); assign Y = ~(A1 | A2 | A3 | A4); endmodule

// --- Complex AOI / OAI / OA / AO Gates ---
module AO21X1_RVT (input A1, input A2, input A3, output Y); assign Y = (A1 & A2) | A3; endmodule
module AO21X2_RVT (input A1, input A2, input A3, output Y); assign Y = (A1 & A2) | A3; endmodule
module AO22X1_RVT (input A1, input A2, input A3, input A4, output Y); assign Y = (A1 & A2) | (A3 & A4); endmodule
module AO22X2_RVT (input A1, input A2, input A3, input A4, output Y); assign Y = (A1 & A2) | (A3 & A4); endmodule
module AO221X1_RVT (input A1, input A2, input A3, input A4, input A5, output Y); assign Y = (A1 & A2) | (A3 & A4 & A5); endmodule
module AO222X1_RVT (input A1, input A2, input A3, input A4, input A5, input A6, output Y); assign Y = (A1 & A2) | (A3 & A4) | (A5 & A6); endmodule
module AO222X2_RVT (input A1, input A2, input A3, input A4, input A5, input A6, output Y); assign Y = (A1 & A2) | (A3 & A4) | (A5 & A6); endmodule

module OA21X1_RVT (input A1, input A2, input A3, output Y); assign Y = (A1 | A2) & A3; endmodule
module OA21X2_RVT (input A1, input A2, input A3, output Y); assign Y = (A1 | A2) & A3; endmodule
module OA221X1_RVT (input A1, input A2, input A3, input A4, input A5, output Y); assign Y = (A1 | A2) & (A3 | A4) & A5; endmodule
module OA222X1_RVT (input A1, input A2, input A3, input A4, input A5, input A6, output Y); assign Y = (A1 | A2) & (A3 | A4) & (A5 | A6); endmodule

module OAI21X1_RVT (input A1, input A2, input A3, output Y); assign Y = ~((A1 | A2) & A3); endmodule
module OAI22X1_RVT (input A1, input A2, input A3, input A4, output Y); assign Y = ~((A1 | A2) & (A3 | A4)); endmodule
module AOI22X1_RVT (input A1, input A2, input A3, input A4, output Y); assign Y = ~((A1 & A2) | (A3 & A4)); endmodule

module HADDX1_RVT (input A0, input B0, output SO); assign SO = A0 ^ B0; endmodule

module AND2X2_RVT (input A1, input A2, output Y); assign Y = A1 & A2; endmodule
module OR2X1_RVT (input A1, input A2, output Y); assign Y = A1 | A2; endmodule
module NOR2X2_RVT (input A1, input A2, output Y); assign Y = ~(A1 | A2); endmodule

module OA22X1_RVT (input A1, input A2, input A3, input A4, output Y);
    assign Y = (A1 | A2) & (A3 | A4);
endmodule




