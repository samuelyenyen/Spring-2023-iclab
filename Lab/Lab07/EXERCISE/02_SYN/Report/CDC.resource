 
****************************************
Report : resources
Design : CDC
Version: T-2022.03
Date   : Mon Apr 17 20:53:32 2023
****************************************


Resource Report for this hierarchy in file
        /RAID2/COURSE/iclab/iclab081/Lab07/EXERCISE/01_RTL/CDC.v
=============================================================================
| Cell           | Module         | Parameters | Contained Operations       |
=============================================================================
| add_x_5        | DW01_inc       | width=2    | add_80_S2 (CDC.v:80)       |
| add_x_7        | DW01_inc       | width=13   | add_81_S2 (CDC.v:81)       |
| gte_x_10       | DW_cmp         | width=13   | gte_90 (CDC.v:90)          |
| add_x_19       | DW01_inc       | width=3    | add_177 (CDC.v:177)        |
| add_x_34       | DW01_add       | width=5    | AFIFO/rptr_empty_m0/add_33 (rptr_empty.v:33) |
| eq_x_35        | DW_cmp         | width=5    | AFIFO/rptr_empty_m0/eq_38 (rptr_empty.v:38) |
| add_x_36       | DW01_add       | width=5    | AFIFO/wptr_full_m0/add_32 (wptr_full.v:32) |
| eq_x_37        | DW_cmp         | width=5    | AFIFO/wptr_full_m0/eq_37 (wptr_full.v:37) |
| DP_OP_108J1_122_7983            |            |                            |
|                | DP_OP_108J1_122_7983 |      |                            |
| DP_OP_109J1_123_9177            |            |                            |
|                | DP_OP_109J1_123_9177 |      |                            |
=============================================================================

Datapath Report for DP_OP_108J1_122_7983
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_108J1_122_7983 | mult_92 (CDC.v:92) add_92 (CDC.v:92)                |
|                      | add_92_2 (CDC.v:92) mult_92_2 (CDC.v:92)            |
|                      | mult_92_3 (CDC.v:92) gte_85 (CDC.v:85)              |
|                      | add_93 (CDC.v:93) add_93_2 (CDC.v:93)               |
|                      | mult_93 (CDC.v:93) mult_93_2 (CDC.v:93)             |
|                      | mult_93_3 (CDC.v:93)                                |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 3     |                                          |
| I3    | PI   | Unsigned | 8     |                                          |
| I4    | PI   | Unsigned | 3     |                                          |
| I5    | PI   | Unsigned | 8     |                                          |
| I6    | PI   | Unsigned | 3     |                                          |
| I7    | PI   | Unsigned | 8     |                                          |
| I8    | PI   | Unsigned | 8     |                                          |
| I9    | PI   | Unsigned | 8     |                                          |
| T15   | IFO  | Unsigned | 11    | I1 * I2 (CDC.v:92)                       |
| T16   | IFO  | Unsigned | 11    | I3 * I4 (CDC.v:92)                       |
| T18   | IFO  | Unsigned | 11    | I5 * I6 (CDC.v:92)                       |
| T20   | IFO  | Unsigned | 11    | I7 * I2 (CDC.v:93)                       |
| T21   | IFO  | Unsigned | 11    | I8 * I4 (CDC.v:93)                       |
| T23   | IFO  | Unsigned | 11    | I9 * I6 (CDC.v:93)                       |
| O1    | PO   | Unsigned | 13    | T15 + T16 + T18 (CDC.v:92)               |
| O2    | PO   | Unsigned | 1     | O1 >= O3 (CDC.v:85)                      |
| O3    | PO   | Unsigned | 13    | T20 + T21 + T23 (CDC.v:93)               |
==============================================================================

