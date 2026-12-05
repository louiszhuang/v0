module adder #(
    parameter int WIDTH = 512
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic             cin,
    output logic [WIDTH-1:0] sum,
    output logic             cout,
    output logic             overflow
);

    logic [WIDTH:0] ext_sum;

    always_comb begin
        ext_sum  = {1'b0, a} + {1'b0, b} + {{WIDTH{1'b0}}, cin};
        sum      = ext_sum[WIDTH-1:0];
        cout     = ext_sum[WIDTH];
        overflow = (a[WIDTH-1] == b[WIDTH-1]) && (sum[WIDTH-1] != a[WIDTH-1]);
    end

endmodule : adder