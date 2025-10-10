module MAC #(parameter WIDTH = 8)(
    input clk, rst,
    input [WIDTH-1:0] a, b,
    output reg [2*WIDTH-1:0] acc
);
    wire [2*WIDTH-1:0 ] product;
    
        mul m1 (
        .a(a),
        .b(b),
        .product(product));

    always @(posedge clk or posedge rst) begin
        if (rst)
            acc <= 0;
        else
            acc <= acc + (product);
    end
endmodule
