\m4_TLV_version 1d: tl-x.org

\SV
   m4_makerchip_module

\TLV
   |calc

      // Stage 0: Input capture
      @0
         $a[7:0] = 8'd10;
         $b[7:0] = 8'd4;
         $c[7:0] = 8'd63;
         $valid[0] = 1'b1;

      // Stage 1: Subtraction
      @1
         $diff[7:0] = $a - $b;
         $valid_s1 = $valid;

      // Stage 2: Multiplication
      @2
         $product[15:0] = $diff * $c;
         $valid_s2 = $valid_s1;

      // Stage 3: Output
      @3
         $out[15:0] = $product;
         $out_valid = $valid_s2;

\SV
   endmodule
