\m5_TLV_version 1d: tl-x.org
\m5

\SV
   m5_makerchip_module

\TLV

   // ============================================
   // ASSIGNMENT : PIPELINED ARITHMETIC CIRCUIT
   // STUDENT ID: 10463
   // OPERATION: Y = (A - B) * C
   // PIPELINE DEPTH: 4 STAGES
   // VALID CONDITION: ACCEPT INPUT EVERY CYCLE
   // ============================================

   |calc

      // ========================================
      // STAGE 0: RESET
      // ========================================
      @0
         $reset = *reset;


      // ========================================
      // STAGE 1: INPUTS AND SUBTRACTION
      // ========================================
      @1

         // Derive operands from Student ID 10463
         $A[7:0] = 8'd10;
         $B[7:0] = 8'd4;
         $C[7:0] = 8'd63;
         $D[7:0] = 8'd14;

         // D is not used in the assigned operation
         `BOGUS_USE($D)

         // Accept input every cycle after reset
         $valid_s1 = !$reset;

         // Calculate A - B
         $difference[7:0] = $A - $B;


      // ========================================
      // STAGE 2: MULTIPLICATION
      // ========================================
      @2

         // Propagate valid signal
         $valid_s2 = $valid_s1;

         // Calculate (A - B) * C
         $product[15:0] = $difference * $C;


      // ========================================
      // STAGE 3: INTERMEDIATE RESULT
      // ========================================
      @3

         // Propagate valid signal
         $valid_s3 = $valid_s2;

         // Transfer multiplication result
         $stage3_result[15:0] = $product;


      // ========================================
      // STAGE 4: FINAL OUTPUT
      // ========================================
      @4

         // Propagate valid signal
         $valid_out = $valid_s3;

         // Final arithmetic output
         $Y[15:0] = $valid_out ? $stage3_result : 16'd0;

         // Mark output as intentionally observed
         `BOGUS_USE($Y)


   // ============================================
   // SIMULATION CONTROL
   // ============================================

   *passed = *cyc_cnt > 30;
   *failed = 1'b0;

\SV
   endmodule
