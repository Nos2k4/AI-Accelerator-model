module mul #(parameter WIDTH = 8)(
    input [WIDTH-1:0]a,
    input [WIDTH-1:0]b,
    output [2*WIDTH-1:0] product
);
assign product = a * b ;
endmodule