Datapath Report for DP_OP_109J1_123_9177
==============================================================================
| Cell                 | Contained Operations                                |
==============================================================================
| DP_OP_109J1_123_9177 | mult_94 (CDC.v:94) add_94 (CDC.v:94)                |
|                      | add_94_2 (CDC.v:94) mult_94_2 (CDC.v:94)            |
|                      | mult_94_3 (CDC.v:94) gte_86 (CDC.v:86)              |
|                      | add_95 (CDC.v:95) add_95_2 (CDC.v:95)               |
|                      | mult_95 (CDC.v:95) mult_95_2 (CDC.v:95)             |
|                      | mult_95_3 (CDC.v:95) gte_88 (CDC.v:88)              |
|                      | add_96 (CDC.v:96) add_96_2 (CDC.v:96)               |
|                      | mult_96 (CDC.v:96) mult_96_2 (CDC.v:96)             |
|                      | mult_96_3 (CDC.v:96) gte_87 (CDC.v:87)              |
==============================================================================

==============================================================================
|       |      | Data     |       |                                          |
| Var   | Type | Class    | Width | Expression                               |
==============================================================================
| I1    | PI   | Unsigned | 8     |                                          |
| I2    | PI   | Unsigned | 3     |                                          |
| I3    | PI   | Unsigned | 8     |                                          |
| I4    | PI   | Unsigned | 3     |                                          |
| I5    | PI   | Unsigned | 8     |                                          |
| I6    | PI   | Unsigned | 3     |                                          |
| I7    | PI   | Unsigned | 8     |                                          |
| I8    | PI   | Unsigned | 8     |                                          |
| I9    | PI   | Unsigned | 8     |                                          |
| I10   | PI   | Unsigned | 8     |                                          |
| I11   | PI   | Unsigned | 8     |                                          |
| I12   | PI   | Unsigned | 8     |                                          |
| T25   | IFO  | Unsigned | 11    | I1 * I2 (CDC.v:94)                       |
| T26   | IFO  | Unsigned | 11    | I3 * I4 (CDC.v:94)                       |
| T28   | IFO  | Unsigned | 11    | I5 * I6 (CDC.v:94)                       |
| T30   | IFO  | Unsigned | 11    | I7 * I2 (CDC.v:95)                       |
| T31   | IFO  | Unsigned | 11    | I8 * I4 (CDC.v:95)                       |
| T33   | IFO  | Unsigned | 11    | I9 * I6 (CDC.v:95)                       |
| T35   | IFO  | Unsigned | 11    | I10 * I2 (CDC.v:96)                      |
| T36   | IFO  | Unsigned | 11    | I11 * I4 (CDC.v:96)                      |
| T38   | IFO  | Unsigned | 11    | I12 * I6 (CDC.v:96)                      |
| O1    | PO   | Unsigned | 13    | T25 + T26 + T28 (CDC.v:94)               |
| O2    | PO   | Unsigned | 1     | O1 >= O3 (CDC.v:86)                      |
| O3    | PO   | Unsigned | 13    | T30 + T31 + T33 (CDC.v:95)               |
| O4    | PO   | Unsigned | 1     | O3 >= O5 (CDC.v:88)                      |
| O5    | PO   | Unsigned | 13    | T35 + T36 + T38 (CDC.v:96)               |
| O6    | PO   | Unsigned | 1     | O1 >= O5 (CDC.v:87)                      |
==============================================================================


Implementation Report
===============================================================================
|                    |                  | Current            | Set            |
| Cell               | Module           | Implementation     | Implementation |
===============================================================================
| add_x_5            | DW01_inc         | apparch (area)     |                |
| add_x_7            | DW01_inc         | apparch (area)     |                |
| gte_x_10           | DW_cmp           | apparch (area)     |                |
| add_x_19           | DW01_inc         | apparch (area)     |                |
| add_x_34           | DW01_add         | apparch (area)     |                |
| eq_x_35            | DW_cmp           | apparch (area)     |                |
| add_x_36           | DW01_add         | apparch (area)     |                |
| eq_x_37            | DW_cmp           | apparch (area)     |                |
| DP_OP_108J1_122_7983                  |                    |                |
|                    | DP_OP_108J1_122_7983 | str (area,speed)                |
|                    |                  | mult_arch: and     |                |
|                    |                  | mult_arch: and     |                |
| DP_OP_109J1_123_9177                  |                    |                |
|                    | DP_OP_109J1_123_9177 | str (area,speed)                |
|                    |                  | mult_arch: and     |                |
|                    |                  | mult_arch: and     |                |
|                    |                  | mult_arch: and     |                |
===============================================================================

1
