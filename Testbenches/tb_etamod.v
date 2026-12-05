`include "addermod88.v" 

module testbench();

    reg [15:0] A, B;
    wire [16:0] Sum;
    reg clk;

    
    etamod88 dut (
        .A(A),
        .B(B),
        .SUM(Sum)
    );

    
    always #5 clk = ~clk;

    initial begin
        
        clk = 0;
        A = 0;
        B = 0;

        
        $monitor("Time = %0t | A = %d | B = %d | SUM = %d | ", $time, A, B, Sum);

        #10;
        
        A = 16'b1011001110011010;
        B = 16'b0110100100010011;

        #10;
        
        A = 16'b0000000010000000;
        B = 16'b0000000010000000;

        #10;
        
        A = 16'b1111111100001111;
        B = 16'b0000000000000001;

        #10;
        
        $finish; 
    end

endmodule