task automatic multiply(input real real_a, input real img_a, input real real_b, input real img_b,
                        output real real_out, output real img_out);
  real_out = (real_a * real_b) - (img_a * img_b);
  img_out  = (real_a * img_b) + (real_b * img_a);
endtask

module fft (
    input  real inp_real0,
    input  real inp_real1,
    input  real inp_real2,
    input  real inp_real3,
    input  real inp_real4,
    input  real inp_real5,
    input  real inp_real6,
    input  real inp_real7,
    input  real inp_img0,
    input  real inp_img1,
    input  real inp_img2,
    input  real inp_img3,
    input  real inp_img4,
    input  real inp_img5,
    input  real inp_img6,
    input  real inp_img7,
    output real out_real0,
    output real out_real1,
    output real out_real2,
    output real out_real3,
    output real out_real4,
    output real out_real5,
    output real out_real6,
    output real out_real7,
    output real out_img0,
    output real out_img1,
    output real out_img2,
    output real out_img3,
    output real out_img4,
    output real out_img5,
    output real out_img6,
    output real out_img7
);

  real inp_real[0:7];
  real inp_img[0:7];
  real out_real[0:7];
  real out_img[0:7];

  real twiddle_real[0:3];
  real twiddle_img[0:3];

  initial begin
    twiddle_real[0] = 1.0;
    twiddle_img[0]  = 0.0;
    twiddle_real[1] = 0.7071;
    twiddle_img[1]  = -0.7071;
    twiddle_real[2] = 0.0;
    twiddle_img[2]  = -1.0;
    twiddle_real[3] = -0.7071;
    twiddle_img[3]  = -0.7071;
  end

  real X_real[0:7];
  real X_img[0:7];
  real X_real_prev[0:7];
  real X_img_prev[0:7];

  integer idx;

  always @(inp_real0, inp_real1, inp_real2, inp_real3, inp_real4, inp_real5, inp_real6, inp_real7,
           inp_img0,  inp_img1,  inp_img2,  inp_img3,  inp_img4,  inp_img5,  inp_img6,  inp_img7) begin
    inp_real[0] = inp_real0;
    inp_real[1] = inp_real1;
    inp_real[2] = inp_real2;
    inp_real[3] = inp_real3;
    inp_real[4] = inp_real4;
    inp_real[5] = inp_real5;
    inp_real[6] = inp_real6;
    inp_real[7] = inp_real7;
    inp_img[0]  = inp_img0;
    inp_img[1]  = inp_img1;
    inp_img[2]  = inp_img2;
    inp_img[3]  = inp_img3;
    inp_img[4]  = inp_img4;
    inp_img[5]  = inp_img5;
    inp_img[6]  = inp_img6;
    inp_img[7]  = inp_img7;
  end

  always @(inp_real[0], inp_real[1], inp_real[2], inp_real[3], inp_real[4], inp_real[5], inp_real[6], inp_real[7],
           inp_img[0],  inp_img[1],  inp_img[2],  inp_img[3],  inp_img[4],  inp_img[5],  inp_img[6],  inp_img[7]) begin

    // 2 point fft
    X_real[0] = inp_real[0] + inp_real[4];
    X_real[1] = inp_real[0] - inp_real[4];
    X_real[2] = inp_real[2] + inp_real[6];
    X_real[3] = inp_real[2] - inp_real[6];
    X_real[4] = inp_real[1] + inp_real[5];
    X_real[5] = inp_real[1] - inp_real[5];
    X_real[6] = inp_real[3] + inp_real[7];
    X_real[7] = inp_real[3] - inp_real[7];

    X_img[0]  = inp_img[0] + inp_img[4];
    X_img[1]  = inp_img[0] - inp_img[4];
    X_img[2]  = inp_img[2] + inp_img[6];
    X_img[3]  = inp_img[2] - inp_img[6];
    X_img[4]  = inp_img[1] + inp_img[5];
    X_img[5]  = inp_img[1] - inp_img[5];
    X_img[6]  = inp_img[3] + inp_img[7];
    X_img[7]  = inp_img[3] - inp_img[7];

    for (idx = 0; idx < 8; idx = idx + 1) begin
      X_real_prev[idx] = X_real[idx];
      X_img_prev[idx]  = X_img[idx];
    end

    // 4 Point FFT
    multiply(X_real[3], X_img[3], twiddle_real[2], twiddle_img[2], X_real_prev[3], X_img_prev[3]);
    multiply(X_real[7], X_img[7], twiddle_real[2], twiddle_img[2], X_real_prev[7], X_img_prev[7]);

    X_real[0] = X_real_prev[0] + X_real_prev[2];
    X_real[1] = X_real_prev[1] + X_real_prev[3];
    X_real[2] = X_real_prev[0] - X_real_prev[2];
    X_real[3] = X_real_prev[1] - X_real_prev[3];
    X_real[4] = X_real_prev[4] + X_real_prev[6];
    X_real[5] = X_real_prev[5] + X_real_prev[7];
    X_real[6] = X_real_prev[4] - X_real_prev[6];
    X_real[7] = X_real_prev[5] - X_real_prev[7];

    X_img[0]  = X_img_prev[0] + X_img_prev[2];
    X_img[1]  = X_img_prev[1] + X_img_prev[3];
    X_img[2]  = X_img_prev[0] - X_img_prev[2];
    X_img[3]  = X_img_prev[1] - X_img_prev[3];
    X_img[4]  = X_img_prev[4] + X_img_prev[6];
    X_img[5]  = X_img_prev[5] + X_img_prev[7];
    X_img[6]  = X_img_prev[4] - X_img_prev[6];
    X_img[7]  = X_img_prev[5] - X_img_prev[7];

    for (idx = 0; idx < 8; idx = idx + 1) begin
      X_real_prev[idx] = X_real[idx];
      X_img_prev[idx]  = X_img[idx];
    end

    // 8 Point FFT
    multiply(X_real[5], X_img[5], twiddle_real[1], twiddle_img[1], X_real_prev[5], X_img_prev[5]);
    multiply(X_real[6], X_img[6], twiddle_real[2], twiddle_img[2], X_real_prev[6], X_img_prev[6]);
    multiply(X_real[7], X_img[7], twiddle_real[3], twiddle_img[3], X_real_prev[7], X_img_prev[7]);

    X_real[0] = X_real_prev[0] + X_real_prev[4];
    X_real[1] = X_real_prev[1] + X_real_prev[5];
    X_real[2] = X_real_prev[2] + X_real_prev[6];
    X_real[3] = X_real_prev[3] + X_real_prev[7];
    X_real[4] = X_real_prev[0] - X_real_prev[4];
    X_real[5] = X_real_prev[1] - X_real_prev[5];
    X_real[6] = X_real_prev[2] - X_real_prev[6];
    X_real[7] = X_real_prev[3] - X_real_prev[7];

    X_img[0]  = X_img_prev[0] + X_img_prev[4];
    X_img[1]  = X_img_prev[1] + X_img_prev[5];
    X_img[2]  = X_img_prev[2] + X_img_prev[6];
    X_img[3]  = X_img_prev[3] + X_img_prev[7];
    X_img[4]  = X_img_prev[0] - X_img_prev[4];
    X_img[5]  = X_img_prev[1] - X_img_prev[5];
    X_img[6]  = X_img_prev[2] - X_img_prev[6];
    X_img[7]  = X_img_prev[3] - X_img_prev[7];

    for (idx = 0; idx < 8; idx = idx + 1) begin
      out_real[idx] = X_real[idx];
      out_img[idx]  = X_img[idx];
    end
  end

  assign out_real0 = out_real[0];
  assign out_real1 = out_real[1];
  assign out_real2 = out_real[2];
  assign out_real3 = out_real[3];
  assign out_real4 = out_real[4];
  assign out_real5 = out_real[5];
  assign out_real6 = out_real[6];
  assign out_real7 = out_real[7];
  assign out_img0  = out_img[0];
  assign out_img1  = out_img[1];
  assign out_img2  = out_img[2];
  assign out_img3  = out_img[3];
  assign out_img4  = out_img[4];
  assign out_img5  = out_img[5];
  assign out_img6  = out_img[6];
  assign out_img7  = out_img[7];

endmodule
