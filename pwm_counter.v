`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 12:17:15
// Design Name: 
// Module Name: pwm_counter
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


module pwm_counter(
        input clk,
        input enable,
        output reg [7:0]count);
        
        always @(posedge clk) begin
            if(enable) count<=count+1;
            else count<=0;
            end
            
endmodule
