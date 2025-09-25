wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/novas.fsdb}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalClose -win $_nWave1
wvRestoreSignal -win $_nWave1 \
           "/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/signal.rc" \
           -overWriteAutoAlias on -appendSignals on
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 119106.218420 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 117842.760029 -snap {("G4" 2)}
wvSetCursor -win $_nWave1 119212.614916 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 114624.266023 -snap {("G4" 2)}
wvSelectSignal -win $_nWave1 {( "G4" 1 )} 
wvSelectSignal -win $_nWave1 {( "G4" 1 2 )} 
wvSelectSignal -win $_nWave1 {( "G4" 1 2 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 119119.517982 -snap {("G5" 1)}
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSelectSignal -win $_nWave1 {( "G5" 2 )} 
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSelectSignal -win $_nWave1 {( "G5" 1 2 )} 
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G6" 2)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G6" 6)}
wvSetPosition -win $_nWave1 {("G6" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[3:0\]} \
{/TESTBED/I_SNN/next_state\[3:0\]} \
{/TESTBED/I_SNN/in_counter\[5:0\]} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/img_flag} \
{/TESTBED/I_SNN/img\[7:0\]} \
{/TESTBED/I_SNN/ker\[7:0\]} \
{/TESTBED/I_SNN/weight\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_SNN/img_temp\[7:0\]} \
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_SNN/col\[2:0\]} \
{/TESTBED/I_SNN/row\[2:0\]} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/qun_counter\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/I_SNN/out_data\[9:0\]} \
{/TESTBED/I_SNN/out_valid} \
{/TESTBED/I_SNN/m1\[8:0\]} \
{/TESTBED/I_SNN/m2\[8:0\]} \
{/TESTBED/I_SNN/m3\[8:0\]} \
{/TESTBED/I_SNN/m4\[8:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G6" 3 4 5 6 )} 
wvSetPosition -win $_nWave1 {("G6" 6)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G5" 4)}
wvSelectSignal -win $_nWave1 {( "G5" 1 2 3 4 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetRadix -win $_nWave1 -2Com
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSelectSignal -win $_nWave1 {( "G5" 4 )} 
wvSetCursor -win $_nWave1 112323.441795 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 116257.452237 -snap {("G4" 1)}
wvSetCursor -win $_nWave1 66819.154608 -snap {("G4" 1)}
wvSetCursor -win $_nWave1 68255.507305 -snap {("G1" 5)}
wvSetCursor -win $_nWave1 114818.366770 -snap {("G4" 2)}
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSetCursor -win $_nWave1 96770.861124 -snap {("G4" 2)}
wvSetCursor -win $_nWave1 114698.670712 -snap {("G4" 2)}
wvSetCursor -win $_nWave1 116135.023409 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 114884.864580 -snap {("G4" 2)}
wvSetCursor -win $_nWave1 116334.516839 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 117784.169098 -snap {("G1" 0)}
wvSetCursor -win $_nWave1 117797.468660 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 62230.198565 -snap {("G4" 1)}
wvSetCursor -win $_nWave1 66845.146582 -snap {("G4" 1)}
wvSetCursor -win $_nWave1 96767.739777 -snap {("G4" 3)}
wvSetCursor -win $_nWave1 63800.154032 -snap {("G4" 1)}
wvSetCursor -win $_nWave1 113241.111574 -snap {("G3" 4)}
wvSetCursor -win $_nWave1 114757.261643 -snap {("G4" 2)}
wvSetCursor -win $_nWave1 116167.015216 -snap {("G4" 1)}
wvSetCursor -win $_nWave1 115023.252883 -snap {("G4" 2)}
wvSetCursor -win $_nWave1 113334.208508 -snap {("G3" 4)}
wvSetCursor -win $_nWave1 114690.763833 -snap {("G4" 2)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 113268.404550 -snap {("G1" 4)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSetPosition -win $_nWave1 {("G3" 4)}
wvExpandBus -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G5" 4)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSetPosition -win $_nWave1 {("G3" 4)}
wvCollapseBus -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G5" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 114588.599182 -snap {("G1" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSaveSignal -win $_nWave1 \
           "/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/signal.rc"
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE/01_RTL/SNN_CG.fsdb}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvUnknownSaveResult -win $_nWave1 -clear
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/novas.fsdb}
wvAddSignal -win $_nWave1 -group {"G1" {/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/in_counter\[5:0\]} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/img_flag} \
{/TESTBED/I_SNN/img\[7:0\]} \
{/TESTBED/I_SNN/ker\[7:0\]} \
{/TESTBED/I_SNN/weight\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_SNN/img_temp\[7:0\]} \
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_SNN/col\[2:0\]} \
{/TESTBED/I_SNN/row\[2:0\]} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/qun_counter\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/I_SNN/m1\[8:0\]} \
{/TESTBED/I_SNN/m2\[8:0\]} \
{/TESTBED/I_SNN/m3\[8:0\]} \
{/TESTBED/I_SNN/m4\[8:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/I_SNN/out_data\[9:0\]} \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE/01_RTL/SNN_CG.fsdb}
wvAddSignal -win $_nWave1 -group {"G6" {/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/novas.fsdb}
wvAddSignal -win $_nWave1 -group {"G6" {/TESTBED/I_SNN/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE/01_RTL/SNN_CG.fsdb}
wvSelectSignal -win $_nWave1 {( "G6" 2 3 )} 
wvSetPosition -win $_nWave1 {("G6" 3)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 5 )} 
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/novas.fsdb}
wvAddSignal -win $_nWave1 -group {"G1" {/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE/01_RTL/SNN_CG.fsdb}
wvAddSignal -win $_nWave1 -group {"G1" {/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/novas.fsdb}
wvAddSignal -win $_nWave1 -group {"G1" {/TESTBED/I_SNN/in_counter\[5:0\]} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/img_flag} \
{/TESTBED/I_SNN/img\[7:0\]} \
{/TESTBED/I_SNN/ker\[7:0\]} \
{/TESTBED/I_SNN/weight\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_SNN/img_temp\[7:0\]} \
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_SNN/col\[2:0\]} \
{/TESTBED/I_SNN/row\[2:0\]} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/qun_counter\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/I_SNN/m1\[8:0\]} \
{/TESTBED/I_SNN/m2\[8:0\]} \
{/TESTBED/I_SNN/m3\[8:0\]} \
{/TESTBED/I_SNN/m4\[8:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/I_SNN/out_data\[9:0\]} \
{/TESTBED/I_SNN/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE/01_RTL/SNN_CG.fsdb}
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvSetPosition -win $_nWave1 {("G1" 5)}
wvGetSignalClose -win $_nWave1
wvZoomOut -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 8148.825169 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 8939.014277 -snap {("G1" 3)}
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSetCursor -win $_nWave1 8272.292217 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 8840.240638 -snap {("G1" 3)}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/novas.fsdb}
wvAddSignal -win $_nWave1 -group {"G1" {/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE/01_RTL/SNN_CG.fsdb}
wvAddSignal -win $_nWave1 -group {"G1" {/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/clk} \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/novas.fsdb}
wvAddSignal -win $_nWave1 -group {"G1" {/TESTBED/I_SNN/in_counter\[5:0\]} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/img_flag} \
{/TESTBED/I_SNN/img\[7:0\]} \
{/TESTBED/I_SNN/ker\[7:0\]} \
{/TESTBED/I_SNN/weight\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_SNN/img_temp\[7:0\]} \
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_SNN/col\[2:0\]} \
{/TESTBED/I_SNN/row\[2:0\]} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/qun_counter\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/I_SNN/m1\[8:0\]} \
{/TESTBED/I_SNN/m2\[8:0\]} \
{/TESTBED/I_SNN/m3\[8:0\]} \
{/TESTBED/I_SNN/m4\[8:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/I_SNN/out_data\[9:0\]} \
{/TESTBED/I_SNN/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSetActiveFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE/01_RTL/SNN_CG.fsdb}
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSetPosition -win $_nWave1 {("G1" 6)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 )} {( "G2" 1 2 \
           3 )} {( "G3" 1 2 3 4 )} {( "G4" 1 2 3 )} {( "G5" 1 2 3 4 )} {( "G6" \
           1 2 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 )} 
wvSetPosition -win $_nWave1 {("G1" 4)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G1" 3 4 )} 
wvSetPosition -win $_nWave1 {("G1" 4)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 6)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetCursor -win $_nWave1 4765.828054 -snap {("G6" 0)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G1" 7 8 )} 
wvSetPosition -win $_nWave1 {("G1" 8)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 9062.481325 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 9062.481325 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 2938.515743 -snap {("G1" 1)}
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 62859.543488 -snap {("G1" 7)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 10)}
wvSetPosition -win $_nWave1 {("G1" 10)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
{/TESTBED/I_SNN/clk1} \
{/TESTBED/I_SNN/clk1_sleep} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G1" 9 10 )} 
wvSetPosition -win $_nWave1 {("G1" 10)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 10)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetCursor -win $_nWave1 2839.742104 -snap {("G2" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 63012.642628 -snap {("G2" 1)}
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSetCursor -win $_nWave1 117046.761523 -snap {("G1" 8)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G2" 3 4 )} 
wvSetPosition -win $_nWave1 {("G2" 4)}
wvGetSignalClose -win $_nWave1
wvResizeWindow -win $_nWave1 0 0 1920 1008
wvResizeWindow -win $_nWave1 8 31 1920 1017
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_SNN/clk1} \
{/TESTBED/I_SNN/clk1_sleep} \
{/TESTBED/I_SNN/clk2} \
{/TESTBED/I_SNN/clk2_sleep} \
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G2" 5 6 )} 
wvSetPosition -win $_nWave1 {("G2" 6)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 2)}
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 66464.781290 -snap {("G3" 1)}
wvSetCursor -win $_nWave1 64390.534884 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 64518.940613 -snap {("G1" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/in_counter\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSetPosition -win $_nWave1 {("G3" 3)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 70633.028831 -snap {("G3" 3)}
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 118854.319106 -snap {("G3" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 8050.051531 -snap {("G2" 3)}
wvSetCursor -win $_nWave1 8840.240638 -snap {("G2" 3)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/in_counter\[5:0\]} \
{/TESTBED/I_SNN/clk3} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSetPosition -win $_nWave1 {("G3" 4)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetCursor -win $_nWave1 63781.104472 -snap {("G3" 1)}
wvSetCursor -win $_nWave1 64670.067218 -snap {("G3" 1)}
wvSetCursor -win $_nWave1 70547.098704 -snap {("G3" 1)}
wvSetCursor -win $_nWave1 118278.551364 -snap {("G3" 1)}
wvSetCursor -win $_nWave1 10470.005672 -snap {("G2" 1)}
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSetCursor -win $_nWave1 97512.301992 -snap {("G3" 3)}
wvSetCursor -win $_nWave1 118521.454883 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 119953.672640 -snap {("G1" 3)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
{/TESTBED/I_SNN/in_counter\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSetPosition -win $_nWave1 {("G3" 2)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 115410.085272 -snap {("G3" 2)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
{/TESTBED/I_SNN/qun_counter\[3:0\]} \
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/in_counter\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSetPosition -win $_nWave1 {("G3" 3)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 5)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 5)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSelectSignal -win $_nWave1 {( "G3" 5 )} 
wvSelectSignal -win $_nWave1 {( "G3" 5 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 118669.615340 -snap {("G1" 3)}
wvSetCursor -win $_nWave1 100495.265871 -snap {("G3" 5)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 97581.443538 -snap {("G3" 4)}
wvSetCursor -win $_nWave1 100445.879052 -snap {("G3" 4)}
wvSetCursor -win $_nWave1 115607.632549 -snap {("G3" 4)}
wvSetCursor -win $_nWave1 118472.068063 -snap {("G3" 4)}
wvSetCursor -win $_nWave1 115755.793007 -snap {("G3" 3)}
wvSetCursor -win $_nWave1 115755.793007 -snap {("G3" 3)}
wvSetCursor -win $_nWave1 115755.793007 -snap {("G3" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 8)}
wvSetPosition -win $_nWave1 {("G3" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
{/TESTBED/I_SNN/clk5} \
{/TESTBED/I_SNN/out_data\[9:0\]} \
{/TESTBED/I_SNN/out_valid} \
{/TESTBED/I_SNN/in_counter\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G3" 6 7 8 )} 
wvSetPosition -win $_nWave1 {("G3" 8)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 6)}
wvSetPosition -win $_nWave1 {("G3" 7)}
wvSetPosition -win $_nWave1 {("G3" 8)}
wvSetPosition -win $_nWave1 {("G3" 9)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetCursor -win $_nWave1 14470.338028 -snap {("G5" 0)}
wvSetCursor -win $_nWave1 8593.306542 -snap {("G4" 1)}
wvSetCursor -win $_nWave1 119366.720578 -snap {("G4" 1)}
wvSetCursor -win $_nWave1 120107.522866 -snap {("G4" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 121589.127442 -snap {("G4" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSetCursor -win $_nWave1 8050.051531 -snap {("G1" 6)}
wvSetCursor -win $_nWave1 9037.787915 -snap {("G1" 3)}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 5)}
wvSetPosition -win $_nWave1 {("G4" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G4" 4 5 )} 
wvSetPosition -win $_nWave1 {("G4" 5)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G4" 5)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 2)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 3)}
wvSetPosition -win $_nWave1 {("G5" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
{/TESTBED/I_SNN/clk6} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G5" 3 )} 
wvSetPosition -win $_nWave1 {("G5" 3)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetCursor -win $_nWave1 252479.689168 -snap {("G5" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 252232.755071 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 263789.270766 -snap {("G5" 1)}
wvSelectSignal -win $_nWave1 {( "G3" 5 )} 
wvSelectSignal -win $_nWave1 {( "G3" 6 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G5" 97)}
wvSetPosition -win $_nWave1 {("G5" 97)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/in_valid} \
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
{/TESTBED/I_SNN/abs1\[7:0\]} \
{/TESTBED/I_SNN/abs2\[7:0\]} \
{/TESTBED/I_SNN/abs3\[7:0\]} \
{/TESTBED/I_SNN/abs4\[7:0\]} \
{/TESTBED/I_SNN/add_out\[9:0\]} \
{/TESTBED/I_SNN/addr_row1\[4:0\]} \
{/TESTBED/I_SNN/addr_row2\[4:0\]} \
{/TESTBED/I_SNN/addr_row3\[4:0\]} \
{/TESTBED/I_SNN/cg_en} \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/clk1} \
{/TESTBED/I_SNN/clk1_sleep} \
{/TESTBED/I_SNN/clk2} \
{/TESTBED/I_SNN/clk2_sleep} \
{/TESTBED/I_SNN/clk3} \
{/TESTBED/I_SNN/clk3_sleep} \
{/TESTBED/I_SNN/clk4} \
{/TESTBED/I_SNN/clk4_sleep} \
{/TESTBED/I_SNN/clk5} \
{/TESTBED/I_SNN/clk5_sleep} \
{/TESTBED/I_SNN/clk6} \
{/TESTBED/I_SNN/clk6_sleep} \
{/TESTBED/I_SNN/clk7} \
{/TESTBED/I_SNN/clk7_sleep} \
{/TESTBED/I_SNN/cmp_rst\[19:0\]} \
{/TESTBED/I_SNN/cmplv1_1\[19:0\]} \
{/TESTBED/I_SNN/cmplv1_2\[19:0\]} \
{/TESTBED/I_SNN/cmplv1_3\[19:0\]} \
{/TESTBED/I_SNN/cmplv1_4\[19:0\]} \
{/TESTBED/I_SNN/cmplv2_1\[19:0\]} \
{/TESTBED/I_SNN/cmplv2_2\[19:0\]} \
{/TESTBED/I_SNN/col1} \
{/TESTBED/I_SNN/col2} \
{/TESTBED/I_SNN/col3} \
{/TESTBED/I_SNN/col\[2:0\]} \
{/TESTBED/I_SNN/curr_state\[2:0\]} \
{/TESTBED/I_SNN/div_out1\[7:0\]} \
{/TESTBED/I_SNN/div_out2\[7:0\]} \
{/TESTBED/I_SNN/div_out3\[7:0\]} \
{/TESTBED/I_SNN/div_out4\[7:0\]} \
{/TESTBED/I_SNN/div_out\[7:0\]} \
{/TESTBED/I_SNN/featuremap_2x2_1\[0:3\]} \
{/TESTBED/I_SNN/featuremap_2x2_2\[0:3\]} \
{/TESTBED/I_SNN/featuremap_array1\[0:15\]} \
{/TESTBED/I_SNN/featuremap_array2\[0:15\]} \
{/TESTBED/I_SNN/i\[31:0\]} \
{/TESTBED/I_SNN/img\[7:0\]} \
{/TESTBED/I_SNN/img_flag} \
{/TESTBED/I_SNN/img_temp\[7:0\]} \
{/TESTBED/I_SNN/in_counter\[5:0\]} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/in_valid_r} \
{/TESTBED/I_SNN/ker\[7:0\]} \
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/m1\[8:0\]} \
{/TESTBED/I_SNN/m2\[8:0\]} \
{/TESTBED/I_SNN/m3\[8:0\]} \
{/TESTBED/I_SNN/m4\[8:0\]} \
{/TESTBED/I_SNN/mult1_in1\[7:0\]} \
{/TESTBED/I_SNN/mult1_in2\[7:0\]} \
{/TESTBED/I_SNN/mult1_out\[15:0\]} \
{/TESTBED/I_SNN/mult2_in1\[7:0\]} \
{/TESTBED/I_SNN/mult2_in2\[7:0\]} \
{/TESTBED/I_SNN/mult2_out\[15:0\]} \
{/TESTBED/I_SNN/mult3_in1\[7:0\]} \
{/TESTBED/I_SNN/mult3_in2\[7:0\]} \
{/TESTBED/I_SNN/mult3_out\[15:0\]} \
{/TESTBED/I_SNN/mult4_in1\[7:0\]} \
{/TESTBED/I_SNN/mult4_in2\[7:0\]} \
{/TESTBED/I_SNN/mult4_out\[15:0\]} \
{/TESTBED/I_SNN/mult5_in1\[7:0\]} \
{/TESTBED/I_SNN/mult5_in2\[7:0\]} \
{/TESTBED/I_SNN/mult5_out\[15:0\]} \
{/TESTBED/I_SNN/mult6_in1\[7:0\]} \
{/TESTBED/I_SNN/mult6_in2\[7:0\]} \
{/TESTBED/I_SNN/mult6_out\[15:0\]} \
{/TESTBED/I_SNN/mult7_in1\[7:0\]} \
{/TESTBED/I_SNN/mult7_in2\[7:0\]} \
{/TESTBED/I_SNN/mult7_out\[15:0\]} \
{/TESTBED/I_SNN/mult8_in1\[7:0\]} \
{/TESTBED/I_SNN/mult8_in2\[7:0\]} \
{/TESTBED/I_SNN/mult8_out\[15:0\]} \
{/TESTBED/I_SNN/mult9_in1\[7:0\]} \
{/TESTBED/I_SNN/mult9_in2\[7:0\]} \
{/TESTBED/I_SNN/mult9_out\[15:0\]} \
{/TESTBED/I_SNN/next_state\[2:0\]} \
{/TESTBED/I_SNN/out_data\[9:0\]} \
{/TESTBED/I_SNN/out_valid} \
{/TESTBED/I_SNN/qun_counter\[3:0\]} \
{/TESTBED/I_SNN/row1} \
{/TESTBED/I_SNN/row2} \
{/TESTBED/I_SNN/row3} \
{/TESTBED/I_SNN/row\[2:0\]} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/weight\[7:0\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G5" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 \
           19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 \
           41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 \
           63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 \
           85 86 87 88 89 90 91 92 93 94 95 96 97 )} 
wvSetPosition -win $_nWave1 {("G5" 97)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 96)}
wvSetPosition -win $_nWave1 {("G7" 96)}
wvSetCursor -win $_nWave1 122572.512745 -snap {("G7" 85)}
wvScrollUp -win $_nWave1 30
wvScrollUp -win $_nWave1 33
wvSelectGroup -win $_nWave1 {G7}
wvSelectSignal -win $_nWave1 {( "G7" 1 )} 
wvSelectSignal -win $_nWave1 {( "G7" 9 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 95)}
wvSelectSignal -win $_nWave1 {( "G7" 9 )} 
wvSelectSignal -win $_nWave1 {( "G7" 9 10 11 12 13 14 15 16 17 18 19 20 21 22 \
           23 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 80)}
wvSelectSignal -win $_nWave1 {( "G7" 16 )} 
wvSelectSignal -win $_nWave1 {( "G7" 20 )} 
wvSelectSignal -win $_nWave1 {( "G7" 19 )} 
wvSelectSignal -win $_nWave1 {( "G7" 20 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 79)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 78)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvSelectSignal -win $_nWave1 {( "G7" 25 26 27 28 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 74)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 73)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 72)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 71)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 70)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 69)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 68)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 67)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 66)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvSelectSignal -win $_nWave1 {( "G7" 29 )} 
wvScrollDown -win $_nWave1 31
wvScrollDown -win $_nWave1 3
wvSelectSignal -win $_nWave1 {( "G7" 56 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 65)}
wvSelectSignal -win $_nWave1 {( "G7" 56 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 64)}
wvSelectSignal -win $_nWave1 {( "G7" 56 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 63)}
wvSelectSignal -win $_nWave1 {( "G7" 56 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 62)}
wvSelectSignal -win $_nWave1 {( "G7" 56 )} 
wvSelectSignal -win $_nWave1 {( "G7" 60 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 61)}
wvSelectSignal -win $_nWave1 {( "G7" 60 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 60)}
wvSelectSignal -win $_nWave1 {( "G7" 60 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G7" 59)}
wvScrollUp -win $_nWave1 25
wvSelectSignal -win $_nWave1 {( "G7" 1 )} 
wvScrollDown -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G7" 6 )} 
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 5)}
wvSetPosition -win $_nWave1 {("G3" 6)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G4" 1)}
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSetPosition -win $_nWave1 {("G5" 3)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetCursor -win $_nWave1 116071.918339 -snap {("G7" 1)}
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G7" 7 )} 
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvSetCursor -win $_nWave1 9136.561554 -snap {("G7" 21)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 64943.667259 -snap {("G7" 25)}
wvSelectSignal -win $_nWave1 {( "G7" 25 )} 
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvSetCursor -win $_nWave1 116704.808177 -snap {("G7" 0)}
wvSetCursor -win $_nWave1 116507.260900 -snap {("G7" 1)}
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvSetCursor -win $_nWave1 18026.189011 -snap {("G7" 60)}
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvSetCursor -win $_nWave1 8445.146085 -snap {("G7" 1)}
wvSelectSignal -win $_nWave1 {( "G7" 1 )} 
wvScrollUp -win $_nWave1 3
wvSelectSignal -win $_nWave1 {( "G7" 2 )} 
wvScrollDown -win $_nWave1 26
wvSelectSignal -win $_nWave1 {( "G7" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 \
           19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 \
           41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSelectSignal -win $_nWave1 {( "G7" 1 )} 
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_SNN/clk} \
{/TESTBED/I_SNN/rst_n} \
{/TESTBED/I_SNN/in_valid} \
{/TESTBED/I_SNN/clk7} \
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
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSetPosition -win $_nWave1 {("G1" 4)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 5)}
wvSetPosition -win $_nWave1 {("G3" 6)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G4" 1)}
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 2)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 13334.441186 -snap {("G5" 4)}
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSetCursor -win $_nWave1 63363.289044 -snap {("G1" 7)}
wvSetCursor -win $_nWave1 70692.293014 -snap {("G3" 3)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 3061.982791 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 4296.653271 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 8988.401096 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 7852.504254 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 8988.401096 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 128631.568046 -snap {("G5" 4)}
wvSetCursor -win $_nWave1 121322.318804 -snap {("G5" 2)}
wvSetCursor -win $_nWave1 62276.779021 -snap {("G2" 1)}
wvSetCursor -win $_nWave1 61832.297649 -snap {("G2" 1)}
wvSetCursor -win $_nWave1 62721.260394 -snap {("G2" 1)}
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSetCursor -win $_nWave1 64548.572705 -snap {("G2" 3)}
wvSetCursor -win $_nWave1 3012.595972 -snap {("G1" 7)}
wvSetCursor -win $_nWave1 119797.274217 -snap {("G3" 5)}
wvSetCursor -win $_nWave1 10470.005672 -snap {("G1" 7)}
wvSetCursor -win $_nWave1 66277.111377 -snap {("G3" 3)}
wvSetCursor -win $_nWave1 96946.326106 -snap {("G3" 5)}
wvResizeWindow -win $_nWave1 8 31 1920 1008
wvSetCursor -win $_nWave1 63511.449502 -snap {("G1" 7)}
wvSetCursor -win $_nWave1 70771.311925 -snap {("G3" 3)}
wvSelectSignal -win $_nWave1 {( "G3" 6 )} 
wvSelectSignal -win $_nWave1 {( "G3" 5 )} 
wvSelectSignal -win $_nWave1 {( "G3" 6 )} 
wvResizeWindow -win $_nWave1 8 31 1920 1017
wvSetCursor -win $_nWave1 66079.564100 -snap {("G3" 3)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 30237.314548 -snap {("G1" 7)}
wvSetCursor -win $_nWave1 63165.741767 -snap {("G2" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 29)}
wvSetPosition -win $_nWave1 {("G5" 29)}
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
{/TESTBED/I_SNN/mult1_in1\[7:0\]} \
{/TESTBED/I_SNN/mult1_in2\[7:0\]} \
{/TESTBED/I_SNN/mult1_out\[15:0\]} \
{/TESTBED/I_SNN/mult2_in1\[7:0\]} \
{/TESTBED/I_SNN/mult2_in2\[7:0\]} \
{/TESTBED/I_SNN/mult2_out\[15:0\]} \
{/TESTBED/I_SNN/mult3_in1\[7:0\]} \
{/TESTBED/I_SNN/mult3_in2\[7:0\]} \
{/TESTBED/I_SNN/mult3_out\[15:0\]} \
{/TESTBED/I_SNN/mult4_in1\[7:0\]} \
{/TESTBED/I_SNN/mult4_in2\[7:0\]} \
{/TESTBED/I_SNN/mult4_out\[15:0\]} \
{/TESTBED/I_SNN/mult5_in1\[7:0\]} \
{/TESTBED/I_SNN/mult5_in2\[7:0\]} \
{/TESTBED/I_SNN/mult5_out\[15:0\]} \
{/TESTBED/I_SNN/mult6_in1\[7:0\]} \
{/TESTBED/I_SNN/mult6_in2\[7:0\]} \
{/TESTBED/I_SNN/mult6_out\[15:0\]} \
{/TESTBED/I_SNN/mult7_in1\[7:0\]} \
{/TESTBED/I_SNN/mult7_in2\[7:0\]} \
{/TESTBED/I_SNN/mult7_out\[15:0\]} \
{/TESTBED/I_SNN/mult8_in1\[7:0\]} \
{/TESTBED/I_SNN/mult8_in2\[7:0\]} \
{/TESTBED/I_SNN/mult8_out\[15:0\]} \
{/TESTBED/I_SNN/mult9_in1\[7:0\]} \
{/TESTBED/I_SNN/mult9_in2\[7:0\]} \
{/TESTBED/I_SNN/mult9_out\[15:0\]} \
{/TESTBED/I_SNN/ker_array\[0:8\]} \
{/TESTBED/I_SNN/weight_array\[0:3\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvSelectSignal -win $_nWave1 {( "G5" 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 \
           19 20 21 22 23 24 25 26 27 28 29 )} 
wvSetPosition -win $_nWave1 {("G5" 29)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 3)}
wvSetPosition -win $_nWave1 {("G5" 10)}
wvSetPosition -win $_nWave1 {("G5" 16)}
wvSetPosition -win $_nWave1 {("G5" 17)}
wvSetPosition -win $_nWave1 {("G5" 19)}
wvSetPosition -win $_nWave1 {("G5" 21)}
wvSetPosition -win $_nWave1 {("G5" 22)}
wvSetPosition -win $_nWave1 {("G5" 23)}
wvSetPosition -win $_nWave1 {("G5" 24)}
wvSetPosition -win $_nWave1 {("G5" 25)}
wvSetPosition -win $_nWave1 {("G5" 26)}
wvSetPosition -win $_nWave1 {("G5" 27)}
wvSetPosition -win $_nWave1 {("G5" 28)}
wvSetPosition -win $_nWave1 {("G5" 29)}
wvSetPosition -win $_nWave1 {("G5" 30)}
wvSetPosition -win $_nWave1 {("G5" 31)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 27)}
wvSetCursor -win $_nWave1 10568.779311 -snap {("G6" 4)}
wvSelectSignal -win $_nWave1 {( "G6" 4 )} 
wvSelectSignal -win $_nWave1 {( "G6" 3 )} 
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 0
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalClose -win $_nWave1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G6" 1 )} 
wvSelectSignal -win $_nWave1 {( "G6" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 )} 
wvSelectSignal -win $_nWave1 {( "G6" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 27 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 4398.739055 -snap {("G8" 0)}
wvSetCursor -win $_nWave1 3093.253173 -snap {("G1" 8)}
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 119971.657995 -snap {("G3" 4)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 121767.740482 -snap {("G4" 3)}
wvSetCursor -win $_nWave1 118674.487310 -snap {("G3" 4)}
wvGetSignalOpen -win $_nWave1
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_SNN"
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 9)}
wvSetPosition -win $_nWave1 {("G6" 9)}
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
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvSelectSignal -win $_nWave1 {( "G6" 1 2 3 4 5 6 7 8 9 )} 
wvSetPosition -win $_nWave1 {("G6" 9)}
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSaveSignal -win $_nWave1 \
           "/RAID2/COURSE/iclab/iclab081/Lab08/EXERCISE_wocg/01_RTL/signal_CG.rc"
wvExit
