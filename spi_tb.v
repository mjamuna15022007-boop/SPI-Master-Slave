`timescale 1ns / 1ps
module spi_tb;

reg clk;
reg rst;
reg start;
reg [7:0] data_in;

wire mosi;
wire sclk;
wire cs;
wire done;
wire miso;
wire [7:0] data_out;

spi_master M1 (
    .clk(clk),
    .rst(rst),
    .start(start),
    .data_in(data_in),
    .mosi(mosi),
    .sclk(sclk),
    .cs(cs),
    .done(done)
);

// Slave connection
spi_slave S1 (
    .sclk(sclk),
    .cs(cs),
    .mosi(mosi),
    .rst(rst),
    .miso(miso),
    .data_out(data_out)
);
// Clock generation
always #5 clk = ~clk;
initial
begin
    clk = 0;
    rst = 1;
    start = 0;
    data_in = 0;

    #10;
    rst = 0;

    #10;
    data_in = 8'b10101010;
    start = 1;

    #10;
    start = 0;

    wait(done == 1);


#10;
$display("Expected Data = %b", data_in);
$display("Actual Data   = %b", data_out);

if (data_out == data_in)
begin
    $display("PASS: SPI Data Transfer Successful");
end
else
begin
    $display("FAIL: SPI Data Mismatch");
end

$finish;
end
endmodule
