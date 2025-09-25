 
****************************************
Report : resources
Design : NN
Version: R-2020.09
Date   : Sun Mar 19 00:16:51 2023
****************************************


Resource Report for this hierarchy in file ./../01_RTL/NN.v
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| lt_x_2         | DW_cmp         | width=4    | lt_96 (NN.v:96)            |
| lte_x_3        | DW_cmp         | width=4    | lte_116 (NN.v:116)         |
| lte_x_4        | DW_cmp         | width=4    | lte_122 (NN.v:122)         |
| lte_x_5        | DW_cmp         | width=4    | lte_130 (NN.v:130)         |
| gte_x_24       | DW_cmp         | width=4    | gte_177 (NN.v:177)         |
| rem_25         | DW_div_uns     | a_width=4  | rem_181 (NN.v:181)         |
|                |                | b_width=2  |                            |
| div_26         | DW_div_uns     | a_width=4  | div_181 (NN.v:181)         |
|                |                | b_width=2  |                            |
| add_x_30       | DW01_inc       | width=4    | add_193 (NN.v:193)         |
| add_x_32       | DW01_inc       | width=4    | add_205 (NN.v:205)         |
| add_x_34       | DW01_inc       | width=2    | add_217 (NN.v:217)         |
| add_x_37       | DW01_inc       | width=2    | add_226 (NN.v:226)         |
| add_x_40       | DW01_inc       | width=2    | add_233 (NN.v:233)         |
| add_x_43       | DW01_inc       | width=2    | add_240 (NN.v:240)         |
| add_x_47       | DW01_inc       | width=2    | add_249 (NN.v:249)         |
| add_x_50       | DW01_inc       | width=2    | add_256 (NN.v:256)         |
| add_x_54       | DW01_inc       | width=2    | add_285 (NN.v:285)         |
| add1           | DW_fp_add      | sig_width=23 | add1 (NN.v:416)          |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| MULT1          | DW_fp_mult     | sig_width=23 | MULT1 (NN.v:417)         |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| exp1           | DW_fp_exp      | sig_width=23 | exp1 (NN.v:418)          |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
|                |                | arch=2     |                            |
| add2           | DW_fp_add      | sig_width=23 | add2 (NN.v:419)          |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| recip1         | DW_fp_recip    | sig_width=23 | recip1 (NN.v:420)        |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
|                |                | faithful_round=0 |                      |
| MULT3          | DW_fp_mult     | sig_width=23 | MULT3 (NN.v:423)         |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| add3           | DW_fp_add      | sig_width=23 | add3 (NN.v:424)          |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| MULT4          | DW_fp_mult     | sig_width=23 | MULT4 (NN.v:426)         |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| add4           | DW_fp_add      | sig_width=23 | add4 (NN.v:427)          |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| MULT5          | DW_fp_mult     | sig_width=23 | MULT5 (NN.v:429)         |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| add5           | DW_fp_add      | sig_width=23 | add5 (NN.v:430)          |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
| DP_OP_77_184_6667               |            |                            |
|                | DP_OP_77_184_6667 |         |                            |
=============================================================================

