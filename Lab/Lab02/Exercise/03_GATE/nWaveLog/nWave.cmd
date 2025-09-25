wvResizeWindow -win $_nWave1 0 23 1920 1017
wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab02/Exercise/03_GATE/QUEEN_SYN.fsdb}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN"
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/u_QUEEN/out\[3:0\]} \
{/TESTBED/u_QUEEN/out_count\[3:0\]} \
{/TESTBED/u_QUEEN/out_valid} \
{/TESTBED/u_QUEEN/pos\[47:0\]} \
{/TESTBED/u_QUEEN/queen_2} \
{/TESTBED/u_QUEEN/row\[3:0\]} \
{/TESTBED/u_QUEEN/row_back\[47:0\]} \
{/TESTBED/u_QUEEN/rows\[11:0\]} \
{/TESTBED/u_QUEEN/rst_count1\[3:0\]} \
{/TESTBED/u_QUEEN/rst_count\[3:0\]} \
{/TESTBED/u_QUEEN/rst_n} \
{/TESTBED/u_QUEEN/store_count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 )} 
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/u_QUEEN/out\[3:0\]} \
{/TESTBED/u_QUEEN/out_count\[3:0\]} \
{/TESTBED/u_QUEEN/out_valid} \
{/TESTBED/u_QUEEN/pos\[47:0\]} \
{/TESTBED/u_QUEEN/queen_2} \
{/TESTBED/u_QUEEN/row\[3:0\]} \
{/TESTBED/u_QUEEN/row_back\[47:0\]} \
{/TESTBED/u_QUEEN/rows\[11:0\]} \
{/TESTBED/u_QUEEN/rst_count1\[3:0\]} \
{/TESTBED/u_QUEEN/rst_count\[3:0\]} \
{/TESTBED/u_QUEEN/rst_n} \
{/TESTBED/u_QUEEN/store_count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 )} 
wvSetPosition -win $_nWave1 {("G1" 12)}
wvGetSignalClose -win $_nWave1
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvSetPosition -win $_nWave1 {("G1" 21)}
wvSetPosition -win $_nWave1 {("G1" 21)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/u_QUEEN/out\[3:0\]} \
{/TESTBED/u_QUEEN/out_count\[3:0\]} \
{/TESTBED/u_QUEEN/out_valid} \
{/TESTBED/u_QUEEN/pos\[47:0\]} \
{/TESTBED/u_QUEEN/queen_2} \
{/TESTBED/u_QUEEN/row\[3:0\]} \
{/TESTBED/u_QUEEN/row_back\[47:0\]} \
{/TESTBED/u_QUEEN/rows\[11:0\]} \
{/TESTBED/u_QUEEN/rst_count1\[3:0\]} \
{/TESTBED/u_QUEEN/rst_count\[3:0\]} \
{/TESTBED/u_QUEEN/rst_n} \
{/TESTBED/u_QUEEN/store_count\[3:0\]} \
{/TESTBED/clk} \
{/TESTBED/col\[3:0\]} \
{/TESTBED/in_num\[2:0\]} \
{/TESTBED/in_valid} \
{/TESTBED/in_valid_num} \
{/TESTBED/out\[3:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/row\[3:0\]} \
{/TESTBED/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 13 14 15 16 17 18 19 20 21 )} 
wvSetPosition -win $_nWave1 {("G1" 21)}
wvSetCursor -win $_nWave1 166.032295 -snap {("G2" 0)}
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 5498.888889 -snap {("G1" 21)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN"
wvSetCursor -win $_nWave1 6060.000000 -snap {("G2" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 6104888.888889 -snap {("G1" 21)}
wvSetCursor -win $_nWave1 6508888.888889 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 7047555.555556 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 7092444.444444 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 7025111.111111 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 6980222.222222 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 6845555.555556 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 6643555.555556 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 6868000.000000 -snap {("G1" 3)}
wvSetCursor -win $_nWave1 6868000.000000 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 6980222.222222 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 6980222.222222 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 11962888.888889 -snap {("G2" 0)}
wvSetCursor -win $_nWave1 12075111.111111 -snap {("G1" 21)}
wvSetCursor -win $_nWave1 18696222.222222 -snap {("G1" 2)}
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvSelectSignal -win $_nWave1 {( "G1" 11 )} 
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN"
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 18 )} 
wvSelectSignal -win $_nWave1 {( "G1" 18 19 20 21 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 17)}
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSelectSignal -win $_nWave1 {( "G1" 11 )} 
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 14 )} 
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/DP_OP_997J1_122_651_U523"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/DP_OP_1012J1_137_7684_U13"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2291"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2292"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2294"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2295"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2355"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2382"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2409"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2460"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN/U2511"
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 17125111.111111 -snap {("G2" 0)}
wvResizeWindow -win $_nWave1 54 237 960 332
wvResizeWindow -win $_nWave1 54 237 1490 332
wvResizeWindow -win $_nWave1 54 31 1490 1008
wvSetCursor -win $_nWave1 7010548.878946 -snap {("G2" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvUnknownSaveResult -win $_nWave1 -clear
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvZoomOut -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvSetCursor -win $_nWave1 11895555.555556 -snap {("G1" 10)}
wvSetCursor -win $_nWave1 5970222.222222 -snap {("G1" 10)}
wvSetCursor -win $_nWave1 7586222.222222 -snap {("G1" 11)}
wvSetCursor -win $_nWave1 5970222.222222 -snap {("G1" 10)}
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 18404444.444444 -snap {("G1" 12)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_QUEEN"
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/u_QUEEN/out\[3:0\]} \
{/TESTBED/u_QUEEN/out_valid} \
{/TESTBED/u_QUEEN/pos\[47:0\]} \
{/TESTBED/u_QUEEN/queen_2} \
{/TESTBED/u_QUEEN/row\[3:0\]} \
{/TESTBED/u_QUEEN/row_back\[47:0\]} \
{/TESTBED/u_QUEEN/rows\[11:0\]} \
{/TESTBED/u_QUEEN/rst_count1\[3:0\]} \
{/TESTBED/u_QUEEN/rst_count\[3:0\]} \
{/TESTBED/u_QUEEN/rst_n} \
{/TESTBED/u_QUEEN/store_count\[3:0\]} \
{/TESTBED/clk} \
{/TESTBED/col\[3:0\]} \
{/TESTBED/in_num\[2:0\]} \
{/TESTBED/in_valid} \
{/TESTBED/in_valid_num} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/u_QUEEN/out_count\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvGetSignalClose -win $_nWave1
wvExit
