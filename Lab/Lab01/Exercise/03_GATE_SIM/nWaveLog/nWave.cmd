wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab01/Exercise/03_GATE_SIM/CC_SYN.fsdb}
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvSetPosition -win $_nWave1 {("G1" 18)}
wvSetPosition -win $_nWave1 {("G1" 18)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/a\[1:0\]} \
{/TESTBED/b\[2:0\]} \
{/TESTBED/in_s0\[3:0\]} \
{/TESTBED/in_s1\[3:0\]} \
{/TESTBED/in_s2\[3:0\]} \
{/TESTBED/in_s3\[3:0\]} \
{/TESTBED/in_s4\[3:0\]} \
{/TESTBED/in_s5\[3:0\]} \
{/TESTBED/in_s6\[3:0\]} \
{/TESTBED/opt\[2:0\]} \
{/TESTBED/out\[2:0\]} \
{/TESTBED/s_id0\[2:0\]} \
{/TESTBED/s_id1\[2:0\]} \
{/TESTBED/s_id2\[2:0\]} \
{/TESTBED/s_id3\[2:0\]} \
{/TESTBED/s_id4\[2:0\]} \
{/TESTBED/s_id5\[2:0\]} \
{/TESTBED/s_id6\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 )} 
wvSetPosition -win $_nWave1 {("G1" 18)}
wvGetSignalClose -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 80196.919089 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 90008.940185 -snap {("G1" 17)}
wvSetCursor -win $_nWave1 79804.438245 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 91840.517456 -snap {("G1" 17)}
wvExit
