`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 12:17:15
// Design Name: 
// Module Name: pwm_generator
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


module pwm_generator(
    input clk, 
    input [7:0] count,
    input enable,
    input [7:0] duty_cycle,
    output reg pwm_signal);
    always @(posedge clk)  begin
    if(enable) 
        pwm_signal<= (count < duty_cycle);
    else pwm_signal <= 1'b0;
        end
   
endmodule
