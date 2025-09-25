wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE/01_RTL/SNN_CG.fsdb}
wvRestoreSignal -win $_nWave1 \
           "/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/signal_CG.rc" \
           -overWriteAutoAlias on -appendSignals on
wvSetCursor -win $_nWave1 114230.114040 -snap {("G6" 1)}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 10)}
wvSetPosition -win $_nWave1 {("G6" 10)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_SNN/clk1} \
{/TESTBED/I_SNN/clk1_sleep} \
{/TESTBED/I_SNN/clk2} \
{/TESTBED/I_SNN/clk2_sleep} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_SNN/clk3} \
{/TESTBED/I_SNN/clk4} \
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/qun_counter\[3:0\]} \
{/TESTBED/I_SNN/in_counter\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_SNN/clk5} \
{/TESTBED/I_SNN/out_data\[9:0\]} \
{/TESTBED/I_SNN/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/I_SNN/clk6} \
{/TESTBED/I_SNN/clk7} \
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/I_SNN/mult1_out\[15:0\]} \
{/TESTBED/I_SNN/mult2_out\[15:0\]} \
{/TESTBED/I_SNN/mult3_out\[15:0\]} \
{/TESTBED/I_SNN/mult4_out\[15:0\]} \
{/TESTBED/I_SNN/mult5_out\[15:0\]} \
{/TESTBED/I_SNN/mult6_out\[15:0\]} \
{/TESTBED/I_SNN/mult7_out\[15:0\]} \
{/TESTBED/I_SNN/mult8_out\[15:0\]} \
{/TESTBED/I_SNN/mult9_out\[15:0\]} \
{/TESTBED/I_SNN/clk8} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvSelectSignal -win $_nWave1 {( "G6" 10 )} 
wvSetPosition -win $_nWave1 {("G6" 10)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 64518.666631 -snap {("G6" 10)}
