wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab06/Exercise/01_RTL/EC_TOP.fsdb}
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/My_DESIGN"
wvSetPosition -win $_nWave1 {("G1" 34)}
wvSetPosition -win $_nWave1 {("G1" 34)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/My_DESIGN/OUT_INV\[5:0\]} \
{/TESTBED/My_DESIGN/Px\[6:0\]} \
{/TESTBED/My_DESIGN/Py\[6:0\]} \
{/TESTBED/My_DESIGN/Qx\[6:0\]} \
{/TESTBED/My_DESIGN/Qy\[6:0\]} \
{/TESTBED/My_DESIGN/a\[6:0\]} \
{/TESTBED/My_DESIGN/clk} \
{/TESTBED/My_DESIGN/curr_state\[2:0\]} \
{/TESTBED/My_DESIGN/in_Px\[5:0\]} \
{/TESTBED/My_DESIGN/in_Py\[5:0\]} \
{/TESTBED/My_DESIGN/in_Qx\[5:0\]} \
{/TESTBED/My_DESIGN/in_Qy\[5:0\]} \
{/TESTBED/My_DESIGN/in_a\[5:0\]} \
{/TESTBED/My_DESIGN/in_prime\[5:0\]} \
{/TESTBED/My_DESIGN/in_valid} \
{/TESTBED/My_DESIGN/mult_temp\[13:0\]} \
{/TESTBED/My_DESIGN/next_state\[2:0\]} \
{/TESTBED/My_DESIGN/out_Rx\[5:0\]} \
{/TESTBED/My_DESIGN/out_Ry\[5:0\]} \
{/TESTBED/My_DESIGN/out_Ry_t\[6:0\]} \
{/TESTBED/My_DESIGN/out_valid} \
{/TESTBED/My_DESIGN/prime\[6:0\]} \
{/TESTBED/My_DESIGN/rst_n} \
{/TESTBED/My_DESIGN/s\[6:0\]} \
{/TESTBED/My_DESIGN/s_b\[6:0\]} \
{/TESTBED/My_DESIGN/s_b_1\[6:0\]} \
{/TESTBED/My_DESIGN/s_b_in\[6:0\]} \
{/TESTBED/My_DESIGN/s_mode} \
{/TESTBED/My_DESIGN/s_u\[6:0\]} \
{/TESTBED/My_DESIGN/s_u_1\[6:0\]} \
{/TESTBED/My_DESIGN/x_r\[6:0\]} \
{/TESTBED/My_DESIGN/xr_temp1\[6:0\]} \
{/TESTBED/My_DESIGN/xr_temp\[13:0\]} \
{/TESTBED/My_DESIGN/yr_temp\[13:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 )} 
wvSetPosition -win $_nWave1 {("G1" 34)}
wvGetSignalClose -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 19 )} 
wvSelectSignal -win $_nWave1 {( "G1" 21 )} 
wvSelectSignal -win $_nWave1 {( "G1" 18 )} 
wvSelectSignal -win $_nWave1 {( "G1" 18 19 20 )} 
wvSelectSignal -win $_nWave1 {( "G1" 19 )} 
wvSelectSignal -win $_nWave1 {( "G1" 18 19 )} 
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvSelectSignal -win $_nWave1 {( "G1" 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave1 {( "G1" 9 10 11 12 13 14 )} 
wvSetRadix -win $_nWave1 -format UDec
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 31 )} 
wvSelectSignal -win $_nWave1 {( "G1" 31 32 33 34 )} 
wvSelectSignal -win $_nWave1 {( "G1" 31 32 33 34 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetRadix -win $_nWave1 -2Com
wvSetCursor -win $_nWave1 33912080.898694 -snap {("G1" 24)}
wvSetCursor -win $_nWave1 33740813.095346 -snap {("G1" 33)}
wvSetCursor -win $_nWave1 33861353.484799 -snap {("G1" 33)}
wvSetCursor -win $_nWave1 33772622.364785 -snap {("G1" 33)}
wvSetCursor -win $_nWave1 33854656.796497 -snap {("G1" 33)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 33948410.432738 -snap {("G1" 34)}
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSelectSignal -win $_nWave1 {( "G1" 16 )} 
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSelectSignal -win $_nWave1 {( "G1" 24 )} 
