wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab10/Exercise/01_RTL/OSB.fsdb}
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/usertype"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/usertype"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/test_p/test\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvSetPosition -win $_nWave1 {("G1" 1)}
wvGetSignalClose -win $_nWave1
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
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 421584769.410051 -snap {("G2" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/test_p/test\[31:0\]} \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 2 )} 
wvSetPosition -win $_nWave1 {("G1" 2)}
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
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
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvSetRadix -win $_nWave1 -format UDec
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvUnknownSaveResult -win $_nWave1 -clear
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_b"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/check_inst"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvGetSignalClose -win $_nWave1
wvSelectGroup -win $_nWave1 {G2}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetRadix -win $_nWave1 -format UDec
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_b"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 2 3 )} 
wvSetPosition -win $_nWave1 {("G2" 3)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 2 3 )} 
wvSetRadix -win $_nWave1 -format UDec
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 4 )} 
wvSetPosition -win $_nWave1 {("G2" 4)}
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 2112414.776979 -snap {("G2" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
}
wvSelectSignal -win $_nWave1 {( "G2" 5 6 7 )} 
wvSetPosition -win $_nWave1 {("G2" 7)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 6)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvSetPosition -win $_nWave1 {("G3" 7)}
wvSetPosition -win $_nWave1 {("G3" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G3" 4 5 6 7 )} 
wvSetPosition -win $_nWave1 {("G3" 7)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 5)}
wvSetPosition -win $_nWave1 {("G3" 6)}
wvSetPosition -win $_nWave1 {("G3" 7)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSelectSignal -win $_nWave1 {( "G4" 4 )} 
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 1)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSetCursor -win $_nWave1 1044908.828814 -snap {("G4" 2)}
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 727937.892484 -snap {("G4" 2)}
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSetCursor -win $_nWave1 99219209.704839 -snap {("G3" 1)}
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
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
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 78539749.735980 -snap {("G3" 1)}
wvZoomOut -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSetCursor -win $_nWave1 78326131.518572 -snap {("G2" 2)}
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
{/TESTBED/test_p/ran_act\[3:0\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSetPosition -win $_nWave1 {("G3" 2)}
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
{/TESTBED/test_p/ran_act\[3:0\]} \
{/TESTBED/test_p/patcount\[31:0\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSetPosition -win $_nWave1 {("G3" 3)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetCursor -win $_nWave1 78245689.512017 -snap {("G3" 3)}
wvSetCursor -win $_nWave1 78535280.735615 -snap {("G3" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
{/TESTBED/test_p/ran_act\[3:0\]} \
{/TESTBED/test_p/patcount\[31:0\]} \
{/TESTBED/test_p/buy_history\[0:255\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSetPosition -win $_nWave1 {("G3" 4)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 6)}
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvExpandBus -win $_nWave1 {("G5" 1)}
wvSelectSignal -win $_nWave1 {( "G5" 257 )} 
wvSetPosition -win $_nWave1 {("G6" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 1)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvScrollUp -win $_nWave1 233
wvSelectSignal -win $_nWave1 {( "G5" 2 )} 
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSelectSignal -win $_nWave1 {( "G5" 2 )} 
wvSetPosition -win $_nWave1 {("G5" 2)}
wvCollapseBus -win $_nWave1 {("G5" 2)}
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSelectSignal -win $_nWave1 {( "G4" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSetCursor -win $_nWave1 77403729.843409 -snap {("G7" 0)}
wvSelectStuckSignals -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 2 )} 
wvSelectGroup -win $_nWave1 {G4}
wvSelectSignal -win $_nWave1 {( "G4" 1 )} 
wvSelectSignal -win $_nWave1 {( "G4" 2 )} 
wvSelectGroup -win $_nWave1 {G5}
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSelectStuckSignals -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 78533493.135470 -snap {("G3" 1)}
wvSelectSignal -win $_nWave1 {( "G4" 2 )} 
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSelectSignal -win $_nWave1 {( "G4" 2 )} 
wvSelectSignal -win $_nWave1 {( "G3" 4 )} 
wvSelectSignal -win $_nWave1 {( "G3" 6 )} 
wvSelectSignal -win $_nWave1 {( "G3" 5 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 95419532.319738 -snap {("G2" 4)}
wvSelectSignal -win $_nWave1 {( "G2" 4 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 3)}
wvSetPosition -win $_nWave1 {("G5" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
{/TESTBED/test_p/ran_act\[3:0\]} \
{/TESTBED/test_p/patcount\[31:0\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/test_p/buy_history\[0\]\[8:0\]} \
{/TESTBED/test_p/buy_history\[0:255\]} \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/test_p/buy_history\[255\]\[8:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G5" 3 )} 
wvSetPosition -win $_nWave1 {("G5" 3)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G5" 3 )} 
wvExpandBus -win $_nWave1 {("G5" 3)}
wvScrollUp -win $_nWave1 5
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvScrollDown -win $_nWave1 8
wvSelectSignal -win $_nWave1 {( "G5" 257 )} 
wvSelectSignal -win $_nWave1 {( "G5" 258 )} 
wvSelectSignal -win $_nWave1 {( "G5" 258 259 )} 
wvSetPosition -win $_nWave1 {("G5" 258)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 3)}
wvScrollUp -win $_nWave1 237
wvSelectSignal -win $_nWave1 {( "G5" 3 )} 
wvSetPosition -win $_nWave1 {("G5" 3)}
wvCollapseBus -win $_nWave1 {("G5" 3)}
wvSetPosition -win $_nWave1 {("G5" 3)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetCursor -win $_nWave1 78331810.366715 -snap {("G2" 3)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 78535468.076111 -snap {("G4" 2)}
wvSelectSignal -win $_nWave1 {( "G2" 4 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSelectSignal -win $_nWave1 {( "G4" 2 3 )} 
wvSelectSignal -win $_nWave1 {( "G4" 1 2 3 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dram_r"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvSetPosition -win $_nWave1 {("G6" 6)}
wvSetPosition -win $_nWave1 {("G6" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
{/TESTBED/test_p/ran_act\[3:0\]} \
{/TESTBED/test_p/patcount\[31:0\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/test_p/buy_history\[0\]\[8:0\]} \
{/TESTBED/test_p/buy_history\[0:255\]} \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/test_p/buy_history\[255\]\[8:0\]} \
{/TESTBED/dut_p/return_qua\[1\]} \
{/TESTBED/dut_p/return_qua\[0\]} \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G6" 4 5 6 )} 
wvSetPosition -win $_nWave1 {("G6" 6)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 4)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvSetPosition -win $_nWave1 {("G5" 3)}
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G5" 1 )} 
wvSelectSignal -win $_nWave1 {( "G4" 2 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSelectSignal -win $_nWave1 {( "G4" 2 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G4" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
{/TESTBED/test_p/ran_act\[3:0\]} \
{/TESTBED/test_p/patcount\[31:0\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/test_p/buy_history\[0\]\[8:0\]} \
{/TESTBED/test_p/buy_history\[0:255\]} \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/test_p/buy_history\[255\]\[8:0\]} \
{/TESTBED/dut_p/return_qua\[1\]} \
{/TESTBED/dut_p/return_qua\[0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G4" 4 )} 
wvSetPosition -win $_nWave1 {("G4" 4)}
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G4" 5)}
wvSetPosition -win $_nWave1 {("G4" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
{/TESTBED/test_p/ran_act\[3:0\]} \
{/TESTBED/test_p/patcount\[31:0\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/id_t1\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/test_p/buy_history\[0\]\[8:0\]} \
{/TESTBED/test_p/buy_history\[0:255\]} \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/test_p/buy_history\[255\]\[8:0\]} \
{/TESTBED/dut_p/return_qua\[1\]} \
{/TESTBED/dut_p/return_qua\[0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G4" 5 )} 
wvSetPosition -win $_nWave1 {("G4" 5)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 5 )} 
wvSetRadix -win $_nWave1 -format UDec
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvSetPosition -win $_nWave1 {("G4" 10)}
wvSetPosition -win $_nWave1 {("G4" 10)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/test_p/test\[7:0\]} \
{/TESTBED/test_p/ran_ID\[7:0\]} \
{/TESTBED/test_p/ran_ID_sell\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
{/TESTBED/test_p/ran_act\[3:0\]} \
{/TESTBED/test_p/patcount\[31:0\]} \
{/TESTBED/test_p/complete_golden} \
{/TESTBED/test_p/err_msg_golden\[3:0\]} \
{/TESTBED/test_p/out_info_golden\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/id_t1\[7:0\]} \
{/TESTBED/inf/act_valid} \
{/TESTBED/inf/amnt_valid} \
{/TESTBED/inf/id_valid} \
{/TESTBED/inf/item_valid} \
{/TESTBED/inf/num_valid} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/test_p/buy_history\[0\]\[8:0\]} \
{/TESTBED/test_p/buy_history\[0:255\]} \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/test_p/buy_history\[255\]\[8:0\]} \
{/TESTBED/dut_p/return_qua\[1\]} \
{/TESTBED/dut_p/return_qua\[0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G4" 6 7 8 9 10 )} 
wvSetPosition -win $_nWave1 {("G4" 10)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 6)}
wvSetPosition -win $_nWave1 {("G4" 8)}
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 5)}
wvSetPosition -win $_nWave1 {("G7" 5)}
wvSelectSignal -win $_nWave1 {( "G7" 2 )} 
wvSelectSignal -win $_nWave1 {( "G7" 1 )} 
wvSelectSignal -win $_nWave1 {( "G7" 3 )} 
wvSetCursor -win $_nWave1 78222037.416970 -snap {("G3" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 78065502.635015 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 78074530.015750 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 78070196.872997 -snap {("G1" 1)}
wvResizeWindow -win $_nWave1 64 219 893 202
wvResizeWindow -win $_nWave1 64 219 893 606
wvResizeWindow -win $_nWave1 64 219 1617 606
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvUnknownSaveResult -win $_nWave1 -clear
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/DRAM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/CHECKER"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/DRAM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvSetPosition -win $_nWave1 {("G8" 1)}
wvSetPosition -win $_nWave1 {("G8" 1)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/id_t1\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/return_qua\[1\]} \
{/TESTBED/dut_p/return_qua\[0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/inf/act_valid} \
{/TESTBED/inf/amnt_valid} \
{/TESTBED/inf/id_valid} \
{/TESTBED/inf/item_valid} \
{/TESTBED/inf/num_valid} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/inf/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvSelectSignal -win $_nWave1 {( "G8" 1 )} 
wvSetPosition -win $_nWave1 {("G8" 1)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetPosition -win $_nWave1 {("G4" 5)}
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 1)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetCursor -win $_nWave1 45056.445739 -snap {("G4" 5)}
wvSelectSignal -win $_nWave1 {( "G7" 3 )} 
wvSetCursor -win $_nWave1 43903.000728 -snap {("G7" 3)}
wvSetPosition -win $_nWave1 {("G7" 3)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetPosition -win $_nWave1 {("G7" 2)}
wvSetPosition -win $_nWave1 {("G7" 3)}
wvSetPosition -win $_nWave1 {("G7" 2)}
wvSetPosition -win $_nWave1 {("G7" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetPosition -win $_nWave1 {("G7" 2)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSelectSignal -win $_nWave1 {( "G7" 1 2 )} 
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 1)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetCursor -win $_nWave1 36946.285506 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 44011.136198 -snap {("G1" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/DRAM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/DRAM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/CHECKER"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dram_r"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/check_inst"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/CHECKER"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/check_inst"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/CHECKER"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/check_inst"
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_b"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/check_inst"
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
{/TESTBED/inf/rst_n} \
{/TESTBED/inf/id_valid} \
{/TESTBED/inf/act_valid} \
{/TESTBED/check_inst/temp_act\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/id_t1\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/return_qua\[1\]} \
{/TESTBED/dut_p/return_qua\[0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/inf/amnt_valid} \
{/TESTBED/inf/item_valid} \
{/TESTBED/inf/num_valid} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvSetPosition -win $_nWave1 {("G1" 5)}
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/test_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/check_inst"
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 6)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/SystemClock} \
{/TESTBED/inf/rst_n} \
{/TESTBED/inf/id_valid} \
{/TESTBED/inf/act_valid} \
{/TESTBED/check_inst/temp_act\[3:0\]} \
{/TESTBED/check_inst/check_state\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/inf/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/complete} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/id_t1\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/return_qua\[1\]} \
{/TESTBED/dut_p/return_qua\[0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/inf/amnt_valid} \
{/TESTBED/inf/item_valid} \
{/TESTBED/inf/num_valid} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSetPosition -win $_nWave1 {("G1" 6)}
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvUnknownSaveResult -win $_nWave1 -clear
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 15090000.258756 -snap {("G1" 3)}
wvSetCursor -win $_nWave1 15092219.632391 -snap {("G1" 4)}
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 43794.865259 -snap {("G1" 3)}
wvSetCursor -win $_nWave1 36946.285506 -snap {("G1" 4)}
wvZoomAll -win $_nWave1
wvSetCursor -win $_nWave1 36333.517844 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 37523.008012 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 38496.227240 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 39433.401311 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 40406.620539 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 41632.155863 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 42353.058995 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 43506.504006 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 44623.903860 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 43722.774945 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 44407.632921 -snap {("G1" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
