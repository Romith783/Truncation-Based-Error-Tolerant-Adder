`include "fa.v"

module eta511 (
    input  [15:0] A,
    input  [15:0] B,
    output [16:0] SUM
);

wire [4:0] ahigh, bhigh;
wire [10:0] alow, blow;
reg  [10:0] slow;
wire [4:0] shigh;
wire [4:0] c;

assign ahigh = A[15:11];
assign alow  = A[10:0];

assign bhigh = B[15:11];
assign blow  = B[10:0];


fa fa1(.a(ahigh[0]), .b(bhigh[0]), .cin(1'b0), .sum(shigh[0]), .cout(c[0]));
fa fa2(.a(ahigh[1]), .b(bhigh[1]), .cin(c[0]), .sum(shigh[1]), .cout(c[1]));
fa fa3(.a(ahigh[2]), .b(bhigh[2]), .cin(c[1]), .sum(shigh[2]), .cout(c[2]));
fa fa4(.a(ahigh[3]), .b(bhigh[3]), .cin(c[2]), .sum(shigh[3]), .cout(c[3]));
fa fa5(.a(ahigh[4]), .b(bhigh[4]), .cin(c[3]), .sum(shigh[4]), .cout(c[4]));

assign SUM[16]   = c[4];
assign SUM[15:11] = shigh;


integer i;
reg force_ones;

always @(*) begin
    force_ones = 1'b0;

    for (i = 10; i >= 0; i = i - 1) begin
        if (force_ones) begin
            slow[i] = 1'b1;
        end
        else begin
            slow[i] = alow[i] | blow[i];

            if (alow[i] == 1'b1 && blow[i] == 1'b1) begin
                force_ones = 1'b1;
            end
        end
    end
end

assign SUM[10:0] = slow;

endmodule
