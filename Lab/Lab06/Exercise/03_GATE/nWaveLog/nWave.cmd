wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab06/Exercise/03_GATE/EC_TOP_SYN.fsdb}
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/My_DESIGN"
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/My_DESIGN"
wvSetPosition -win $_nWave1 {("G1" 26)}
wvSetPosition -win $_nWave1 {("G1" 26)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/My_DESIGN/Px\[5:0\]} \
{/TESTBED/My_DESIGN/Py\[5:0\]} \
{/TESTBED/My_DESIGN/Qx\[5:0\]} \
{/TESTBED/My_DESIGN/Qy\[5:0\]} \
{/TESTBED/My_DESIGN/a\[5:0\]} \
{/TESTBED/My_DESIGN/clk} \
{/TESTBED/My_DESIGN/curr_state\[2:0\]} \
{/TESTBED/My_DESIGN/in_Px\[5:0\]} \
{/TESTBED/My_DESIGN/in_Py\[5:0\]} \
{/TESTBED/My_DESIGN/in_Qx\[5:0\]} \
{/TESTBED/My_DESIGN/in_Qy\[5:0\]} \
{/TESTBED/My_DESIGN/in_a\[5:0\]} \
{/TESTBED/My_DESIGN/in_prime\[5:0\]} \
{/TESTBED/My_DESIGN/in_valid} \
{/TESTBED/My_DESIGN/mult_temp\[11:2\]} \
{/TESTBED/My_DESIGN/next_state\[2:0\]} \
{/TESTBED/My_DESIGN/out_Rx\[5:0\]} \
{/TESTBED/My_DESIGN/out_Ry\[5:0\]} \
{/TESTBED/My_DESIGN/out_valid} \
{/TESTBED/My_DESIGN/prime\[5:0\]} \
{/TESTBED/My_DESIGN/rst_n} \
{/TESTBED/My_DESIGN/s\[6:0\]} \
{/TESTBED/My_DESIGN/s_b\[5:0\]} \
{/TESTBED/My_DESIGN/s_u\[6:0\]} \
{/TESTBED/My_DESIGN/x_r\[6:0\]} \
{/TESTBED/My_DESIGN/xr_temp\[11:4\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 )} 
wvSetPosition -win $_nWave1 {("G1" 26)}
wvGetSignalClose -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 143302.995198 -snap {("G1" 13)}
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 16399393.643457 -snap {("G1" 25)}
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 16409236.545463 -snap {("G1" 25)}
wvSetCursor -win $_nWave1 16448466.891651 -snap {("G1" 17)}
wvSetCursor -win $_nWave1 16441009.883698 -snap {("G1" 18)}
wvSetCursor -win $_nWave1 16405345.932618 -snap {("G1" 25)}
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetRadix -win $_nWave1 -2Com
wvSetCursor -win $_nWave1 16443603.625595 -snap {("G1" 17)}
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSetPosition -win $_nWave1 {("G1" 17)}
wvExpandBus -win $_nWave1 {("G1" 17)}
wvSetPosition -win $_nWave1 {("G1" 32)}
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSetPosition -win $_nWave1 {("G1" 17)}
wvCollapseBus -win $_nWave1 {("G1" 17)}
wvSetPosition -win $_nWave1 {("G1" 17)}
wvSetPosition -win $_nWave1 {("G1" 26)}
wvSelectGroup -win $_nWave1 {G2}
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSetCursor -win $_nWave1 16262041.692822 -snap {("G2" 0)}
wvSelectSignal -win $_nWave1 {( "G1" 20 )} 
wvSelectSignal -win $_nWave1 {( "G1" 16 )} 
wvSetCursor -win $_nWave1 16401131.102036 -snap {("G1" 25)}
wvSetCursor -win $_nWave1 16439713.012750 -snap {("G1" 18)}
wvSetCursor -win $_nWave1 16405345.932618 -snap {("G1" 25)}
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSetRadix -win $_nWave1 -format Bin
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSetRadix -win $_nWave1 -format Bin
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSetRadix -win $_nWave1 -Unsigned
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetRadix -win $_nWave1 -2Com
wvSelectSignal -win $_nWave1 {( "G1" 20 )} 
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvSetCursor -win $_nWave1 16368709.328326 -snap {("G1" 22)}
wvSetCursor -win $_nWave1 16398861.577876 -snap {("G1" 25)}
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 27)}
wvSetPosition -win $_nWave1 {("G1" 27)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/My_DESIGN/Px\[5:0\]} \
{/TESTBED/My_DESIGN/Py\[5:0\]} \
{/TESTBED/My_DESIGN/Qx\[5:0\]} \
{/TESTBED/My_DESIGN/Qy\[5:0\]} \
{/TESTBED/My_DESIGN/a\[5:0\]} \
{/TESTBED/My_DESIGN/clk} \
{/TESTBED/My_DESIGN/curr_state\[2:0\]} \
{/TESTBED/My_DESIGN/in_Px\[5:0\]} \
{/TESTBED/My_DESIGN/in_Py\[5:0\]} \
{/TESTBED/My_DESIGN/in_Qx\[5:0\]} \
{/TESTBED/My_DESIGN/in_Qy\[5:0\]} \
{/TESTBED/My_DESIGN/in_a\[5:0\]} \
{/TESTBED/My_DESIGN/in_prime\[5:0\]} \
{/TESTBED/My_DESIGN/in_valid} \
{/TESTBED/My_DESIGN/mult_temp\[11:2\]} \
{/TESTBED/My_DESIGN/next_state\[2:0\]} \
{/TESTBED/My_DESIGN/out_Rx\[5:0\]} \
{/TESTBED/My_DESIGN/out_Ry\[5:0\]} \
{/TESTBED/My_DESIGN/out_valid} \
{/TESTBED/My_DESIGN/prime\[5:0\]} \
{/TESTBED/My_DESIGN/rst_n} \
{/TESTBED/My_DESIGN/s\[6:0\]} \
{/TESTBED/My_DESIGN/s_b\[5:0\]} \
{/TESTBED/My_DESIGN/s_u\[6:0\]} \
{/TESTBED/My_DESIGN/x_r\[6:0\]} \
{/TESTBED/My_DESIGN/xr_temp\[11:4\]} \
{/TESTBED/My_DESIGN/rem_6_u_div_BInv_5_} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 27 )} 
wvSetPosition -win $_nWave1 {("G1" 27)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSetRadix -win $_nWave1 -2Com
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSetPosition -win $_nWave1 {("G1" 25)}
wvExpandBus -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 34)}
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSetPosition -win $_nWave1 {("G1" 25)}
wvCollapseBus -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 27)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/My_DESIGN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/My_DESIGN"
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 16451709.069022 -snap {("G1" 20)}
