module ram
(
  input [11:0] address,
  input [31:0] data_in,
  output reg [31:0] data_out,
  input [3:0] write_mask,
  input write_enable,
  input clk
);

reg [7:0] storage_0 [1023:0];
reg [7:0] storage_1 [1023:0];
reg [7:0] storage_2 [1023:0];
reg [7:0] storage_3 [1023:0];

wire [9:0] a = address[11:2];

always @(posedge clk) begin
  if (write_enable && !write_mask[0]) storage_0[a] <= data_in[7:0];
  data_out[7:0] <= storage_0[a];
end
always @(posedge clk) begin
  if (write_enable && !write_mask[1]) storage_1[a] <= data_in[15:8];
  data_out[15:8] <= storage_1[a];
end
always @(posedge clk) begin
  if (write_enable && !write_mask[2]) storage_2[a] <= data_in[23:16];
  data_out[23:16] <= storage_2[a];
end
always @(posedge clk) begin
  if (write_enable && !write_mask[3]) storage_3[a] <= data_in[31:24];
  data_out[31:24] <= storage_3[a];
end

endmodule
