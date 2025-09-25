wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab04/Exercise/01_RTL/NN.fsdb}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_dp3"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 )} 
wvSetPosition -win $_nWave1 {("G1" 8)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSetPosition -win $_nWave1 {("G1" 3)}
wvGetSignalClose -win $_nWave1
wvZoomOut -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 5 6 7 8 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 5 6 7 8 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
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
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 279060.948081 -snap {("G1" 0)}
wvSetCursor -win $_nWave1 270853.273138 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 284532.731377 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 326483.069977 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 372993.227991 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 416767.494357 -snap {("G1" 5)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 117643.340858 -snap {("G2" 0)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_mac"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvSetPosition -win $_nWave1 {("G1" 5)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 10)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetRadix -win $_nWave1 -format 754
wvSetCursor -win $_nWave1 475133.182844 -snap {("G2" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_mac"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSetPosition -win $_nWave1 {("G2" 2)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 431358.916479 -snap {("G1" 5)}
wvResizeWindow -win $_nWave1 8 31 1920 1017
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_mac"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 577486.239008 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 723454.324698 -snap {("G1" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSelectSignal -win $_nWave1 {( "G1" 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 3 4 5 )} 
wvSetPosition -win $_nWave1 {("G2" 5)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetCursor -win $_nWave1 1112293.882177 -snap {("G3" 3)}
wvSetCursor -win $_nWave1 1020151.528086 -snap {("G3" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_mac"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
{/TESTBED/I_NN/h\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSetPosition -win $_nWave1 {("G3" 4)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvExpandBus -win $_nWave1 {("G2" 3)}
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetCursor -win $_nWave1 577685.768340 -snap {("G2" 3)}
wvSetCursor -win $_nWave1 718180.050816 -snap {("G2" 4)}
wvSetCursor -win $_nWave1 817620.809192 -snap {("G3" 0)}
wvSetCursor -win $_nWave1 807585.503301 -snap {("G2" 5)}
wvSetCursor -win $_nWave1 567650.462449 -snap {("G2" 3)}
wvSetCursor -win $_nWave1 717267.750280 -snap {("G2" 4)}
wvSetCursor -win $_nWave1 828568.415618 -snap {("G2" 5)}
wvSetCursor -win $_nWave1 475508.108357 -snap {("G2" 1)}
wvSetCursor -win $_nWave1 526596.938349 -snap {("G2" 2)}
wvSetCursor -win $_nWave1 571299.664591 -snap {("G2" 3)}
wvSetCursor -win $_nWave1 613265.489227 -snap {("G2" 0)}
wvSetCursor -win $_nWave1 603230.183335 -snap {("G2" 0)}
wvSetCursor -win $_nWave1 608703.986549 -snap {("G2" 0)}
wvSetCursor -win $_nWave1 631511.499938 -snap {("G2" 0)}
wvSetCursor -win $_nWave1 615090.090298 -snap {("G2" 1)}
wvSetCursor -win $_nWave1 676214.226180 -snap {("G2" 2)}
wvSetCursor -win $_nWave1 723653.854029 -snap {("G2" 4)}
wvSetCursor -win $_nWave1 782041.088305 -snap {("G2" 1)}
wvSetCursor -win $_nWave1 830393.016690 -snap {("G2" 2)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 886043.349359 -snap {("G2" 5)}
wvSetCursor -win $_nWave1 626949.997260 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 877832.644539 -snap {("G2" 5)}
wvSetCursor -win $_nWave1 920710.769710 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 876920.344003 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 926184.572923 -snap {("G1" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSelectSignal -win $_nWave1 {( "G3" 1 3 )} 
wvSelectSignal -win $_nWave1 {( "G3" 2 3 )} 
wvSelectSignal -win $_nWave1 {( "G3" 1 2 3 )} 
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 6)}
wvSetPosition -win $_nWave1 {("G4" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
{/TESTBED/I_NN/h\[0\]\[0:2\]} \
{/TESTBED/I_NN/h\[1\]\[0:2\]} \
{/TESTBED/I_NN/h\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
{/TESTBED/I_NN/add2_out\[31:0\]} \
{/TESTBED/I_NN/exp1_out\[31:0\]} \
{/TESTBED/I_NN/recip1_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G4" 4 5 6 )} 
wvSetPosition -win $_nWave1 {("G4" 6)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G4" 1)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSelectSignal -win $_nWave1 {( "G3" 1 2 3 )} 
wvSelectSignal -win $_nWave1 {( "G3" 1 2 3 )} 
wvSetRadix -win $_nWave1 -format 754
wvSetCursor -win $_nWave1 1024713.030763 -snap {("G4" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_mac"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
{/TESTBED/I_NN/h\[0\]\[0:2\]} \
{/TESTBED/I_NN/h\[1\]\[0:2\]} \
{/TESTBED/I_NN/h\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_NN/exp1_out\[31:0\]} \
{/TESTBED/I_NN/y\[0:2\]} \
{/TESTBED/I_NN/add2_out\[31:0\]} \
{/TESTBED/I_NN/recip1_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSetPosition -win $_nWave1 {("G3" 2)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvExpandBus -win $_nWave1 {("G3" 4)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 6)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 8)}
wvSetPosition -win $_nWave1 {("G3" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
{/TESTBED/I_NN/h\[0\]\[0:2\]} \
{/TESTBED/I_NN/h\[1\]\[0:2\]} \
{/TESTBED/I_NN/h\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_NN/exp1_out\[31:0\]} \
{/TESTBED/I_NN/add2_out\[31:0\]} \
{/TESTBED/I_NN/recip1_out\[31:0\]} \
{/TESTBED/I_NN/y\[0\]\[0:2\]} \
{/TESTBED/I_NN/y\[1\]\[0:2\]} \
{/TESTBED/I_NN/y\[2\]\[0:2\]} \
{/TESTBED/I_NN/curr_state\[1:0\]} \
{/TESTBED/I_NN/next_state\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G3" 7 8 )} 
wvSetPosition -win $_nWave1 {("G3" 8)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 7)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 5)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 4 )} 
wvSelectSignal -win $_nWave1 {( "G4" 5 )} 
wvSetCursor -win $_nWave1 1068826.927015 -snap {("G4" 1)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetCursor -win $_nWave1 481628.852659 -snap {("G2" 1)}
wvSetCursor -win $_nWave1 428781.251713 -snap {("G1" 6)}
wvSelectGroup -win $_nWave1 {G5}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 1150345.145224 -snap {("G4" 1)}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSelectSignal -win $_nWave1 {( "G3" 5 )} 
wvSelectSignal -win $_nWave1 {( "G3" 6 )} 
wvSetCursor -win $_nWave1 531805.382115 -snap {("G2" 2)}
wvSetCursor -win $_nWave1 575595.807822 -snap {("G2" 3)}
wvSetCursor -win $_nWave1 980657.245610 -snap {("G3" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/DW_fp_mac"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/I_NN"
wvSetPosition -win $_nWave1 {("G4" 7)}
wvSetPosition -win $_nWave1 {("G4" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
{/TESTBED/I_NN/h\[0\]\[0:2\]} \
{/TESTBED/I_NN/h\[1\]\[0:2\]} \
{/TESTBED/I_NN/h\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_NN/exp1_out\[31:0\]} \
{/TESTBED/I_NN/add2_out\[31:0\]} \
{/TESTBED/I_NN/recip1_out\[31:0\]} \
{/TESTBED/I_NN/y\[0\]\[0:2\]} \
{/TESTBED/I_NN/y\[1\]\[0:2\]} \
{/TESTBED/I_NN/y\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
{/TESTBED/I_NN/curr_state\[1:0\]} \
{/TESTBED/I_NN/next_state\[1:0\]} \
{/TESTBED/I_NN/dp31_out\[31:0\]} \
{/TESTBED/I_NN/dp32_out\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G4" 6 7 )} 
wvSetPosition -win $_nWave1 {("G4" 7)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 6)}
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 6)}
wvSetPosition -win $_nWave1 {("G3" 5)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSelectSignal -win $_nWave1 {( "G2" 1 2 )} 
wvSetRadix -win $_nWave1 -format 754
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/input_counter\[3:0\]} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/dp31_out\[31:0\]} \
{/TESTBED/I_NN/dp32_out\[31:0\]} \
{/TESTBED/I_NN/exp1_in1\[31:0\]} \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
{/TESTBED/I_NN/h\[0\]\[0:2\]} \
{/TESTBED/I_NN/h\[1\]\[0:2\]} \
{/TESTBED/I_NN/h\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_NN/exp1_out\[31:0\]} \
{/TESTBED/I_NN/add2_out\[31:0\]} \
{/TESTBED/I_NN/recip1_out\[31:0\]} \
{/TESTBED/I_NN/y\[0\]\[0:2\]} \
{/TESTBED/I_NN/y\[1\]\[0:2\]} \
{/TESTBED/I_NN/y\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
{/TESTBED/I_NN/curr_state\[1:0\]} \
{/TESTBED/I_NN/next_state\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSetPosition -win $_nWave1 {("G2" 3)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 8)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSetRadix -win $_nWave1 -format 754
wvSelectSignal -win $_nWave1 {( "G4" 1 )} 
wvSelectSignal -win $_nWave1 {( "G3" 5 )} 
wvSelectSignal -win $_nWave1 {( "G4" 1 )} 
wvSelectSignal -win $_nWave1 {( "G4" 1 )} 
wvSetRadix -win $_nWave1 -format 754
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 1025359.971852 -snap {("G1" 4)}
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/I_NN/clk} \
{/TESTBED/I_NN/rst_n} \
{/TESTBED/I_NN/in_valid} \
{/TESTBED/I_NN/U_temp\[0:8\]} \
{/TESTBED/I_NN/V_temp\[0:8\]} \
{/TESTBED/I_NN/W_temp\[0:8\]} \
{/TESTBED/I_NN/data_h_temp\[0:2\]} \
{/TESTBED/I_NN/data_x_temp\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/I_NN/dp31_out\[31:0\]} \
{/TESTBED/I_NN/dp32_out\[31:0\]} \
{/TESTBED/I_NN/add1_out\[31:0\]} \
{/TESTBED/I_NN/mult1_out\[31:0\]} \
{/TESTBED/I_NN/h\[0\]\[0:2\]} \
{/TESTBED/I_NN/h\[1\]\[0:2\]} \
{/TESTBED/I_NN/h\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/I_NN/exp1_in1\[31:0\]} \
{/TESTBED/I_NN/input_counter\[5:0\]} \
{/TESTBED/I_NN/exp1_out\[31:0\]} \
{/TESTBED/I_NN/add2_out\[31:0\]} \
{/TESTBED/I_NN/recip1_out\[31:0\]} \
{/TESTBED/I_NN/y\[0\]\[0:2\]} \
{/TESTBED/I_NN/y\[1\]\[0:2\]} \
{/TESTBED/I_NN/y\[2\]\[0:2\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/I_NN/out\[31:0\]} \
{/TESTBED/I_NN/out_valid} \
{/TESTBED/I_NN/output_counter\[3:0\]} \
{/TESTBED/I_NN/curr_state\[1:0\]} \
{/TESTBED/I_NN/next_state\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSetPosition -win $_nWave1 {("G3" 2)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G1" 8)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 1070974.998630 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 1120239.227550 -snap {("G1" 3)}
wvSetCursor -win $_nWave1 1125713.030763 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 1176801.860755 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 1226066.089675 -snap {("G1" 0)}
wvSetCursor -win $_nWave1 730686.898867 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 774477.324573 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 835601.460456 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 874830.383485 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 925919.213476 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 970621.939719 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 1029009.173994 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 1075536.501308 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 1124800.730228 -snap {("G1" 1)}
