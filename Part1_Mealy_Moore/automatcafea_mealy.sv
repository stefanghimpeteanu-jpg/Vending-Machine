`timescale 1ns / 1ps

module automatcafea_mealy(
    input logic clk,rst,in_50b,in_1leu,
    output logic give_cioco
    );

localparam stare0=3'd0,stare1=3'd1,stare2=3'd2,stare3=3'd3,stare4=3'd4;
logic [2:0] stare,stare_next;

always_ff @(posedge clk) begin
    if(rst==1'b1) begin 
        stare<=stare0; 
    end
    else begin 
        stare<=stare_next; 
    end
end

always_comb begin 
    stare_next=stare;
    give_cioco=1'b0;
    case(stare)
        stare0: begin 
            if(in_50b==1 && in_1leu==1) begin stare_next=stare3; end 
            else if(in_1leu==1) begin stare_next=stare2; end 
            else if(in_50b==1) begin stare_next=stare1; end 
        end
        stare1: begin 
            if(in_50b==1 && in_1leu==1) begin stare_next=stare4; end 
            else if(in_1leu==1) begin stare_next=stare3; end 
            else if(in_50b==1) begin stare_next=stare2; end 
        end
        stare2: begin 
            if(in_50b==1 && in_1leu==1) begin stare_next=stare0; give_cioco=1'b1; end 
            else if(in_1leu==1) begin stare_next=stare4; end 
            else if(in_50b==1) begin stare_next=stare3; end 
        end
        stare3: begin 
            if(in_50b==1 && in_1leu==1) begin stare_next=stare1; give_cioco=1'b1; end 
            else if(in_1leu==1) begin stare_next=stare0; give_cioco=1'b1; end 
            else if(in_50b==1) begin stare_next=stare4; end 
        end
        stare4: begin 
            if(in_50b==1 && in_1leu==1) begin stare_next=stare2; give_cioco=1'b1; end 
            else if(in_1leu==1) begin stare_next=stare1; give_cioco=1'b1; end 
            else if(in_50b==1) begin stare_next=stare0; give_cioco=1'b1; end 
        end
        default: stare_next = stare0;
    endcase
end

endmodule
