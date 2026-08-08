`timescale 1ns/1ps
module tb_fft;
  real inp_real[0:7];
  real inp_img [0:7];
  real out_real[0:7];
  real out_img [0:7];

  fft dut (
    .inp_real0(inp_real[0]), .inp_real1(inp_real[1]), .inp_real2(inp_real[2]), .inp_real3(inp_real[3]),
    .inp_real4(inp_real[4]), .inp_real5(inp_real[5]), .inp_real6(inp_real[6]), .inp_real7(inp_real[7]),
    .inp_img0(inp_img[0]),   .inp_img1(inp_img[1]),   .inp_img2(inp_img[2]),   .inp_img3(inp_img[3]),
    .inp_img4(inp_img[4]),   .inp_img5(inp_img[5]),   .inp_img6(inp_img[6]),   .inp_img7(inp_img[7]),
    .out_real0(out_real[0]), .out_real1(out_real[1]), .out_real2(out_real[2]), .out_real3(out_real[3]),
    .out_real4(out_real[4]), .out_real5(out_real[5]), .out_real6(out_real[6]), .out_real7(out_real[7]),
    .out_img0(out_img[0]),   .out_img1(out_img[1]),   .out_img2(out_img[2]),   .out_img3(out_img[3]),
    .out_img4(out_img[4]),   .out_img5(out_img[5]),   .out_img6(out_img[6]),   .out_img7(out_img[7])
  );

  task automatic print_result(input string test_name);
    integer k;
    begin
      $display("---------------------------------------------------------");
      $display("Test: %s", test_name);
      $display(" idx |   in_real   in_img   |   out_real   out_img");
      for (k = 0; k < 8; k = k + 1) begin
        $display(" %0d   | %9.4f  %8.4f  | %10.4f  %10.4f",
                  k, inp_real[k], inp_img[k], out_real[k], out_img[k]);
      end
    end
  endtask

  initial begin
    integer n;
    for (n = 0; n < 8; n = n + 1) begin inp_real[n]=0.0; inp_img[n]=0.0; end
    inp_real[0] = 1.0;
    #1; print_result("Impulse (delta) input");

    for (n = 0; n < 8; n = n + 1) begin inp_real[n]=1.0; inp_img[n]=0.0; end
    #1; print_result("DC (all ones) input");

    for (n = 0; n < 8; n = n + 1) begin inp_real[n]=n; inp_img[n]=0.0; end
    #1; print_result("Ramp input 0..7");

    $display("===========================================================");
    $finish;
  end
endmodule