Datapath Report for DP_OP_77_184_6667
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_77_184_6667    | mult_403 add_410 add_431 mult_426 mult_418 add_550  |
|                      | add_551 add_549                                     |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 9     |                                          |
| I2    | PI   | Unsigned | 26    |                                          |
| I3    | PI   | Unsigned | 28    |                                          |
| I4    | PI   | Unsigned | 14    |                                          |
| I5    | PI   | Unsigned | 14    |                                          |
| T4    | IFO  | Unsigned | 35    | I1 * I2                                  |
| T35   | IFO  | Unsigned | 21    | T4[34:14]                                |
| T6    | IFO  | Unsigned | 28    | I5 * I5                                  |
| T38   | IFO  | Unsigned | 14    | T6[27:14]                                |
| T7    | IFO  | Unsigned | 28    | I4 * T38                                 |
| T39   | IFO  | Unsigned | 14    | T7[27:14]                                |
| T40   | IFO  | Unsigned | 25    | O2[27:3]                                 |
| O1    | PO   | Unsigned | 28    | I3 + T35                                 |
| O2    | PO   | Unsigned | 28    | O1 + T39                                 |
| O3    | PO   | Unsigned | 25    | T40 + $unsigned(2'b10)                   |
| O4    | PO   | Unsigned | 25    | T40 + $unsigned(2'b11)                   |
| O5    | PO   | Unsigned | 25    | T40 + $unsigned(1'b1)                    |
==============================================================================


Resource Report for Ungrouped Hierarchy div_26
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy rem_25
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy add5
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U1             | DW_fp_addsub   | sig_width=23 | U1                       |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
=============================================================================


Resource Report for Ungrouped Hierarchy add4
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U1             | DW_fp_addsub   | sig_width=23 | U1                       |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
=============================================================================


Resource Report for Ungrouped Hierarchy add3
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U1             | DW_fp_addsub   | sig_width=23 | U1                       |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
=============================================================================


Resource Report for Ungrouped Hierarchy recip1 in file ./DW_fp_recip__rtl.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| mult_x_2       | DW_mult_uns    | a_width=25 | mult_399                   |
|                |                | b_width=9  |                            |
| mult_x_3       | DW_mult_uns    | a_width=25 | mult_552                   |
|                |                | b_width=25 |                            |
| gte_x_9        | DW_cmp         | width=9    | gte_649                    |
| eq_x_14        | DW_cmp         | width=10   | eq_650 eq_678              |
| DP_OP_79J1_130_5437             |            |                            |
|                | DP_OP_79J1_130_5437 |       |                            |
=============================================================================

Datapath Report for DP_OP_79J1_130_5437
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_79J1_130_5437  | sub_342 add_342 sub_574_ni                          |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 1     |                                          |
| O1    | PO   | Signed   | 10    | -I1 - I2 + $unsigned(10'b0011111110)     |
==============================================================================


Resource Report for Ungrouped Hierarchy add2
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U1             | DW_fp_addsub   | sig_width=23 | U1                       |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
=============================================================================


Resource Report for Ungrouped Hierarchy exp1/U2 in file ./DW_exp2__rtl.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| DP_OP_95J1_134_8617             |            |                            |
|                | DP_OP_95J1_134_8617 |       |                            |
=============================================================================

Datapath Report for DP_OP_95J1_134_8617
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_95J1_134_8617  | mult_3595 add_3595 mult_3597 add_3597 add_3600      |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 29    |                                          |
| I2    | PI   | Signed   | 27    |                                          |
| I3    | PI   | Unsigned | 56    |                                          |
| I4    | PI   | Unsigned | 26    |                                          |
| I5    | PI   | Unsigned | 53    |                                          |
| T83   | IFO  | Signed   | 57    | I1 * I2                                  |
| T84   | IFO  | Signed   | 58    | T83 + I3                                 |
| T90   | IFO  | Signed   | 32    | T84[57:26]                               |
| T85   | IFO  | Signed   | 56    | T90 * I4                                 |
| T86   | IFO  | Unsigned | 56    | T85 + I5                                 |
| T92   | IFO  | Unsigned | 28    | T86[55:28]                               |
| O1    | PO   | Unsigned | 28    | T92 + $unsigned(2'b10)                   |
==============================================================================


Resource Report for Ungrouped Hierarchy exp1 in file ./DW_fp_exp__rtl.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| mult_x_4       | DW_mult_uns    | a_width=33 | mult_219                   |
|                |                | b_width=33 |                            |
| sub_x_5        | DW01_sub       | width=9    | sub_221                    |
| gte_x_6        | DW_cmp         | width=9    | gte_232                    |
| add_x_9        | DW01_add       | width=26   | add_270                    |
| add_x_11       | DW01_inc       | width=24   | add_276_round              |
| U1             | DW01_ash       | A_width=41 | U1                         |
|                |                | SH_width=9 |                            |
| U2             | DW_exp2        | op_width=26 | U2                        |
|                |                | arch=2     |                            |
|                |                | err_range=1 |                           |
| sub_x_16       | DW01_sub       | width=10   | add_242 sub_242            |
| add_x_17       | DW01_dec       | width=2    | add_247_ni_ni sub_add_247  |
| sub_x_18       | DW01_sub       | width=26   | add_247_ni_ni sub_add_247  |
| add_x_19       | DW01_add       | width=8    | add_260 add_261            |
| add_x_20       | DW01_add       | width=10   | add_260 add_261            |
=============================================================================


Resource Report for Ungrouped Hierarchy add1
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U1             | DW_fp_addsub   | sig_width=23 | U1                       |
|                |                | exp_width=8 |                           |
|                |                | ieee_compliance=0 |                     |
=============================================================================


Resource Report for Ungrouped Hierarchy *cell*15970/UL2
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy *cell*15970/UL1
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT5 in file ./DW_fp_mult__str.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| gte_x_2        | DW_cmp         | width=9    | gte_399                    |
| gte_x_4        | DW_cmp         | width=9    | gte_401                    |
| add_x_11       | DW01_add       | width=7    | add_478_4                  |
| add_x_12       | DW01_add       | width=24   | add_526                    |
| add_x_13       | DW01_add       | width=26   | add_527                    |
| eq_x_14        | DW_cmp         | width=10   | eq_551                     |
| lt_x_21        | DW_cmp         | width=8    | lt_613                     |
| lt_x_23        | DW_cmp         | width=8    | lt_617                     |
| add_x_24       | DW01_add       | width=3    | add_620                    |
| add_x_25       | DW01_add       | width=2    | add_621_ni                 |
| UL3            | DW_lzd         | a_width=24 | UL3                        |
| UL4            | DW_lzd         | a_width=24 | UL4                        |
| UM1            | DW02_multp     | a_width=24 | UM1                        |
|                |                | b_width=24 |                            |
|                |                | out_width=50 |                          |
|                |                | verif_en=1 |                            |
| DP_OP_106_141_7736              |            |                            |
|                | DP_OP_106_141_7736 |        |                            |
| DP_OP_107_142_8092              |            |                            |
|                | DP_OP_107_142_8092 |        |                            |
=============================================================================

Datapath Report for DP_OP_106_141_7736
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_106_141_7736   | add_382_4 sub_382_3 add_385 lte_397 lt_398          |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 8     |                                          |
| T57   | IFO  | Signed   | 8     | O1[7:0]                                  |
| O1    | PO   | Signed   | 10    | I1 + I2 - $unsigned(7'b1111111)          |
| O2    | PO   | Unsigned | 8     | T57 + $unsigned(1'b1)                    |
| O3    | PO   | Signed   | 1     | O1 <= $signed(1'b0)                      |
| O4    | PO   | Signed   | 1     | O1 < $signed(1'b0)                       |
==============================================================================

Datapath Report for DP_OP_107_142_8092
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_107_142_8092   | add_533 add_566 add_567                             |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 23    |                                          |
| I2    | PI   | Unsigned | 23    |                                          |
| I3    | PI   | Unsigned | 1     |                                          |
| I4    | PI   | Unsigned | 1     |                                          |
| T68   | IFO  | Signed   | 22    | O1[21:0]                                 |
| T70   | IFO  | Signed   | 21    | O1[20:0]                                 |
| O1    | PO   | Unsigned | 23    | I1 + I2                                  |
| O2    | PO   | Unsigned | 22    | T68 + I3                                 |
| O3    | PO   | Unsigned | 21    | T70 + I4                                 |
==============================================================================


Resource Report for Ungrouped Hierarchy *cell*25948/UL2
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy *cell*25948/UL1
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT4 in file ./DW_fp_mult__str.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| gte_x_2        | DW_cmp         | width=9    | gte_399                    |
| gte_x_4        | DW_cmp         | width=9    | gte_401                    |
| add_x_11       | DW01_add       | width=7    | add_478_4                  |
| add_x_12       | DW01_add       | width=24   | add_526                    |
| add_x_13       | DW01_add       | width=26   | add_527                    |
| eq_x_14        | DW_cmp         | width=10   | eq_551                     |
| lt_x_21        | DW_cmp         | width=8    | lt_613                     |
| lt_x_23        | DW_cmp         | width=8    | lt_617                     |
| add_x_24       | DW01_add       | width=3    | add_620                    |
| add_x_25       | DW01_add       | width=2    | add_621_ni                 |
| UL3            | DW_lzd         | a_width=24 | UL3                        |
| UL4            | DW_lzd         | a_width=24 | UL4                        |
| UM1            | DW02_multp     | a_width=24 | UM1                        |
|                |                | b_width=24 |                            |
|                |                | out_width=50 |                          |
|                |                | verif_en=1 |                            |
| DP_OP_106_145_7736              |            |                            |
|                | DP_OP_106_145_7736 |        |                            |
| DP_OP_107_146_8092              |            |                            |
|                | DP_OP_107_146_8092 |        |                            |
=============================================================================

Datapath Report for DP_OP_106_145_7736
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_106_145_7736   | add_382_4 sub_382_3 add_385 lte_397 lt_398          |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 8     |                                          |
| T57   | IFO  | Signed   | 8     | O1[7:0]                                  |
| O1    | PO   | Signed   | 10    | I1 + I2 - $unsigned(7'b1111111)          |
| O2    | PO   | Unsigned | 8     | T57 + $unsigned(1'b1)                    |
| O3    | PO   | Signed   | 1     | O1 <= $signed(1'b0)                      |
| O4    | PO   | Signed   | 1     | O1 < $signed(1'b0)                       |
==============================================================================

Datapath Report for DP_OP_107_146_8092
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_107_146_8092   | add_533 add_566 add_567                             |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 23    |                                          |
| I2    | PI   | Unsigned | 23    |                                          |
| I3    | PI   | Unsigned | 1     |                                          |
| I4    | PI   | Unsigned | 1     |                                          |
| T68   | IFO  | Signed   | 22    | O1[21:0]                                 |
| T70   | IFO  | Signed   | 21    | O1[20:0]                                 |
| O1    | PO   | Unsigned | 23    | I1 + I2                                  |
| O2    | PO   | Unsigned | 22    | T68 + I3                                 |
| O3    | PO   | Unsigned | 21    | T70 + I4                                 |
==============================================================================


Resource Report for Ungrouped Hierarchy *cell*35921/UL2
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy *cell*35921/UL1
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT3 in file ./DW_fp_mult__str.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| gte_x_2        | DW_cmp         | width=9    | gte_399                    |
| gte_x_4        | DW_cmp         | width=9    | gte_401                    |
| add_x_11       | DW01_add       | width=7    | add_478_4                  |
| add_x_12       | DW01_add       | width=24   | add_526                    |
| add_x_13       | DW01_add       | width=26   | add_527                    |
| eq_x_14        | DW_cmp         | width=10   | eq_551                     |
| lt_x_21        | DW_cmp         | width=8    | lt_613                     |
| lt_x_23        | DW_cmp         | width=8    | lt_617                     |
| add_x_24       | DW01_add       | width=3    | add_620                    |
| add_x_25       | DW01_add       | width=2    | add_621_ni                 |
| UL3            | DW_lzd         | a_width=24 | UL3                        |
| UL4            | DW_lzd         | a_width=24 | UL4                        |
| UM1            | DW02_multp     | a_width=24 | UM1                        |
|                |                | b_width=24 |                            |
|                |                | out_width=50 |                          |
|                |                | verif_en=1 |                            |
| DP_OP_106_149_7736              |            |                            |
|                | DP_OP_106_149_7736 |        |                            |
| DP_OP_107_150_8092              |            |                            |
|                | DP_OP_107_150_8092 |        |                            |
=============================================================================

Datapath Report for DP_OP_106_149_7736
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_106_149_7736   | add_382_4 sub_382_3 add_385 lte_397 lt_398          |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 8     |                                          |
| T57   | IFO  | Signed   | 8     | O1[7:0]                                  |
| O1    | PO   | Signed   | 10    | I1 + I2 - $unsigned(7'b1111111)          |
| O2    | PO   | Unsigned | 8     | T57 + $unsigned(1'b1)                    |
| O3    | PO   | Signed   | 1     | O1 <= $signed(1'b0)                      |
| O4    | PO   | Signed   | 1     | O1 < $signed(1'b0)                       |
==============================================================================

Datapath Report for DP_OP_107_150_8092
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_107_150_8092   | add_533 add_566 add_567                             |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 23    |                                          |
| I2    | PI   | Unsigned | 23    |                                          |
| I3    | PI   | Unsigned | 1     |                                          |
| I4    | PI   | Unsigned | 1     |                                          |
| T68   | IFO  | Signed   | 22    | O1[21:0]                                 |
| T70   | IFO  | Signed   | 21    | O1[20:0]                                 |
| O1    | PO   | Unsigned | 23    | I1 + I2                                  |
| O2    | PO   | Unsigned | 22    | T68 + I3                                 |
| O3    | PO   | Unsigned | 21    | T70 + I4                                 |
==============================================================================


Resource Report for Ungrouped Hierarchy *cell*57824/U1 in file
        ./DW_norm_rtl.vhd.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U2             | DW01_ash       | A_width=27 | U2                         |
|                |                | SH_width=3 |                            |
=============================================================================


Resource Report for Ungrouped Hierarchy add2/U1 in file
        ./DW_fp_addsub__str.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| lt_x_1         | DW_cmp         | width=31   | lt_210                     |
| ashr_5         | DW_rightsh     | A_width=26 | srl_269_lsb_trim           |
|                |                | SH_width=8 |                            |
| ash_6          | DW_leftsh      | A_width=26 | sll_271                    |
|                |                | SH_width=8 |                            |
| ash_8          | DW_leftsh      | A_width=27 | sll_322                    |
|                |                | SH_width=6 |                            |
| add_x_9        | DW01_add       | width=5    | add_324                    |
| add_x_16       | DW01_inc       | width=23   | add_372                    |
| U2             | DW_lzd         | a_width=28 | U2                         |
| U1             | DW_norm        | a_width=27 | U1                         |
|                |                | srch_wind=3 |                           |
|                |                | exp_width=6 |                           |
|                |                | exp_ctr=0  |                            |
| DP_OP_65_157_7885               |            |                            |
|                | DP_OP_65_157_7885 |         |                            |
| DP_OP_66_158_3163               |            |                            |
|                | DP_OP_66_158_3163 |         |                            |
| DP_OP_67_159_9752               |            |                            |
|                | DP_OP_67_159_9752 |         |                            |
=============================================================================

Datapath Report for DP_OP_65_157_7885
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_65_157_7885    | sub_263 sub_add_265 add_265_ni                      |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 8     |                                          |
| T64   | IFO  | Signed   | 8     | O1[7:0]                                  |
| O1    | PO   | Signed   | 9     | I1 - I2                                  |
| O2    | PO   | Signed   | 8     | -T64 + $unsigned(8'b00000000)            |
==============================================================================

Datapath Report for DP_OP_66_158_3163
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_66_158_3163    | add_280 add_280_2                                   |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 27    |                                          |
| I2    | PI   | Unsigned | 28    |                                          |
| I3    | PI   | Unsigned | 1     |                                          |
| O1    | PO   | Unsigned | 28    | I1 + I2 + I3                             |
==============================================================================

Datapath Report for DP_OP_67_159_9752
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_67_159_9752    | add_376 sub_377                                     |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 5     |                                          |
| O1    | PO   | Unsigned | 9     | I1 + $unsigned(1'b1)                     |
| O2    | PO   | Signed   | 10    | O1 - I2                                  |
==============================================================================


Resource Report for Ungrouped Hierarchy *cell*66500/U1 in file
        ./DW_norm_rtl.vhd.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U2             | DW01_ash       | A_width=27 | U2                         |
|                |                | SH_width=3 |                            |
=============================================================================


Resource Report for Ungrouped Hierarchy add4/U1 in file
        ./DW_fp_addsub__str.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| lt_x_1         | DW_cmp         | width=31   | lt_210                     |
| ashr_5         | DW_rightsh     | A_width=26 | srl_269_lsb_trim           |
|                |                | SH_width=8 |                            |
| ash_6          | DW_leftsh      | A_width=26 | sll_271                    |
|                |                | SH_width=8 |                            |
| ash_8          | DW_leftsh      | A_width=27 | sll_322                    |
|                |                | SH_width=6 |                            |
| add_x_9        | DW01_add       | width=5    | add_324                    |
| add_x_16       | DW01_inc       | width=23   | add_372                    |
| U2             | DW_lzd         | a_width=28 | U2                         |
| U1             | DW_norm        | a_width=27 | U1                         |
|                |                | srch_wind=3 |                           |
|                |                | exp_width=6 |                           |
|                |                | exp_ctr=0  |                            |
| DP_OP_65_165_7885               |            |                            |
|                | DP_OP_65_165_7885 |         |                            |
| DP_OP_66_166_3163               |            |                            |
|                | DP_OP_66_166_3163 |         |                            |
| DP_OP_67_167_9752               |            |                            |
|                | DP_OP_67_167_9752 |         |                            |
=============================================================================

Datapath Report for DP_OP_65_165_7885
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_65_165_7885    | sub_263 sub_add_265 add_265_ni                      |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 8     |                                          |
| T64   | IFO  | Signed   | 8     | O1[7:0]                                  |
| O1    | PO   | Signed   | 9     | I1 - I2                                  |
| O2    | PO   | Signed   | 8     | -T64 + $unsigned(8'b00000000)            |
==============================================================================

Datapath Report for DP_OP_66_166_3163
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_66_166_3163    | add_280 add_280_2                                   |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 27    |                                          |
| I2    | PI   | Unsigned | 28    |                                          |
| I3    | PI   | Unsigned | 1     |                                          |
| O1    | PO   | Unsigned | 28    | I1 + I2 + I3                             |
==============================================================================

Datapath Report for DP_OP_67_167_9752
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_67_167_9752    | add_376 sub_377                                     |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 5     |                                          |
| O1    | PO   | Unsigned | 9     | I1 + $unsigned(1'b1)                     |
| O2    | PO   | Signed   | 10    | O1 - I2                                  |
==============================================================================


Resource Report for Ungrouped Hierarchy *cell*74849/U1 in file
        ./DW_norm_rtl.vhd.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U2             | DW01_ash       | A_width=27 | U2                         |
|                |                | SH_width=3 |                            |
=============================================================================


Resource Report for Ungrouped Hierarchy add3/U1 in file
        ./DW_fp_addsub__str.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| lt_x_1         | DW_cmp         | width=31   | lt_210                     |
| ashr_5         | DW_rightsh     | A_width=26 | srl_269_lsb_trim           |
|                |                | SH_width=8 |                            |
| ash_6          | DW_leftsh      | A_width=26 | sll_271                    |
|                |                | SH_width=8 |                            |
| ash_8          | DW_leftsh      | A_width=27 | sll_322                    |
|                |                | SH_width=6 |                            |
| add_x_9        | DW01_add       | width=5    | add_324                    |
| add_x_16       | DW01_inc       | width=23   | add_372                    |
| U2             | DW_lzd         | a_width=28 | U2                         |
| U1             | DW_norm        | a_width=27 | U1                         |
|                |                | srch_wind=3 |                           |
|                |                | exp_width=6 |                           |
|                |                | exp_ctr=0  |                            |
| DP_OP_65_173_7885               |            |                            |
|                | DP_OP_65_173_7885 |         |                            |
| DP_OP_66_174_3163               |            |                            |
|                | DP_OP_66_174_3163 |         |                            |
| DP_OP_67_175_9752               |            |                            |
|                | DP_OP_67_175_9752 |         |                            |
=============================================================================

Datapath Report for DP_OP_65_173_7885
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_65_173_7885    | sub_263 sub_add_265 add_265_ni                      |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 8     |                                          |
| T64   | IFO  | Signed   | 8     | O1[7:0]                                  |
| O1    | PO   | Signed   | 9     | I1 - I2                                  |
| O2    | PO   | Signed   | 8     | -T64 + $unsigned(8'b00000000)            |
==============================================================================

Datapath Report for DP_OP_66_174_3163
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_66_174_3163    | add_280 add_280_2                                   |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 27    |                                          |
| I2    | PI   | Unsigned | 28    |                                          |
| I3    | PI   | Unsigned | 1     |                                          |
| O1    | PO   | Unsigned | 28    | I1 + I2 + I3                             |
==============================================================================

Datapath Report for DP_OP_67_175_9752
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_67_175_9752    | add_376 sub_377                                     |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 5     |                                          |
| O1    | PO   | Unsigned | 9     | I1 + $unsigned(1'b1)                     |
| O2    | PO   | Signed   | 10    | O1 - I2                                  |
==============================================================================


Resource Report for Ungrouped Hierarchy *cell*83402/U1 in file
        ./DW_norm_rtl.vhd.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| U2             | DW01_ash       | A_width=27 | U2                         |
|                |                | SH_width=3 |                            |
=============================================================================


Resource Report for Ungrouped Hierarchy add5/U1 in file
        ./DW_fp_addsub__str.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| lt_x_1         | DW_cmp         | width=31   | lt_210                     |
| ashr_5         | DW_rightsh     | A_width=26 | srl_269_lsb_trim           |
|                |                | SH_width=8 |                            |
| ash_6          | DW_leftsh      | A_width=26 | sll_271                    |
|                |                | SH_width=8 |                            |
| ash_8          | DW_leftsh      | A_width=27 | sll_322                    |
|                |                | SH_width=6 |                            |
| add_x_9        | DW01_add       | width=5    | add_324                    |
| add_x_16       | DW01_inc       | width=23   | add_372                    |
| U2             | DW_lzd         | a_width=28 | U2                         |
| U1             | DW_norm        | a_width=27 | U1                         |
|                |                | srch_wind=3 |                           |
|                |                | exp_width=6 |                           |
|                |                | exp_ctr=0  |                            |
| DP_OP_65_181_7885               |            |                            |
|                | DP_OP_65_181_7885 |         |                            |
| DP_OP_66_182_3163               |            |                            |
|                | DP_OP_66_182_3163 |         |                            |
| DP_OP_67_183_9752               |            |                            |
|                | DP_OP_67_183_9752 |         |                            |
=============================================================================

Datapath Report for DP_OP_65_181_7885
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_65_181_7885    | sub_263 sub_add_265 add_265_ni                      |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 8     |                                          |
| T64   | IFO  | Signed   | 8     | O1[7:0]                                  |
| O1    | PO   | Signed   | 9     | I1 - I2                                  |
| O2    | PO   | Signed   | 8     | -T64 + $unsigned(8'b00000000)            |
==============================================================================

Datapath Report for DP_OP_66_182_3163
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_66_182_3163    | add_280 add_280_2                                   |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 27    |                                          |
| I2    | PI   | Unsigned | 28    |                                          |
| I3    | PI   | Unsigned | 1     |                                          |
| O1    | PO   | Unsigned | 28    | I1 + I2 + I3                             |
==============================================================================

Datapath Report for DP_OP_67_183_9752
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_67_183_9752    | add_376 sub_377                                     |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 5     |                                          |
| O1    | PO   | Unsigned | 9     | I1 + $unsigned(1'b1)                     |
| O2    | PO   | Signed   | 10    | O1 - I2                                  |
==============================================================================


Resource Report for Ungrouped Hierarchy add1/U1 in file
        ./DW_fp_addsub__rtl.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| lt_x_1         | DW_cmp         | width=31   | lt_183                     |
| sub_x_4        | DW01_sub       | width=8    | sub_225                    |
| ashr_5         | DW_rightsh     | A_width=26 | srl_229_lsb_trim           |
|                |                | SH_width=8 |                            |
| ash_6          | DW_leftsh      | A_width=26 | sll_231                    |
|                |                | SH_width=8 |                            |
| ash_8          | DW_leftsh      | A_width=26 | sll_251                    |
|                |                | SH_width=5 |                            |
| add_x_12       | DW01_inc       | width=23   | add_278                    |
| U1             | DW_lzd         | a_width=27 | U1                         |
| DP_OP_49J1_135_3163             |            |                            |
|                | DP_OP_49J1_135_3163 |       |                            |
| DP_OP_50J1_136_9752             |            |                            |
|                | DP_OP_50J1_136_9752 |       |                            |
=============================================================================

Datapath Report for DP_OP_49J1_135_3163
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_49J1_135_3163  | add_240 add_240_2                                   |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 27    |                                          |
| I2    | PI   | Unsigned | 28    |                                          |
| I3    | PI   | Unsigned | 1     |                                          |
| O1    | PO   | Unsigned | 28    | I1 + I2 + I3                             |
==============================================================================

Datapath Report for DP_OP_50J1_136_9752
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_50J1_136_9752  | add_281 sub_282                                     |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 5     |                                          |
| O1    | PO   | Unsigned | 9     | I1 + $unsigned(1'b1)                     |
| O2    | PO   | Signed   | 10    | O1 - I2                                  |
==============================================================================


Resource Report for Ungrouped Hierarchy MULT5/UL3
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT5/UL4
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT4/UL3
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT4/UL4
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT3/UL3
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT3/UL4
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy add2/U1/U2
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy add4/U1/U2
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy add3/U1/U2
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy add5/U1/U2
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT1/U4
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT1/U3
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Resource Report for Ungrouped Hierarchy MULT1 in file ./DW_fp_mult__rtl.v.e
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| add_x_2        | DW01_inc       | width=8    | add_333                    |
| lte_x_3        | DW_cmp         | width=10   | lte_344                    |
| gte_x_5        | DW_cmp         | width=9    | gte_354                    |
| gte_x_7        | DW_cmp         | width=9    | gte_356                    |
| mult_x_15      | DW_mult_uns    | a_width=24 | mult_452                   |
|                |                | b_width=24 |                            |
| eq_x_16        | DW_cmp         | width=10   | eq_453                     |
| lt_x_19        | DW_cmp         | width=8    | lt_474                     |
| lt_x_21        | DW_cmp         | width=8    | lt_479                     |
| add_x_22       | DW01_add       | width=24   | add_484                    |
| U1             | DW_lzd         | a_width=24 | U1                         |
| U2             | DW_lzd         | a_width=24 | U2                         |
| U3             | DW_lzd         | a_width=24 | U3                         |
| sub_x_35       | DW01_sub       | width=9    | add_330_4 sub_330_3        |
| add_x_36       | DW01_add       | width=10   | add_330_4 sub_330_3        |
=============================================================================


Resource Report for Ungrouped Hierarchy add1/U1/U1
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
=============================================================================


Implementation Report
===============================================================================
|                    |                  | Current            | Set            |
| Cell               | Module           | Implementation     | Implementation |
===============================================================================
| lt_x_2             | DW_cmp           | apparch (area)     |                |
| lte_x_3            | DW_cmp           | apparch (area)     |                |
| lte_x_4            | DW_cmp           | apparch (area)     |                |
| lte_x_5            | DW_cmp           | apparch (area)     |                |
| gte_x_24           | DW_cmp           | apparch (area)     |                |
| rem_25             | DW_div_uns       | cla                |                |
| div_26             | DW_div_uns       | cla                |                |
| add_x_30           | DW01_inc         | apparch (area)     |                |
| add_x_32           | DW01_inc         | apparch (area)     |                |
| add_x_34           | DW01_inc         | apparch (area)     |                |
| add_x_37           | DW01_inc         | apparch (area)     |                |
| add_x_40           | DW01_inc         | apparch (area)     |                |
| add_x_43           | DW01_inc         | apparch (area)     |                |
| add_x_47           | DW01_inc         | apparch (area)     |                |
| add_x_50           | DW01_inc         | apparch (area)     |                |
| add_x_54           | DW01_inc         | apparch (area)     |                |
| add1               | DW_fp_add        | rtl                |                |
| MULT1              | DW_fp_mult       | rtl                |                |
| exp1               | DW_fp_exp        | rtl                |                |
| add2               | DW_fp_add        | rtl                |                |
| recip1             | DW_fp_recip      | rtl                |                |
| MULT3              | DW_fp_mult       | str                |                |
| add3               | DW_fp_add        | rtl                |                |
| MULT4              | DW_fp_mult       | str                |                |
| add4               | DW_fp_add        | rtl                |                |
| MULT5              | DW_fp_mult       | str                |                |
| add5               | DW_fp_add        | rtl                |                |
| U1                 | DW_fp_addsub     | str                |                |
| U1                 | DW_fp_addsub     | str                |                |
| U1                 | DW_fp_addsub     | str                |                |
| mult_x_2           | DW_mult_uns      | pparch (area,speed)                 |
|                    |                  | mult_arch: benc_radix4              |
| mult_x_3           | DW_mult_uns      | pparch (area,speed)                 |
|                    |                  | mult_arch: benc_radix4              |
| gte_x_9            | DW_cmp           | apparch (area)     |                |
| eq_x_14            | DW_cmp           | apparch (area)     |                |
| U1                 | DW_fp_addsub     | str                |                |
| mult_x_4           | DW_mult_uns      | pparch (area,speed)                 |
| sub_x_5            | DW01_sub         | apparch (area)     |                |
| gte_x_6            | DW_cmp           | apparch (area)     |                |
| add_x_9            | DW01_add         | pparch (area,speed)                 |
| add_x_11           | DW01_inc         | pparch (area,speed)                 |
| U1                 | DW01_ash         | astr (area)        |                |
| U2                 | DW_exp2          | rtl                |                |
| sub_x_16           | DW01_sub         | apparch (area)     |                |
| add_x_17           | DW01_dec         | apparch (area)     |                |
| sub_x_18           | DW01_sub         | pparch (area,speed)                 |
| add_x_19           | DW01_add         | apparch (area)     |                |
| add_x_20           | DW01_add         | apparch (area)     |                |
| U1                 | DW_fp_addsub     | rtl                |                |
| gte_x_2            | DW_cmp           | apparch (area)     |                |
| gte_x_4            | DW_cmp           | apparch (area)     |                |
| add_x_11           | DW01_add         | apparch (area)     |                |
| add_x_12           | DW01_add         | pparch (area,speed)                 |
| add_x_13           | DW01_add         | pparch (area,speed)                 |
| eq_x_14            | DW_cmp           | apparch (area)     |                |
| lt_x_21            | DW_cmp           | apparch (area)     |                |
| lt_x_23            | DW_cmp           | apparch (area)     |                |
| add_x_24           | DW01_add         | apparch (area)     |                |
| add_x_25           | DW01_add         | apparch (area)     |                |
| UL3                | DW_lzd           | rtl                |                |
| UL4                | DW_lzd           | rtl                |                |
| UM1                | DW02_multp       | pparch (area,speed)                 |
|                    |                  | mult_arch: benc_radix4              |
| gte_x_2            | DW_cmp           | apparch (area)     |                |
| gte_x_4            | DW_cmp           | apparch (area)     |                |
| add_x_11           | DW01_add         | apparch (area)     |                |
| add_x_12           | DW01_add         | apparch (area)     |                |
| add_x_13           | DW01_add         | pparch (area,speed)                 |
| eq_x_14            | DW_cmp           | apparch (area)     |                |
| lt_x_21            | DW_cmp           | apparch (area)     |                |
| lt_x_23            | DW_cmp           | apparch (area)     |                |
| add_x_24           | DW01_add         | apparch (area)     |                |
| add_x_25           | DW01_add         | apparch (area)     |                |
| UL3                | DW_lzd           | rtl                |                |
| UL4                | DW_lzd           | rtl                |                |
| UM1                | DW02_multp       | pparch (area,speed)                 |
|                    |                  | mult_arch: benc_radix4              |
| gte_x_2            | DW_cmp           | apparch (area)     |                |
| gte_x_4            | DW_cmp           | apparch (area)     |                |
| add_x_11           | DW01_add         | apparch (area)     |                |
| add_x_12           | DW01_add         | apparch (area)     |                |
| add_x_13           | DW01_add         | pparch (area,speed)                 |
| eq_x_14            | DW_cmp           | apparch (area)     |                |
| lt_x_21            | DW_cmp           | apparch (area)     |                |
| lt_x_23            | DW_cmp           | apparch (area)     |                |
| add_x_24           | DW01_add         | apparch (area)     |                |
| add_x_25           | DW01_add         | apparch (area)     |                |
| UL3                | DW_lzd           | rtl                |                |
| UL4                | DW_lzd           | rtl                |                |
| UM1                | DW02_multp       | pparch (area,speed)                 |
|                    |                  | mult_arch: benc_radix4              |
| U2                 | DW01_ash         | astr (area)        |                |
| lt_x_1             | DW_cmp           | apparch (area)     |                |
| ashr_5             | DW_rightsh       | astr (area)        |                |
| ash_6              | DW_leftsh        | astr (area)        |                |
| ash_8              | DW_leftsh        | astr (area)        |                |
| add_x_9            | DW01_add         | apparch (area)     |                |
| add_x_16           | DW01_inc         | pparch (area,speed)                 |
| U2                 | DW_lzd           | cla                |                |
| U1                 | DW_norm          | rtl                |                |
| U2                 | DW01_ash         | astr (area)        |                |
| lt_x_1             | DW_cmp           | apparch (area)     |                |
| ashr_5             | DW_rightsh       | astr (area)        |                |
| ash_6              | DW_leftsh        | astr (area)        |                |
| ash_8              | DW_leftsh        | astr (area)        |                |
| add_x_9            | DW01_add         | apparch (area)     |                |
| add_x_16           | DW01_inc         | pparch (area,speed)                 |
| U2                 | DW_lzd           | cla                |                |
| U1                 | DW_norm          | rtl                |                |
| U2                 | DW01_ash         | astr (area)        |                |
| lt_x_1             | DW_cmp           | apparch (area)     |                |
| ashr_5             | DW_rightsh       | astr (area)        |                |
| ash_6              | DW_leftsh        | astr (area)        |                |
| ash_8              | DW_leftsh        | astr (area)        |                |
| add_x_9            | DW01_add         | apparch (area)     |                |
| add_x_16           | DW01_inc         | pparch (area,speed)                 |
| U2                 | DW_lzd           | cla                |                |
| U1                 | DW_norm          | rtl                |                |
| U2                 | DW01_ash         | astr (area)        |                |
| lt_x_1             | DW_cmp           | apparch (area)     |                |
| ashr_5             | DW_rightsh       | astr (area)        |                |
| ash_6              | DW_leftsh        | astr (area)        |                |
| ash_8              | DW_leftsh        | astr (area)        |                |
| add_x_9            | DW01_add         | apparch (area)     |                |
| add_x_16           | DW01_inc         | apparch (area,speed)                |
| U2                 | DW_lzd           | cla                |                |
| U1                 | DW_norm          | rtl                |                |
| lt_x_1             | DW_cmp           | pparch (area,speed)                 |
| sub_x_4            | DW01_sub         | pparch (area,speed)                 |
| ashr_5             | DW_rightsh       | astr (area)        |                |
| ash_6              | DW_leftsh        | astr (area)        |                |
| ash_8              | DW_leftsh        | astr (area)        |                |
| add_x_12           | DW01_inc         | pparch (area,speed)                 |
| U1                 | DW_lzd           | rtl                |                |
| add_x_2            | DW01_inc         | apparch (area)     |                |
| lte_x_3            | DW_cmp           | apparch (area)     |                |
| gte_x_5            | DW_cmp           | apparch (area)     |                |
| gte_x_7            | DW_cmp           | apparch (area)     |                |
| mult_x_15          | DW_mult_uns      | apparch (area)     |                |
|                    |                  | mult_arch: benc_radix8              |
| eq_x_16            | DW_cmp           | apparch (area)     |                |
| lt_x_19            | DW_cmp           | apparch (area)     |                |
| lt_x_21            | DW_cmp           | apparch (area)     |                |
| add_x_22           | DW01_add         | apparch (area)     |                |
| U3                 | DW_lzd           | rtl                |                |
| sub_x_35           | DW01_sub         | apparch (area)     |                |
| add_x_36           | DW01_add         | apparch (area)     |                |
| DP_OP_77_184_6667  | DP_OP_77_184_6667 | str (area,speed)  |                |
|                    |                  | mult_arch: and     |                |
|                    |                  | mult_arch: benc_radix4              |
|                    |                  | mult_arch: benc_radix4              |
| DP_OP_79J1_130_5437                   |                    |                |
|                    | DP_OP_79J1_130_5437 | str (area)      |                |
| DP_OP_95J1_134_8617                   |                    |                |
|                    | DP_OP_95J1_134_8617 | str (area,speed)                 |
|                    |                  | mult_arch: benc_radix4              |
|                    |                  | mult_arch: benc_radix4              |
| DP_OP_106_141_7736 | DP_OP_106_141_7736 | str (area)       |                |
| DP_OP_107_142_8092 | DP_OP_107_142_8092 | str (area,speed) |                |
| DP_OP_106_145_7736 | DP_OP_106_145_7736 | str (area)       |                |
| DP_OP_107_146_8092 | DP_OP_107_146_8092 | str (area,speed) |                |
| DP_OP_106_149_7736 | DP_OP_106_149_7736 | str (area)       |                |
| DP_OP_107_150_8092 | DP_OP_107_150_8092 | str (area,speed) |                |
| DP_OP_65_157_7885  | DP_OP_65_157_7885 | str (area)        |                |
| DP_OP_66_158_3163  | DP_OP_66_158_3163 | str (area,speed)  |                |
| DP_OP_67_159_9752  | DP_OP_67_159_9752 | str (area,speed)  |                |
| DP_OP_65_165_7885  | DP_OP_65_165_7885 | str (area,speed)  |                |
| DP_OP_66_166_3163  | DP_OP_66_166_3163 | str (area,speed)  |                |
| DP_OP_67_167_9752  | DP_OP_67_167_9752 | str (area)        |                |
| DP_OP_65_173_7885  | DP_OP_65_173_7885 | str (area,speed)  |                |
| DP_OP_66_174_3163  | DP_OP_66_174_3163 | str (area,speed)  |                |
| DP_OP_67_175_9752  | DP_OP_67_175_9752 | str (area)        |                |
| DP_OP_65_181_7885  | DP_OP_65_181_7885 | str (area,speed)  |                |
| DP_OP_66_182_3163  | DP_OP_66_182_3163 | str (area,speed)  |                |
| DP_OP_67_183_9752  | DP_OP_67_183_9752 | str (area)        |                |
| DP_OP_49J1_135_3163                   |                    |                |
|                    | DP_OP_49J1_135_3163 | str (area,speed)                 |
| DP_OP_50J1_136_9752                   |                    |                |
|                    | DP_OP_50J1_136_9752 | str (area)      |                |
===============================================================================

1
