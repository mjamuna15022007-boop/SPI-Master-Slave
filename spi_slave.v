`timescale 1ns / 1ps

module spi_slave(
    input sclk,
    input cs,
    input mosi,
    input rst,
    output reg miso,
    output reg [7:0] data_out
);
reg [7:0] shift_reg;
reg [3:0] count;

always @(posedge sclk or posedge rst)
begin
    if (rst)
    begin
        shift_reg <= 0;
        data_out <= 0;
        count <= 0;
    end
    else if (cs == 0)
    begin
        shift_reg <= {shift_reg[6:0],mosi};
        count <= count + 1;

        if (count == 7)
        begin
            data_out <= {shift_reg[6:0],mosi};
            count <= 0;
        end
    end
end

always @(*)
begin
    if (cs == 0)
        miso = 1'b0;
    else
        miso = 1'b0;
end
endmodule
