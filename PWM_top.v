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


module PWM_top(
        input clk,
        input enable,
        input [7:0] duty_cycle,
        output reg pwm_signal);
        
        wire [7:0] w_count;
        pwm_counter counter( .clk(clk),.enable(enable),.count(w_count));
        pwm_generator generator(.enable(enable),.duty_cycle(duty_cycle),.count(w_count),.pwm_signal(pwm_signal));
        
endmodule
