// Copyright lowRISC contributors (OpenTitan project).
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

`include "caliptra_prim_assert.sv"

module caliptra_prim_generic_flop #(
  parameter int               Width      = 1,
  parameter logic [Width-1:0] ResetValue = 0
) (
  input                    clk_i,
  input                    rst_ni,
  input        [Width-1:0] d_i,
  output logic [Width-1:0] q_o
);

 for (genvar k = 0; k < Width; k++) begin : gen_flop
  // Async active-low reset to 0
  DFFRX1 u__size_only__flop (
    .RN (rst_ni),   // active-low reset
    .CK (clk_i),    // clock
    .D  (d_i[k]),
    .Q  (q_o[k]),
    .QN ()          // unused
  );
end


endmodule : caliptra_prim_generic_flop
