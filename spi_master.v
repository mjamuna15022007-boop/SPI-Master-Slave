timescale 1ns / 1ps
module spi_master(
    input clk,
    input rst,
    input start,
    input [7:0] data_in,

    output reg mosi,
    output reg sclk,
    output reg cs,
    output reg done
);
reg [7:0] shift_reg;
reg [3:0] count;
always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        sclk <= 0;
        cs <= 1;
        mosi <= 0;
        done <= 0;
        count <= 0;
        shift_reg <= 0;
    end
       else if (start && cs == 1)
    begin
        cs <= 0;
        mosi <= data_in[7];                 // first bit munnadiye ready
        shift_reg <= {data_in[6:0], 1'b0};
        count <= 0;
        done <= 0;
    end
    else if (cs == 0)
    begin
        sclk <= ~sclk;

        if (sclk == 0)                      // rising edge: slave sample pannum
            count <= count + 1;
        else if (count == 8)                // 8 bits over
        begin
            cs <= 1;
            done <= 1;
        end
        else                                // falling edge: next bit
        begin
            mosi <= shift_reg[7];
            shift_reg <= {shift_reg[6:0], 1'b0};
        end
    end
end
endmodule
