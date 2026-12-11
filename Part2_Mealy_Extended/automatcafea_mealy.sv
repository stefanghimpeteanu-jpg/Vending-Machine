`timescale 1ns / 1ps

module automatcafea_mealy (
    input logic clk,
    input logic rst,
    input logic in_50_b,
    input logic in_100_b,
    output logic give_cioco
);

    localparam Q0 = 3'b000;
    localparam Q1 = 3'b001;
    localparam Q2 = 3'b010;
    localparam Q3 = 3'b011;
    localparam Q4 = 3'b100;

    logic [2:0] state, state_next;
    logic [1:0] insert_sum;

    assign insert_sum = (in_50_b ? 2'd1 : 2'd0) + (in_100_b ? 2'd2 : 2'd0);

    always_comb begin
        state_next = state;
        give_cioco = 1'b0;

        if (state + insert_sum >= 4'd5) begin
            give_cioco = 1'b1;
            case ((state + insert_sum) - 4'd5)
                4'd0: state_next = Q0;
                4'd1: state_next = Q1;
                4'd2: state_next = Q2;
                default: state_next = Q0;
            endcase
        end 
        else begin
            case (state + insert_sum)
                4'd0: state_next = Q0;
                4'd1: state_next = Q1;
                4'd2: state_next = Q2;
                4'd3: state_next = Q3;
                4'd4: state_next = Q4;
                default: state_next = Q0;
            endcase
        end
    end

    always_ff @(posedge clk) begin
        if (rst) state <= Q0;
        else     state <= state_next;
    end

endmodule