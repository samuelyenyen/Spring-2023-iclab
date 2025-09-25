 
****************************************
Report : resources
Design : SNN
Version: T-2022.03
Date   : Mon Apr 24 19:51:32 2023
****************************************

Resource Sharing Report for design SNN in file
        /RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/SNN_wocg.v

===============================================================================
|          |              |            | Contained     |                      |
| Resource | Module       | Parameters | Resources     | Contained Operations |
===============================================================================
| r1391    | DW01_dec     | width=7    |               | sub_247 sub_248      |
| r1404    | DW01_dec     | width=6    |               | sub_284 sub_319      |
| r1405    | DW01_dec     | width=4    |               | sub_284_2 sub_319_2  |
| r1407    | DW01_sub     | width=6    |               | sub_287 sub_322      |
| r1408    | DW01_sub     | width=4    |               | sub_287_2 sub_322_2  |
| r1411    | DW01_dec     | width=6    |               | sub_293 sub_328      |
| r1412    | DW01_dec     | width=4    |               | sub_293_2 sub_328_2  |
| r1414    | DW01_sub     | width=6    |               | sub_296 sub_331      |
| r1415    | DW01_sub     | width=4    |               | sub_296_2 sub_331_2  |
| r1418    | DW01_dec     | width=6    |               | sub_302 sub_337      |
| r1419    | DW01_dec     | width=4    |               | sub_302_2 sub_337_2  |
| r1421    | DW01_sub     | width=6    |               | sub_305 sub_340      |
| r1422    | DW01_sub     | width=4    |               | sub_305_2 sub_340_2  |
| r1532    | DW01_inc     | width=4    |               | add_81_S2            |
| r1536    | DW_cmp       | width=6    |               | lte_85               |
| r1538    | DW_cmp       | width=6    |               | lte_89               |
| r1558    | DW_div_uns   | a_width=32 |               | div_247              |
|          |              | b_width=3  |               |                      |
| r1560    | DW_div_uns   | a_width=32 |               | rem_248              |
|          |              | b_width=3  |               |                      |
| r1562    | DW01_add     | width=5    |               | add_249              |
| r1572    | DW_cmp       | width=3    |               | lte_252              |
| r1574    | DW_cmp       | width=3    |               | lte_253              |
| r1576    | DW_cmp       | width=3    |               | lte_255              |
| r1578    | DW_cmp       | width=3    |               | lte_256              |
| r1580    | DW01_add     | width=20   |               | add_281              |
| r1582    | DW01_add     | width=20   |               | add_284              |
| r1584    | DW01_add     | width=20   |               | add_287              |
| r1586    | DW01_add     | width=20   |               | add_290              |
| r1588    | DW01_add     | width=20   |               | add_293              |
| r1590    | DW01_add     | width=20   |               | add_296              |
| r1592    | DW01_add     | width=20   |               | add_299              |
| r1594    | DW01_add     | width=20   |               | add_302              |
| r1596    | DW01_add     | width=20   |               | add_305              |
| r1598    | DW01_add     | width=20   |               | add_316              |
| r1600    | DW01_add     | width=20   |               | add_319              |
| r1602    | DW01_add     | width=20   |               | add_322              |
| r1604    | DW01_add     | width=20   |               | add_325              |
| r1606    | DW01_add     | width=20   |               | add_328              |
| r1608    | DW01_add     | width=20   |               | add_331              |
| r1610    | DW01_add     | width=20   |               | add_334              |
| r1612    | DW01_add     | width=20   |               | add_337              |
| r1614    | DW01_add     | width=20   |               | add_340              |
| r1616    | DW_cmp       | width=20   |               | gt_426               |
| r1618    | DW_cmp       | width=20   |               | gt_427               |
| r1620    | DW_cmp       | width=20   |               | gt_428               |
| r1622    | DW_div_uns   | a_width=20 |               | div_430              |
|          |              | b_width=12 |               |                      |
| r1624    | DW01_add     | width=17   |               | add_468              |
| r1626    | DW_div_uns   | a_width=17 |               | div_468              |
|          |              | b_width=9  |               |                      |
| r1628    | DW01_add     | width=17   |               | add_469              |
| r1630    | DW_div_uns   | a_width=17 |               | div_469              |
|          |              | b_width=9  |               |                      |
| r1632    | DW01_add     | width=17   |               | add_470              |
| r1634    | DW_div_uns   | a_width=17 |               | div_470              |
|          |              | b_width=9  |               |                      |
| r1636    | DW01_add     | width=17   |               | add_471              |
| r1638    | DW_div_uns   | a_width=17 |               | div_471              |
|          |              | b_width=9  |               |                      |
| r1640    | DW01_sub     | width=9    |               | sub_483              |
| r1642    | DW01_sub     | width=9    |               | sub_484              |
| r1644    | DW01_sub     | width=9    |               | sub_485              |
| r1646    | DW01_sub     | width=9    |               | sub_486              |
| r2390    | DW_mult_uns  | a_width=6  |               | mult_add_82_S2_aco   |
|          |              | b_width=1  |               |                      |
| r2392    | DW01_inc     | width=6    |               | add_82_S2_aco        |
| r3112    | DW01_sub     | width=8    |               | sub_1_root_add_498_ni |
| r3114    | DW01_inc     | width=8    |               | add_0_root_add_498_ni |
| r3834    | DW01_sub     | width=8    |               | sub_1_root_add_497_ni |
| r3836    | DW01_inc     | width=8    |               | add_0_root_add_497_ni |
| r4556    | DW01_sub     | width=8    |               | sub_1_root_add_496_ni |
| r4558    | DW01_inc     | width=8    |               | add_0_root_add_496_ni |
| r5278    | DW01_sub     | width=8    |               | sub_1_root_add_495_ni |
| r5280    | DW01_inc     | width=8    |               | add_0_root_add_495_ni |
| r6009    | DW01_add     | width=10   |               | add_1_root_add_0_root_add_499_3 |
| r6011    | DW01_add     | width=10   |               | add_2_root_add_0_root_add_499_3 |
| r6013    | DW01_add     | width=10   |               | add_0_root_add_0_root_add_499_3 |
| r6733    | DW01_sub     | width=3    |               | sub_251              |
| r6735    | DW01_add     | width=5    |               | add_251              |
| r7455    | DW01_dec     | width=3    |               | sub_250              |
| r7457    | DW01_add     | width=5    |               | add_250              |
| r8173    | DW_mult_uns  | a_width=8  |               | mult_93              |
|          |              | b_width=8  |               |                      |
| r8889    | DW_mult_uns  | a_width=8  |               | mult_99              |
|          |              | b_width=8  |               |                      |
| r9605    | DW_mult_uns  | a_width=8  |               | mult_96              |
|          |              | b_width=8  |               |                      |
| r10321   | DW_mult_uns  | a_width=8  |               | mult_94              |
|          |              | b_width=8  |               |                      |
| r11037   | DW_mult_uns  | a_width=8  |               | mult_97              |
|          |              | b_width=8  |               |                      |
| r11753   | DW_mult_uns  | a_width=8  |               | mult_100             |
|          |              | b_width=8  |               |                      |
| r12469   | DW_mult_uns  | a_width=8  |               | mult_95              |
|          |              | b_width=8  |               |                      |
| r13185   | DW_mult_uns  | a_width=8  |               | mult_101             |
|          |              | b_width=8  |               |                      |
| r13901   | DW_mult_uns  | a_width=8  |               | mult_98              |
|          |              | b_width=8  |               |                      |
===============================================================================


