wvResizeWindow -win $_nWave1 0 23 1920 1017
wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/home/RAID2/COURSE/iclab/iclabta03/Lab04_TA/Exercise/01_RTL/NN.fsdb}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 )} 
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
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
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 5524.740886 -snap {("G2" 0)}
wvSelectGroup -win $_nWave1 {G2}
wvResizeWindow -win $_nWave1 2182 157 960 332
wvResizeWindow -win $_nWave1 1920 23 1920 1017
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 13 )} 
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 13 )} 
wvSetPosition -win $_nWave1 {("G1" 13)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 13 )} 
wvExpandBus -win $_nWave1 {("G1" 13)}
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSetRadix -win $_nWave1 -format 754
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 13)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvSetPosition -win $_nWave1 {("G1" 16)}
wvSetPosition -win $_nWave1 {("G1" 16)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSetPosition -win $_nWave1 {("G1" 16)}
wvSetPosition -win $_nWave1 {("G1" 16)}
wvSetPosition -win $_nWave1 {("G1" 16)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSetPosition -win $_nWave1 {("G1" 16)}
wvGetSignalClose -win $_nWave1
wvResizeWindow -win $_nWave1 1920 23 1920 1017
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectGroup -win $_nWave1 {G2}
wvSelectSignal -win $_nWave1 {( "G1" 15 )} 
wvSetPosition -win $_nWave1 {("G1" 15)}
wvSetPosition -win $_nWave1 {("G1" 16)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 16)}
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSetRadix -win $_nWave1 -format Bin
wvResizeWindow -win $_nWave1 618 187 960 332
wvResizeWindow -win $_nWave1 618 187 960 555
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSetRadix -win $_nWave1 -format Hex
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSetRadix -win $_nWave1 -format Bin
wvSelectSignal -win $_nWave1 {( "G1" 14 15 16 )} 
wvSetRadix -win $_nWave1 -format Hex
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvSelectSignal -win $_nWave1 {( "G1" 13 )} 
wvSetPosition -win $_nWave1 {("G1" 13)}
wvExpandBus -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 19)}
wvResizeWindow -win $_nWave1 0 23 1366 705
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M1"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/S0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 20 21 22 )} 
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 20 21 22 )} 
wvSetPosition -win $_nWave1 {("G1" 22)}
wvGetSignalClose -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 42581.643960 -snap {("G2" 0)}
wvResizeWindow -win $_nWave1 -195 97 960 555
wvSetCursor -win $_nWave1 11070.686325 -snap {("G1" 13)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvSelectSignal -win $_nWave1 {( "G1" 20 )} 
wvSelectSignal -win $_nWave1 {( "G1" 21 )} 
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvSetCursor -win $_nWave1 34938.241606 -snap {("G1" 1)}
wvSelectSignal -win $_nWave1 {( "G1" 20 )} 
wvSelectSignal -win $_nWave1 {( "G1" 21 )} 
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvSetPosition -win $_nWave1 {("G1" 23)}
wvGetSignalClose -win $_nWave1
wvSelectGroup -win $_nWave1 {G2}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvSetPosition -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 24 25 )} 
wvSetPosition -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 24 25 )} 
wvSetPosition -win $_nWave1 {("G1" 25)}
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 35636.688962 -snap {("G2" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G2}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 26)}
wvSetPosition -win $_nWave1 {("G1" 26)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSetPosition -win $_nWave1 {("G1" 26)}
wvSetPosition -win $_nWave1 {("G1" 26)}
wvSetPosition -win $_nWave1 {("G1" 26)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 26 )} 
wvSetPosition -win $_nWave1 {("G1" 26)}
wvGetSignalClose -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 9353.374177 -snap {("G2" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 19 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvSetPosition -win $_nWave1 {("G1" 27)}
wvSetPosition -win $_nWave1 {("G1" 27)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 27 )} 
wvSetPosition -win $_nWave1 {("G1" 27)}
wvSetPosition -win $_nWave1 {("G1" 27)}
wvSetPosition -win $_nWave1 {("G1" 27)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 27 )} 
wvSetPosition -win $_nWave1 {("G1" 27)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 24)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 21)}
wvSetPosition -win $_nWave1 {("G1" 20)}
wvSetPosition -win $_nWave1 {("G1" 19)}
wvSetPosition -win $_nWave1 {("G1" 18)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 18)}
wvSetPosition -win $_nWave1 {("G1" 19)}
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 19)}
wvSetPosition -win $_nWave1 {("G1" 18)}
wvSelectSignal -win $_nWave1 {( "G1" 19 )} 
wvSelectSignal -win $_nWave1 {( "G1" 19 )} 
wvSelectSignal -win $_nWave1 {( "G1" 20 )} 
wvSelectSignal -win $_nWave1 {( "G1" 20 21 22 23 24 25 26 )} 
wvSetPosition -win $_nWave1 {("G1" 20)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 24)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 26)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetCursor -win $_nWave1 9408.667926 -snap {("G3" 0)}
wvSetCursor -win $_nWave1 10043.620067 -snap {("G2" 1)}
wvSelectSignal -win $_nWave1 {( "G1" 19 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvSetPosition -win $_nWave1 {("G2" 8)}
wvSetPosition -win $_nWave1 {("G2" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 8 )} 
wvSetPosition -win $_nWave1 {("G2" 8)}
wvSetPosition -win $_nWave1 {("G2" 8)}
wvSetPosition -win $_nWave1 {("G2" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 8 )} 
wvSetPosition -win $_nWave1 {("G2" 8)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 19)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 19)}
wvSetPosition -win $_nWave1 {("G1" 20)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 10114.523057 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 9517.668043 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 9476.396154 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoom -win $_nWave1 9498.619479 9504.969001
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 11242.466554 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 10408.088330 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 11610.841018 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 21 22 )} 
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 21 22 )} 
wvSetPosition -win $_nWave1 {("G1" 22)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 21 )} 
wvSelectSignal -win $_nWave1 {( "G1" 21 22 )} 
wvSetPosition -win $_nWave1 {("G1" 21)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSetCursor -win $_nWave1 11725.580606 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 11556.490688 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 7 )} 
wvSelectSignal -win $_nWave1 {( "G2" 9 )} 
wvSelectSignal -win $_nWave1 {( "G2" 9 )} 
wvExpandBus -win $_nWave1 {("G2" 9)}
wvSelectSignal -win $_nWave1 {( "G2" 10 11 12 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectSignal -win $_nWave1 {( "G2" 10 11 12 )} 
wvSetRadix -win $_nWave1 -format Hex
wvSetCursor -win $_nWave1 11506.166308 -snap {("G3" 0)}
wvSetCursor -win $_nWave1 11212.271927 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 13)}
wvSetPosition -win $_nWave1 {("G2" 13)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 13 )} 
wvSetPosition -win $_nWave1 {("G2" 13)}
wvSetPosition -win $_nWave1 {("G2" 13)}
wvSetPosition -win $_nWave1 {("G2" 13)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 13 )} 
wvSetPosition -win $_nWave1 {("G2" 13)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 12029.539863 -snap {("G2" 4)}
wvSetCursor -win $_nWave1 11616.879944 -snap {("G2" 4)}
wvSetCursor -win $_nWave1 11345.128291 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 20 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetPosition -win $_nWave1 {("G2" 14)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 14 )} 
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetPosition -win $_nWave1 {("G2" 14)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 14 )} 
wvSetPosition -win $_nWave1 {("G2" 14)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 12)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G1" 20)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 20)}
wvSetPosition -win $_nWave1 {("G1" 21)}
wvSetCursor -win $_nWave1 11671.230275 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 13 )} 
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvSetPosition -win $_nWave1 {("G1" 22)}
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvSetPosition -win $_nWave1 {("G1" 23)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSetPosition -win $_nWave1 {("G2" 11)}
wvSetPosition -win $_nWave1 {("G2" 12)}
wvSetPosition -win $_nWave1 {("G2" 13)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetCursor -win $_nWave1 11046.704716 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 13462.778213 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 15)}
wvSetPosition -win $_nWave1 {("G2" 15)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 15 )} 
wvSetPosition -win $_nWave1 {("G2" 15)}
wvSetPosition -win $_nWave1 {("G2" 15)}
wvSetPosition -win $_nWave1 {("G2" 15)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 15 )} 
wvSetPosition -win $_nWave1 {("G2" 15)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G2" 16)}
wvSetPosition -win $_nWave1 {("G2" 16)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 16 )} 
wvSetPosition -win $_nWave1 {("G2" 16)}
wvSetPosition -win $_nWave1 {("G2" 16)}
wvSetPosition -win $_nWave1 {("G2" 16)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 16 )} 
wvSetPosition -win $_nWave1 {("G2" 16)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 12)}
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSetPosition -win $_nWave1 {("G2" 8)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetCursor -win $_nWave1 12447.232218 -snap {("G2" 15)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 24)}
wvSetPosition -win $_nWave1 {("G1" 24)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 24 )} 
wvSetPosition -win $_nWave1 {("G1" 24)}
wvSetPosition -win $_nWave1 {("G1" 24)}
wvSetPosition -win $_nWave1 {("G1" 24)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 24 )} 
wvSetPosition -win $_nWave1 {("G1" 24)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 24 )} 
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 11)}
wvSetPosition -win $_nWave1 {("G2" 12)}
wvSetPosition -win $_nWave1 {("G2" 13)}
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetPosition -win $_nWave1 {("G2" 15)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 15)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 16)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvSetPosition -win $_nWave1 {("G2" 17)}
wvSetPosition -win $_nWave1 {("G2" 17)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/delta0_mid\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 17 )} 
wvSetPosition -win $_nWave1 {("G2" 17)}
wvSetPosition -win $_nWave1 {("G2" 17)}
wvSetPosition -win $_nWave1 {("G2" 17)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/delta0_mid\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 17 )} 
wvSetPosition -win $_nWave1 {("G2" 17)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 13956.460383 -snap {("G2" 15)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 17 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 16)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G2" 17)}
wvSetPosition -win $_nWave1 {("G2" 17)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 17 )} 
wvSetPosition -win $_nWave1 {("G2" 17)}
wvSetPosition -win $_nWave1 {("G2" 17)}
wvSetPosition -win $_nWave1 {("G2" 17)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 17 )} 
wvSetPosition -win $_nWave1 {("G2" 17)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetPosition -win $_nWave1 {("G2" 11)}
wvSetPosition -win $_nWave1 {("G2" 10)}
wvSetPosition -win $_nWave1 {("G2" 8)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 24)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetCursor -win $_nWave1 23228.727449 -snap {("G1" 24)}
wvSetCursor -win $_nWave1 23234.766375 -snap {("G2" 5)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSetPosition -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSetPosition -win $_nWave1 {("G1" 25)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 25 )} 
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSetPosition -win $_nWave1 {("G2" 11)}
wvSetPosition -win $_nWave1 {("G2" 12)}
wvSetPosition -win $_nWave1 {("G2" 13)}
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetPosition -win $_nWave1 {("G2" 15)}
wvSetPosition -win $_nWave1 {("G2" 16)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 16)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 17)}
wvSelectSignal -win $_nWave1 {( "G1" 24 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G2" 18)}
wvSetPosition -win $_nWave1 {("G2" 18)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/F0\[2\]\[31:0\]} \
{/TESTBED/I_NN/F0\[1\]\[31:0\]} \
{/TESTBED/I_NN/F0\[0\]\[31:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[1\]\[31:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[0\]\[31:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 18 )} 
wvSetPosition -win $_nWave1 {("G2" 18)}
wvSelectSignal -win $_nWave1 {( "G2" 18 )} 
wvScrollDown -win $_nWave1 0
wvScrollUp -win $_nWave1 1
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 24)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 24)}
wvSetPosition -win $_nWave1 {("G1" 25)}
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 0
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 26169.390710 -snap {("G2" 14)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 22208.304175 -snap {("G2" 15)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 25905.054326 -snap {("G2" 12)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvSelectSignal -win $_nWave1 {( "G2" 13 )} 
wvSelectSignal -win $_nWave1 {( "G2" 9 )} 
wvSetPosition -win $_nWave1 {("G2" 9)}
wvCollapseBus -win $_nWave1 {("G2" 9)}
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSelectSignal -win $_nWave1 {( "G1" 13 )} 
wvSetPosition -win $_nWave1 {("G1" 13)}
wvCollapseBus -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 11)}
wvSetPosition -win $_nWave1 {("G2" 11)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 10 11 )} 
wvSetPosition -win $_nWave1 {("G2" 11)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 10 )} 
wvSelectSignal -win $_nWave1 {( "G2" 10 11 )} 
wvSetPosition -win $_nWave1 {("G2" 10)}
wvSetPosition -win $_nWave1 {("G2" 12)}
wvSetPosition -win $_nWave1 {("G2" 16)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G3" 3 4 )} 
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G3" 3 4 )} 
wvSetPosition -win $_nWave1 {("G3" 4)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G2" 14)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 24)}
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSetPosition -win $_nWave1 {("G3" 1)}
wvExpandBus -win $_nWave1 {("G3" 1)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvExpandBus -win $_nWave1 {("G3" 4)}
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSetPosition -win $_nWave1 {("G3" 1)}
wvCollapseBus -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 13)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 21)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 21)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvScrollUp -win $_nWave1 1
wvSetPosition -win $_nWave1 {("G1" 19)}
wvSetPosition -win $_nWave1 {("G1" 17)}
wvSetPosition -win $_nWave1 {("G1" 16)}
wvSetPosition -win $_nWave1 {("G1" 15)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 15)}
wvSetPosition -win $_nWave1 {("G1" 16)}
wvSetPosition -win $_nWave1 {("G1" 17)}
wvSetPosition -win $_nWave1 {("G1" 18)}
wvSetPosition -win $_nWave1 {("G1" 19)}
wvSetPosition -win $_nWave1 {("G1" 18)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 18)}
wvSelectSignal -win $_nWave1 {( "G1" 16 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 21)}
wvSetPosition -win $_nWave1 {("G1" 21)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 19 20 21 )} 
wvSetPosition -win $_nWave1 {("G1" 21)}
wvSetCursor -win $_nWave1 28166.304020 -snap {("G2" 1)}
wvSelectSignal -win $_nWave1 {( "G1" 16 )} 
wvSelectSignal -win $_nWave1 {( "G1" 19 )} 
wvSelectSignal -win $_nWave1 {( "G1" 19 20 21 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 22)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/cs\[2:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvSetPosition -win $_nWave1 {("G1" 22)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/cs\[2:0\]} \
{/TESTBED/I_NN/backprop_count\[9:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/cs\[2:0\]} \
{/TESTBED/I_NN/backprop_count\[9:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvSetPosition -win $_nWave1 {("G1" 23)}
wvGetSignalClose -win $_nWave1
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 22)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/cs\[2:0\]} \
{/TESTBED/I_NN/update_count\[9:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvSetPosition -win $_nWave1 {("G1" 23)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/cs\[2:0\]} \
{/TESTBED/I_NN/update_count\[9:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 23 )} 
wvSetPosition -win $_nWave1 {("G1" 23)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 22 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN/M0"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 26)}
wvSetPosition -win $_nWave1 {("G1" 26)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/cs\[2:0\]} \
{/TESTBED/I_NN/update_count\[9:0\]} \
{/TESTBED/I_NN/sub_a\[31:0\]} \
{/TESTBED/I_NN/sub_b\[31:0\]} \
{/TESTBED/I_NN/sub_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 24 25 26 )} 
wvSetPosition -win $_nWave1 {("G1" 26)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 12 )} 
wvSelectSignal -win $_nWave1 {( "G2" 6 )} 
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 29)}
wvSetPosition -win $_nWave1 {("G1" 29)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/cs\[2:0\]} \
{/TESTBED/I_NN/update_count\[9:0\]} \
{/TESTBED/I_NN/sub_a\[31:0\]} \
{/TESTBED/I_NN/sub_b\[31:0\]} \
{/TESTBED/I_NN/sub_out\[31:0\]} \
{/TESTBED/I_PATTERN/sub_a\[31:0\]} \
{/TESTBED/I_PATTERN/sub_b\[31:0\]} \
{/TESTBED/I_PATTERN/sub_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 27 28 29 )} 
wvSetPosition -win $_nWave1 {("G1" 29)}
wvSetPosition -win $_nWave1 {("G1" 29)}
wvSetPosition -win $_nWave1 {("G1" 29)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk} \
{/TESTBED/data_point\[31:0\]} \
{/TESTBED/in_valid_d} \
{/TESTBED/in_valid_t} \
{/TESTBED/in_valid_w1} \
{/TESTBED/in_valid_w2} \
{/TESTBED/out\[31:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/rst_n} \
{/TESTBED/target\[31:0\]} \
{/TESTBED/weight1\[31:0\]} \
{/TESTBED/weight2\[31:0\]} \
{/TESTBED/I_NN/F0\[2:0\]} \
{/TESTBED/I_NN/M0/in\[31:0\]} \
{/TESTBED/I_NN/M0/w\[31:0\]} \
{/TESTBED/I_NN/M0/mult_out\[31:0\]} \
{/TESTBED/I_NN/M0/acc_out\[31:0\]} \
{/TESTBED/I_NN/forward_count\[9:0\]} \
{/TESTBED/I_NN/mult_a\[31:0\]} \
{/TESTBED/I_NN/mult_b\[31:0\]} \
{/TESTBED/I_NN/mult_out\[31:0\]} \
{/TESTBED/I_NN/cs\[2:0\]} \
{/TESTBED/I_NN/update_count\[9:0\]} \
{/TESTBED/I_NN/sub_a\[31:0\]} \
{/TESTBED/I_NN/sub_b\[31:0\]} \
{/TESTBED/I_NN/sub_out\[31:0\]} \
{/TESTBED/I_PATTERN/sub_a\[31:0\]} \
{/TESTBED/I_PATTERN/sub_b\[31:0\]} \
{/TESTBED/I_PATTERN/sub_out\[31:0\]} \
{/TESTBED/I_NN/predict\[31:0\]} \
{/TESTBED/I_NN/delta_1\[31:0\]} \
{/TESTBED/I_NN/grad_1\[2:0\]} \
{/TESTBED/I_NN/delta_0\[2:0\]} \
{/TESTBED/I_NN/grad_0\[2:0\]} \
{/TESTBED/I_NN/W0\[2:0\]} \
{/TESTBED/I_NN/W1\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_PATTERN/mult_a\[31:0\]} \
{/TESTBED/I_PATTERN/mult_b\[31:0\]} \
{/TESTBED/I_PATTERN/mult_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_out\[31:0\]} \
{/TESTBED/I_PATTERN/add_a\[31:0\]} \
{/TESTBED/I_PATTERN/add_b\[31:0\]} \
{/TESTBED/I_PATTERN/F0_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_d_array\[2:0\]} \
{/TESTBED/I_PATTERN/F0_s_array\[2:0\]} \
{/TESTBED/I_PATTERN/F1\[31:0\]} \
{/TESTBED/I_PATTERN/delta1\[31:0\]} \
{/TESTBED/I_PATTERN/grad1\[2:0\]} \
{/TESTBED/I_PATTERN/delta0\[2:0\]} \
{/TESTBED/I_PATTERN/grad0\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_PATTERN/W1_array\[2:0\]} \
{/TESTBED/I_PATTERN/W2_array\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G1" 27 28 29 )} 
wvSetPosition -win $_nWave1 {("G1" 29)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 27)}
wvSetPosition -win $_nWave1 {("G1" 32)}
wvSetPosition -win $_nWave1 {("G1" 36)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 9)}
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvScrollDown -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G2" 13 )} 
wvOpenFile -win $_nWave1 \
           {/home/RAID2/COURSE/iclab/iclabta03/Lab04_TA/Practice/01_RTL_SIM/VM.fsdb}
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSelectGroup -win $_nWave1 {G1}
wvScrollDown -win $_nWave1 0
wvScrollDown -win $_nWave1 12
wvSelectGroup -win $_nWave1 {G4}
wvSelectGroup -win $_nWave1 {G4}
wvScrollDown -win $_nWave1 0
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvScrollDown -win $_nWave1 12
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 )} {( "G2" 1 2 3 4 \
           5 6 7 8 9 10 11 12 13 14 15 16 17 )} {( "G3" 1 2 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSelectGroup -win $_nWave1 {G2}
wvSelectGroup -win $_nWave1 {G2} {G3} {G4}
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSelectGroup -win $_nWave1 {G1}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/DW_fp_exp"
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div/parameter_check"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_PATTERN"
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_PATTERN/clk} \
{/TESTBED/U_PATTERN/in_valid_1} \
{/TESTBED/U_PATTERN/in_valid_2} \
{/TESTBED/U_PATTERN/vector_1\[31:0\]} \
{/TESTBED/U_PATTERN/vector_1_store\[1:0\]} \
{/TESTBED/U_PATTERN/vector_2\[31:0\]} \
{/TESTBED/U_PATTERN/vector_2_store\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 )} 
wvSetPosition -win $_nWave1 {("G1" 7)}
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_PATTERN/clk} \
{/TESTBED/U_PATTERN/in_valid_1} \
{/TESTBED/U_PATTERN/in_valid_2} \
{/TESTBED/U_PATTERN/vector_1\[31:0\]} \
{/TESTBED/U_PATTERN/vector_1_store\[1:0\]} \
{/TESTBED/U_PATTERN/vector_2\[31:0\]} \
{/TESTBED/U_PATTERN/vector_2_store\[1:0\]} \
{/TESTBED/U_PATTERN/ans\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSetPosition -win $_nWave1 {("G1" 8)}
wvZoomOut -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 5 6 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 5 6 7 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectGroup -win $_nWave1 {G2}
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvSetPosition -win $_nWave1 {("G1" 5)}
wvExpandBus -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 10)}
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvSetPosition -win $_nWave1 {("G1" 9)}
wvExpandBus -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 7 10 )} 
wvSelectSignal -win $_nWave1 {( "G1" 10 11 )} 
wvSelectSignal -win $_nWave1 {( "G1" 10 11 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 7 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvSetRadix -win $_nWave1 -format 754
wvSetCursor -win $_nWave1 3719.379777 -snap {("G2" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 2 )} 
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 0)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_VM"
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 )} 
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 )} 
wvSetPosition -win $_nWave1 {("G1" 5)}
wvGetSignalClose -win $_nWave1
wvSelectGroup -win $_nWave1 {G2}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_VM"
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 6 7 )} 
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 6 7 )} 
wvSetPosition -win $_nWave1 {("G1" 7)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSetPosition -win $_nWave1 {("G1" 6)}
wvExpandBus -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSelectSignal -win $_nWave1 {( "G1" 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSetPosition -win $_nWave1 {("G1" 6)}
wvCollapseBus -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_VM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_VM"
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 11)}
wvSetPosition -win $_nWave1 {("G1" 11)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 10 11 )} 
wvSetPosition -win $_nWave1 {("G1" 11)}
wvSelectGroup -win $_nWave1 {G2}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 12 )} 
wvSetPosition -win $_nWave1 {("G1" 12)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvSelectSignal -win $_nWave1 {( "G1" 10 11 12 )} 
wvSetPosition -win $_nWave1 {("G1" 10)}
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSelectGroup -win $_nWave1 {G3}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 5699.315987 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 5321.564999 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 4 5 6 )} 
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 4 5 6 )} 
wvSetPosition -win $_nWave1 {("G2" 6)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 4 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 2 3 4 5 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 2 3 4 5 6 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSelectGroup -win $_nWave1 {G3}
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvSelectGroup -win $_nWave1 {G2}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_VM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_VM"
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 1 2 3 )} 
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 1 2 3 )} 
wvSetPosition -win $_nWave1 {("G2" 3)}
wvGetSignalClose -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_div"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_VM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/U_VM"
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 4 5 6 )} 
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 4 5 6 )} 
wvSetPosition -win $_nWave1 {("G2" 6)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 2 3 4 5 6 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 2 3 4 5 6 )} 
wvSetRadix -win $_nWave1 -format 754
wvSetCursor -win $_nWave1 4548.695163 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 5629.844541 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectGroup -win $_nWave1 {G3}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
{/TESTBED/U_VM/result\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 7 )} 
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
{/TESTBED/U_VM/result\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 7 )} 
wvSetPosition -win $_nWave1 {("G2" 7)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 7 )} 
wvSelectSignal -win $_nWave1 {( "G2" 7 )} 
wvSetRadix -win $_nWave1 -format 754
wvSetCursor -win $_nWave1 6511.263511 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 6289.823277 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSetPosition -win $_nWave1 {("G2" 9)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
{/TESTBED/U_VM/result\[31:0\]} \
{/TESTBED/U_VM/out\[31:0\]} \
{/TESTBED/U_VM/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 8 9 )} 
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSetPosition -win $_nWave1 {("G2" 9)}
wvSetPosition -win $_nWave1 {("G2" 9)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/cs\[1:0\]} \
{/TESTBED/U_VM/count\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
{/TESTBED/U_VM/result\[31:0\]} \
{/TESTBED/U_VM/out\[31:0\]} \
{/TESTBED/U_VM/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 8 9 )} 
wvSetPosition -win $_nWave1 {("G2" 9)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 8)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 11)}
wvSelectSignal -win $_nWave1 {( "G1" 11 )} 
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvSetRadix -win $_nWave1 -format 754
wvSetCursor -win $_nWave1 3632.540469 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 23235.428633 -snap {("G3" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSelectSignal -win $_nWave1 {( "G1" 8 9 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 2 )} 
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvGetSignalOpen -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/out\[31:0\]} \
{/TESTBED/U_VM/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
{/TESTBED/U_VM/result\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/U_VM/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/U_VM/clk} \
{/TESTBED/U_VM/in_valid_1} \
{/TESTBED/U_VM/in_valid_2} \
{/TESTBED/U_VM/vector_1\[31:0\]} \
{/TESTBED/U_VM/vector_2\[31:0\]} \
{/TESTBED/U_VM/vector_1_store\[1:0\]} \
{/TESTBED/U_VM/vector_2_store\[1:0\]} \
{/TESTBED/U_VM/out\[31:0\]} \
{/TESTBED/U_VM/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/U_VM/mult_a\[31:0\]} \
{/TESTBED/U_VM/mult_b\[31:0\]} \
{/TESTBED/U_VM/mult_out\[31:0\]} \
{/TESTBED/U_VM/add_a\[31:0\]} \
{/TESTBED/U_VM/add_b\[31:0\]} \
{/TESTBED/U_VM/add_out\[31:0\]} \
{/TESTBED/U_VM/result\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/U_VM/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSetPosition -win $_nWave1 {("G3" 1)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 7424.760786 -snap {("G1" 1)}
wvSelectSignal -win $_nWave1 {( "G2" 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 2 )} 
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 2 )} 
