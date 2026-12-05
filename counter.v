module counter #(
    parameter int WIDTH = 8
) (
    input  logic             clk,
    input  logic             rst_n,
    output logic [WIDTH-1:0] count
);

    logic [WIDTH-1:0] next_count;
    adder #(
        .WIDTH (WIDTH)
    ) counter_adder (
        .a     (count),
        .b     ({{(WIDTH-1){1'b0}}, 1'b1}),
        .cin   (1'b0),
        .sum   (next_count),
        .cout  (),
        .overflow ()
    );
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= '0;
            $display("[%0t] Counter reset...", $time);
        end
        else
            count <= next_count;        
    end

endmodule

