wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab03/Exercise/01_RTL/SUBWAY.fsdb}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvSetPosition -win $_nWave1 {("G1" 10)}
wvSetPosition -win $_nWave1 {("G1" 10)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/in0\[1:0\]} \
{/TESTBED/in1\[1:0\]} \
{/TESTBED/in2\[1:0\]} \
{/TESTBED/in3\[1:0\]} \
{/TESTBED/in_valid} \
{/TESTBED/init\[1:0\]} \
{/TESTBED/out\[1:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 )} 
wvSetPosition -win $_nWave1 {("G1" 10)}
wvGetSignalClose -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 1021.359832 -snap {("G1" 10)}
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 0)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_SUBWAY"
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_SUBWAY"
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/u_SUBWAY/clk} \
{/TESTBED/u_SUBWAY/curr_state\[2:0\]} \
{/TESTBED/u_SUBWAY/next_state\[2:0\]} \
{/TESTBED/u_SUBWAY/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 )} 
wvSetPosition -win $_nWave1 {("G1" 4)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 3010.323716 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 3762.904645 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 4945.531819 -snap {("G1" 1)}
wvResizeWindow -win $_nWave1 172 291 1077 332
wvResizeWindow -win $_nWave1 172 291 1077 332
wvSetCursor -win $_nWave1 2041.510566 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 1020.755283 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 1450.546981 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 27130.600938 -snap {("G2" 0)}
wvResizeWindow -win $_nWave1 172 31 1077 1008
wvResizeWindow -win $_nWave1 172 31 1401 1008
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvUnknownSaveResult -win $_nWave1 -clear
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_SUBWAY"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_SUBWAY"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_PATTERN"
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_SUBWAY"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_PATTERN"
wvGetSignalClose -win $_nWave1
wvExit
