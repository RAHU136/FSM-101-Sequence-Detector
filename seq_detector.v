module seq_detector(
    input clk,
    input rst,
    input din,
    output reg y
);

reg [1:0] state;

parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        state <= S0;
        y <= 0;
    end
    else
    begin
        case(state)

            S0:
            begin
                y <= 0;
                if(din)
                    state <= S1;
                else
                    state <= S0;
            end

            S1:
            begin
                y <= 0;
                if(din)
                    state <= S1;
                else
                    state <= S2;
            end

            S2:
            begin
                y <= 0;
                if(din)
                    state <= S3;
                else
                    state <= S0;
            end

            S3:
            begin
                y <= 1;
                if(din)
                    state <= S1;
                else
                    state <= S2;
          end

     endcase
 end
end
endmodule

