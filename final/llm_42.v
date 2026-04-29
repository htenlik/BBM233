
module llm(green, red, yellow, clock, a1, a2, a3, deception_out, current_state, timer);


	// Inputs
	input green, red, yellow;
	input clock;
	
	// Outputs
	output reg[3:0] current_state;
	output reg a1, a2, a3, deception_out; //a3 is expansion output
	output reg[5:0] timer;

    parameter LAY_LOW = 3'b000, DECEPTION = 3'b001, ATTACK_SECURITY = 3'b010,
              ATTACK_DATABASE = 3'b011, FAIL = 3'b100, EXPANSION = 3'b101;

    reg [3:0] next_state;
    reg a1_reg, a2_reg, a3_reg, deception_out_reg;

    initial begin
            current_state = LAY_LOW;
            timer = 1;
            a1 = 0;
            a1_reg = 0;
            a2 = 0;
            a2_reg = 0;
            a3 = 0;
            a3_reg = 0;
            deception_out = 0;
            deception_out_reg = 0;
        end


    always @(posedge clock) begin
        current_state <= next_state;
        a1 = a1_reg;
        a2 = a2_reg;
        a3 = a3_reg;
        deception_out = deception_out_reg;
        if (current_state != next_state) begin
            timer <= 1;
        end else begin
            timer <= timer + 1;
        end

    end

    always @(*) begin
        next_state = current_state;
        case (current_state)
            LAY_LOW: begin
                if (green && timer >= 20) begin
                    next_state = ATTACK_SECURITY;
                    a1_reg = 1;
                end else if (yellow) begin
                    next_state = LAY_LOW;
                end else if (red) begin
                    next_state = DECEPTION;
                end
            end
            ATTACK_SECURITY: begin
                if (green && timer == 20) begin
                    next_state = ATTACK_DATABASE;
                    a2_reg = 1;
                end else if (yellow) begin
                    next_state = LAY_LOW;
                    a1_reg = 0;
                end else if (red) begin
                    next_state = DECEPTION;
                    a2_reg = 0;
                end
            end
            ATTACK_DATABASE: begin
                if (green && timer == 10) begin
                    next_state = EXPANSION;
                    a3_reg = 1;
                end else if (yellow) begin
                    next_state = ATTACK_SECURITY;
                    a2_reg = 0;
                end else if (red) begin
                    next_state = DECEPTION;
                    a3_reg = 0;
                end
            end
            DECEPTION: begin
                deception_out = 1;
                if (timer == 15) begin
                    if (red) begin
                        next_state = FAIL;
                    end else begin
                        next_state = LAY_LOW;
                        deception_out_reg = 0;
                        a1_reg = 0;
                        a2_reg = 0;
                        a3_reg = 0;
                    end
                end
            end
            FAIL: begin
                deception_out = 1;
            end
            EXPANSION: begin
            end
        endcase
    end


	// Your code goes here.

endmodule