Implementation Report
===============================================================================
|                    |                  | Current            | Set            |
| Cell               | Module           | Implementation     | Implementation |
===============================================================================
| div_430/u_div/u_add_PartRem_2_2       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_1_6       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_0_2       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_2_4       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_1_5       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_1_2       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_0_6       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_1_7       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_2_7       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_2_1       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_0_3       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_2_3       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_0_5       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_2_6       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_2_5       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_0_1       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_0_7       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_0_4       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_1_4       |                    |                |
|                    | DW01_add         | pparch (area,speed) | pparch        |
| div_430/u_div/u_add_PartRem_1_1       |                    |                |
|                    | DW01_add         | pparch (speed)     | pparch         |
| div_430/u_div/u_add_PartRem_1_3       |                    |                |
|                    | DW01_add         | pparch (speed)     | pparch         |
| add_468            | DW01_add         | pparch (speed)     |                |
| add_469            | DW01_add         | pparch (speed)     |                |
| add_470            | DW01_add         | pparch (speed)     |                |
| add_471            | DW01_add         | pparch (speed)     |                |
| mult_95            | DW_mult_uns      | pparch (speed)     |                |
|                    |                  | mult_arch: benc_radix4              |
| mult_93            | DW_mult_uns      | pparch (speed)     |                |
|                    |                  | mult_arch: benc_radix4              |
| mult_99            | DW_mult_uns      | pparch (speed)     |                |
|                    |                  | mult_arch: benc_radix4              |
| mult_97            | DW_mult_uns      | pparch (speed)     |                |
|                    |                  | mult_arch: benc_radix4              |
| mult_98            | DW_mult_uns      | pparch (speed)     |                |
|                    |                  | mult_arch: benc_radix4              |
| mult_96            | DW_mult_uns      | pparch (speed)     |                |
|                    |                  | mult_arch: benc_radix4              |
| mult_100           | DW_mult_uns      | pparch (speed)     |                |
|                    |                  | mult_arch: benc_radix4              |
| mult_94            | DW_mult_uns      | pparch (speed)     |                |
|                    |                  | mult_arch: benc_radix4              |
| div_468            | DW_div_uns       | mlt                |                |
| div_469            | DW_div_uns       | mlt                |                |
| div_470            | DW_div_uns       | mlt                |                |
| div_471            | DW_div_uns       | mlt                |                |
| add_0_root_add_495_ni                 |                    |                |
|                    | DW01_inc         | rpl                |                |
| add_0_root_add_496_ni                 |                    |                |
|                    | DW01_inc         | rpl                |                |
| add_0_root_add_497_ni                 |                    |                |
|                    | DW01_inc         | rpl                |                |
| add_0_root_add_498_ni                 |                    |                |
|                    | DW01_inc         | rpl                |                |
| add_0_root_add_0_root_add_499_3       |                    |                |
|                    | DW01_add         | rpl                |                |
| add_2_root_add_0_root_add_499_3       |                    |                |
|                    | DW01_add         | rpl                |                |
| add_1_root_add_0_root_add_499_3       |                    |                |
|                    | DW01_add         | rpl                |                |
| mult_101           | DW_mult_uns      | apparch (area)     |                |
|                    |                  | mult_arch: and     |                |
| add_281            | DW01_add         | rpl                |                |
| add_284            | DW01_add         | rpl                |                |
| add_287            | DW01_add         | rpl                |                |
| add_290            | DW01_add         | rpl                |                |
| add_293            | DW01_add         | rpl                |                |
| add_296            | DW01_add         | rpl                |                |
| add_299            | DW01_add         | rpl                |                |
| add_302            | DW01_add         | rpl                |                |
| add_305            | DW01_add         | rpl                |                |
| add_316            | DW01_add         | rpl                |                |
| add_319            | DW01_add         | rpl                |                |
| add_322            | DW01_add         | rpl                |                |
| add_325            | DW01_add         | rpl                |                |
| add_328            | DW01_add         | rpl                |                |
| add_331            | DW01_add         | rpl                |                |
| add_334            | DW01_add         | rpl                |                |
| add_337            | DW01_add         | rpl                |                |
| add_340            | DW01_add         | rpl                |                |
| sub_483            | DW01_sub         | rpl                |                |
| sub_484            | DW01_sub         | rpl                |                |
| sub_485            | DW01_sub         | rpl                |                |
| sub_486            | DW01_sub         | rpl                |                |
===============================================================================

1
