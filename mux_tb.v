`timescale 1ns / 1ps

module mux_tb(

    );
    
    reg [7:0] in;
    reg [2:0] sel;
    wire out;
    
     mux_8_1 dut (.in(in), .sel(sel), .out(out));
     initial begin
     
     $monitor ("in=%b sel=%b out=%b", in, sel, out);
     
     in = 8'b10101010;
     sel = 3'b000; #10;
     sel = 3'b001; #10;
     sel = 3'b010; #10;
     sel = 3'b011; #10;
     sel = 3'b100; #10;
     sel = 3'b101; #10;
     sel = 3'b110; #10;
     sel = 3'b111; #10;
     
     in = 8'b00001111;
     sel = 3'b000; #10;
     sel = 3'b001; #10;
     sel = 3'b010; #10;
     sel = 3'b011; #10;
     sel = 3'b100; #10;
     sel = 3'b101; #10;
     sel = 3'b110; #10;
     sel = 3'b111; #10;
     
     $finish;
  end
endmodule
