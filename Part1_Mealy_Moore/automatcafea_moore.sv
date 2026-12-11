`timescale 1ns / 1ps

module automatcafea_moore (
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
    localparam Q5 = 3'b101;
    localparam Q6 = 3'b110;
    localparam Q7 = 3'b111;

    logic [2:0] state, state_next;

    always_comb begin
        state_next = state;
        case (state)
            Q5: state_next = Q0;
            Q6: state_next = Q1;
            Q7: state_next = Q2;

            Q0: begin
                if (in_100_b && in_50_b) state_next = Q3;
                else if (in_100_b)       state_next = Q2;
                else if (in_50_b)        state_next = Q1;
            end
            
            Q1: begin
                if (in_100_b && in_50_b) state_next = Q4;
                else if (in_100_b)       state_next = Q3;
                else if (in_50_b)        state_next = Q2;
            end
            
            Q2: begin
                if (in_100_b && in_50_b) state_next = Q5;
                else if (in_100_b)       state_next = Q4;
                else if (in_50_b)        state_next = Q3;
            end
            
            Q3: begin
                if (in_100_b && in_50_b) state_next = Q6;
                else if (in_100_b)       state_next = Q5;
                else if (in_50_b)        state_next = Q4;
            end
            
            Q4: begin
                if (in_100_b && in_50_b) state_next = Q7;
                else if (in_100_b)       state_next = Q6;
                else if (in_50_b)        state_next = Q5;
            end

            default: state_next = Q0;
        endcase
    end
    
    always_ff @(posedge clk) begin
        if (rst) begin
            state <= Q0;
        end
        else begin    
            state <= state_next;
        end
    end

    assign give_cioco = (state == Q5) || (state == Q6) || (state == Q7);

endmodule
