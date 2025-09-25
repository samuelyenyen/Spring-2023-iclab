wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab04/Exercise/03_GATE/NN_SYN.fsdb}
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
{/TESTBED/I_NN/row_counter\[1:0\]} \
{/TESTBED/I_NN/row_counter_h\[1:0\]} \
{/TESTBED/I_NN/row_counter_y\[1:0\]} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/weight_u\[31:0\]} \
{/TESTBED/I_NN/weight_v\[31:0\]} \
{/TESTBED/I_NN/weight_w\[31:0\]} \
{/TESTBED/I_NN/x_counter\[1:0\]} \
{/TESTBED/I_NN/y\[236:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 )} 
wvSetPosition -win $_nWave1 {("G1" 12)}
wvGetSignalClose -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 7802631.781741 -snap {("G1" 7)}
wvSetCursor -win $_nWave1 9632878.742891 -snap {("G1" 7)}
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvExit
