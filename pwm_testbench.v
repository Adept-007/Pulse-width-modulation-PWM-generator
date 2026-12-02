`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 12:11:02
// Design Name: 
// Module Name: pwm_testbench
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module testbench();
reg clk=0;
reg enable=0;
reg [7:0] duty_cycle=0;
wire pwm_signal;
integer i;
always #1 clk=~clk;
PWM_top pwm_DUT(.clk(clk),.enable(enable),.duty_cycle(duty_cycle),.pwm_signal(pwm_signal));
initial begin
    #10 enable<=1;
        duty_cycle<=8'h1A;
        for(i=1;i<=9;i=i+1) begin
         #1023 duty_cycle=(i*256)/10;
         end
    #10 $finish;
         end
 initial begin
    $dumpfile("testbench.vcd");
    $dumpvars(0,testbench);
    end
       
endmodule
