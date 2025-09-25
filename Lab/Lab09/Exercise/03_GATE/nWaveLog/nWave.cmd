wvResizeWindow -win $_nWave1 0 23 1920 1017
wvResizeWindow -win $_nWave1 8 31 893 202
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvResizeWindow -win $_nWave1 8 31 1920 1057
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab09/Exercise/01_RTL/OSB.fsdb}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalClose -win $_nWave1
wvRestoreSignal -win $_nWave1 \
           "/RAID2/COURSE/iclab/iclab081/Lab09/Exercise/01_RTL/signal.rc" \
           -overWriteAutoAlias on -appendSignals on
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvSetCursor -win $_nWave1 25286595.403231 -snap {("G2" 1)}
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 24789282.898976 -snap {("G2" 2)}
wvSetCursor -win $_nWave1 356459.255002 -snap {("G2" 3)}
wvSetCursor -win $_nWave1 354217.372895 -snap {("G2" 2)}
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_b"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dram_r"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_b"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvSelectSignal -win $_nWave1 {( "G3" 2 3 )} 
wvSetPosition -win $_nWave1 {("G3" 3)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetCursor -win $_nWave1 295494.073457 -snap {("G4" 1)}
wvSelectSignal -win $_nWave1 {( "G4" 1 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSetPosition -win $_nWave1 {("G4" 3)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 449343.233045 -snap {("G4" 2)}
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvZoomIn -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSetCursor -win $_nWave1 950478.970069 -snap {("G1" 3)}
wvSetCursor -win $_nWave1 1806054.534048 -snap {("G4" 2)}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetCursor -win $_nWave1 1800940.240492 -snap {("G2" 1)}
wvSetCursor -win $_nWave1 1657270.343206 -snap {("G2" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G4" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G4" 4 )} 
wvSetPosition -win $_nWave1 {("G4" 4)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 2 )} 
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSelectSignal -win $_nWave1 {( "G4" 4 )} 
wvSelectSignal -win $_nWave1 {( "G4" 3 )} 
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSetCursor -win $_nWave1 1131659.461116 -snap {("G5" 0)}
wvSetCursor -win $_nWave1 1124443.403084 -snap {("G4" 4)}
wvSetCursor -win $_nWave1 1265909.831786 -snap {("G5" 0)}
wvSetCursor -win $_nWave1 1265559.537707 -snap {("G4" 4)}
wvSetCursor -win $_nWave1 1263296.637956 -snap {("G4" 3)}
wvSetCursor -win $_nWave1 1121010.521109 -snap {("G4" 3)}
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSetCursor -win $_nWave1 439812.154997 -snap {("G4" 3)}
wvSearchPrev -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 941205.406875 -snap {("G4" 4)}
wvSetCursor -win $_nWave1 945549.053457 -snap {("G1" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvSetPosition -win $_nWave1 {("G4" 5)}
wvSetPosition -win $_nWave1 {("G4" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvSelectSignal -win $_nWave1 {( "G4" 5 )} 
wvSetPosition -win $_nWave1 {("G4" 5)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 1058450.298000 -snap {("G4" 2)}
wvSetCursor -win $_nWave1 954980.465774 -snap {("G2" 2)}
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G4" 4 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 2669818.120039 -snap {("G1" 3)}
wvZoomIn -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSetPosition -win $_nWave1 {("G5" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvSelectSignal -win $_nWave1 {( "G5" 2 )} 
wvSetPosition -win $_nWave1 {("G5" 2)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvGoToTime -win $_nWave1 252750
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G2" 10)}
wvSetPosition -win $_nWave1 {("G2" 10)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvSelectSignal -win $_nWave1 {( "G2" 5 6 7 8 9 10 )} 
wvSetPosition -win $_nWave1 {("G2" 10)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSetPosition -win $_nWave1 {("G2" 7)}
wvSetPosition -win $_nWave1 {("G4" 1)}
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 6)}
wvSetPosition -win $_nWave1 {("G6" 6)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 264817.631029 -snap {("G2" 0)}
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 257023.587766 -snap {("G6" 2)}
wvSetCursor -win $_nWave1 739426.795713 -snap {("G1" 3)}
wvSetCursor -win $_nWave1 700193.858842 -snap {("G5" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G6" 11)}
wvSetPosition -win $_nWave1 {("G6" 11)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvSelectSignal -win $_nWave1 {( "G6" 7 8 9 10 11 )} 
wvSetPosition -win $_nWave1 {("G6" 11)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 7)}
wvSetPosition -win $_nWave1 {("G6" 9)}
wvSetPosition -win $_nWave1 {("G6" 10)}
wvSetPosition -win $_nWave1 {("G6" 11)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 5)}
wvSetPosition -win $_nWave1 {("G7" 5)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 643024.895651 -snap {("G7" 5)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G7" 7)}
wvSetPosition -win $_nWave1 {("G7" 7)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvSelectSignal -win $_nWave1 {( "G7" 6 7 )} 
wvSetPosition -win $_nWave1 {("G7" 7)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 6)}
wvSetPosition -win $_nWave1 {("G8" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 2)}
wvSetPosition -win $_nWave1 {("G8" 2)}
wvSetCursor -win $_nWave1 639073.750640 -snap {("G7" 4)}
wvSetCursor -win $_nWave1 642616.156512 -snap {("G8" 1)}
wvSelectSignal -win $_nWave1 {( "G7" 5 )} 
wvSetPosition -win $_nWave1 {("G7" 5)}
wvSetPosition -win $_nWave1 {("G8" 2)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G9" 1)}
wvSetPosition -win $_nWave1 {("G9" 1)}
wvSelectSignal -win $_nWave1 {( "G6" 3 )} 
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 5)}
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetPosition -win $_nWave1 {("G7" 2)}
wvSetPosition -win $_nWave1 {("G7" 3)}
wvSetPosition -win $_nWave1 {("G7" 4)}
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G8" 1)}
wvSetPosition -win $_nWave1 {("G8" 2)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvSetPosition -win $_nWave1 {("G9" 1)}
wvSetPosition -win $_nWave1 {("G10" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G10" 1)}
wvSetPosition -win $_nWave1 {("G10" 1)}
wvSelectSignal -win $_nWave1 {( "G9" 1 )} 
wvSetCursor -win $_nWave1 648474.750839 -snap {("G9" 1)}
wvSelectSignal -win $_nWave1 {( "G6" 3 )} 
wvSelectSignal -win $_nWave1 {( "G7" 3 )} 
wvSelectSignal -win $_nWave1 {( "G6" 3 )} 
wvSetCursor -win $_nWave1 639754.982539 -snap {("G1" 3)}
wvSelectSignal -win $_nWave1 {( "G6" 3 )} 
wvSetCursor -win $_nWave1 648883.489978 -snap {("G9" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 657603.258278 -snap {("G5" 1)}
wvSetCursor -win $_nWave1 655014.577064 -snap {("G10" 0)}
wvSetCursor -win $_nWave1 654469.591545 -snap {("G10" 0)}
wvSetCursor -win $_nWave1 653652.113267 -snap {("G9" 1)}
wvSelectSignal -win $_nWave1 {( "G9" 1 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvSetPosition -win $_nWave1 {("G10" 2)}
wvSetPosition -win $_nWave1 {("G10" 2)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G10" 2 )} 
wvSetPosition -win $_nWave1 {("G10" 2)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 657875.751038 -snap {("G10" 2)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvSetPosition -win $_nWave1 {("G10" 3)}
wvSetPosition -win $_nWave1 {("G10" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G10" 3 )} 
wvSetPosition -win $_nWave1 {("G10" 3)}
wvGetSignalClose -win $_nWave1
wvResizeWindow -win $_nWave1 91 182 1920 1057
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 4)}
wvSetPosition -win $_nWave1 {("G6" 5)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetPosition -win $_nWave1 {("G7" 2)}
wvSetPosition -win $_nWave1 {("G7" 3)}
wvSetPosition -win $_nWave1 {("G7" 4)}
wvSetPosition -win $_nWave1 {("G8" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 1)}
wvSelectSignal -win $_nWave1 {( "G4" 4 )} 
wvSetPosition -win $_nWave1 {("G4" 4)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G6" 5)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetPosition -win $_nWave1 {("G7" 2)}
wvSetPosition -win $_nWave1 {("G7" 3)}
wvSetPosition -win $_nWave1 {("G7" 4)}
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G8" 1)}
wvSetPosition -win $_nWave1 {("G8" 2)}
wvSetPosition -win $_nWave1 {("G8" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 2)}
wvSetCursor -win $_nWave1 649564.721876 -snap {("G8" 4)}
wvSetCursor -win $_nWave1 540124.193275 -snap {("G8" 3)}
wvSetCursor -win $_nWave1 556337.512458 -snap {("G9" 1)}
wvSetCursor -win $_nWave1 550342.671752 -snap {("G8" 4)}
wvSelectSignal -win $_nWave1 {( "G9" 1 )} 
wvSetPosition -win $_nWave1 {("G9" 1)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvSetPosition -win $_nWave1 {("G8" 4)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 4)}
wvSetPosition -win $_nWave1 {("G8" 5)}
wvSelectSignal -win $_nWave1 {( "G10" 1 )} 
wvSetPosition -win $_nWave1 {("G10" 1)}
wvSetPosition -win $_nWave1 {("G10" 0)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvSetPosition -win $_nWave1 {("G8" 5)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 5)}
wvSetPosition -win $_nWave1 {("G8" 6)}
wvSelectSignal -win $_nWave1 {( "G6" 3 )} 
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G7" 4)}
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G8" 1)}
wvSetPosition -win $_nWave1 {("G8" 2)}
wvSetPosition -win $_nWave1 {("G8" 3)}
wvSetPosition -win $_nWave1 {("G8" 4)}
wvSetPosition -win $_nWave1 {("G8" 5)}
wvSetPosition -win $_nWave1 {("G8" 6)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G9" 1)}
wvSelectSignal -win $_nWave1 {( "G7" 1 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G9" 3)}
wvSetPosition -win $_nWave1 {("G9" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G9" 2 3 )} 
wvSetPosition -win $_nWave1 {("G9" 3)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G9" 2)}
wvSetPosition -win $_nWave1 {("G9" 1)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G9" 0)}
wvSetPosition -win $_nWave1 {("G9" 2)}
wvSetCursor -win $_nWave1 555111.295041 -snap {("G9" 3)}
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSetCursor -win $_nWave1 653365.371755 -snap {("G8" 5)}
wvSelectSignal -win $_nWave1 {( "G6" 4 )} 
wvSetCursor -win $_nWave1 645054.342594 -snap {("G8" 0)}
wvSetCursor -win $_nWave1 644781.849834 -snap {("G7" 4)}
wvSetCursor -win $_nWave1 208880.416825 -snap {("G10" 2)}
wvSetCursor -win $_nWave1 258474.099032 -snap {("G10" 1)}
wvSetCursor -win $_nWave1 208880.416825 -snap {("G10" 1)}
wvSelectSignal -win $_nWave1 {( "G8" 2 )} 
wvSelectSignal -win $_nWave1 {( "G8" 1 )} 
wvSetCursor -win $_nWave1 159014.241858 -snap {("G8" 1)}
wvSetCursor -win $_nWave1 162692.894110 -snap {("G8" 4)}
wvSetCursor -win $_nWave1 166916.531880 -snap {("G8" 6)}
wvSetCursor -win $_nWave1 162965.386869 -snap {("G8" 6)}
wvSetCursor -win $_nWave1 166644.039121 -snap {("G8" 6)}
wvSetCursor -win $_nWave1 158060.517200 -snap {("G9" 1)}
wvSelectSignal -win $_nWave1 {( "G9" 1 )} 
wvSelectSignal -win $_nWave1 {( "G9" 3 )} 
wvSelectSignal -win $_nWave1 {( "G9" 3 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSelectSignal -win $_nWave1 {( "G7" 3 )} 
wvSelectSignal -win $_nWave1 {( "G6" 3 )} 
wvSelectSignal -win $_nWave1 {( "G6" 3 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 162829.140489 -snap {("G6" 3)}
wvSetCursor -win $_nWave1 167052.778260 -snap {("G9" 3)}
wvSetCursor -win $_nWave1 162965.386869 -snap {("G6" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G9" 3)}
wvSetPosition -win $_nWave1 {("G9" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
{/TESTBED/dut_p/user_level_b\[1:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G9" 3 )} 
wvSetPosition -win $_nWave1 {("G9" 3)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G8" 2)}
wvSetPosition -win $_nWave1 {("G7" 2)}
wvSetPosition -win $_nWave1 {("G7" 1)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G6" 4)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 4)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 2)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSelectSignal -win $_nWave1 {( "G9" 2 )} 
wvSelectSignal -win $_nWave1 {( "G9" 2 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 199206.923867 -snap {("G1" 3)}
wvSetCursor -win $_nWave1 158877.995478 -snap {("G8" 1)}
wvSetCursor -win $_nWave1 162420.401350 -snap {("G1" 1)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 651374.997454 -snap {("G8" 3)}
wvSelectSignal -win $_nWave1 {( "G8" 3 )} 
wvSelectSignal -win $_nWave1 {( "G8" 2 )} 
wvSelectSignal -win $_nWave1 {( "G8" 3 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_b"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/DRAM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_b"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G6" 4)}
wvSetPosition -win $_nWave1 {("G6" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_b\[1:0\]} \
{/TESTBED/dut_p/buy_rd2_count\[2:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G6" 4 )} 
wvSetPosition -win $_nWave1 {("G6" 4)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 644971.417608 -snap {("G7" 4)}
wvSetCursor -win $_nWave1 617792.775506 -snap {("G6" 5)}
wvSetCursor -win $_nWave1 617563.668120 -snap {("G6" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 666693.258278 -snap {("G6" 5)}
wvSetCursor -win $_nWave1 666557.011898 -snap {("G6" 4)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_b"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvSetPosition -win $_nWave1 {("G6" 5)}
wvSetPosition -win $_nWave1 {("G6" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_b\[1:0\]} \
{/TESTBED/dut_p/buy_rd2_count\[2:0\]} \
{/TESTBED/inf/OS_inf/C_out_valid} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G6" 5 )} 
wvSetPosition -win $_nWave1 {("G6" 5)}
wvGetSignalClose -win $_nWave1
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G6" 5 )} 
wvSetPosition -win $_nWave1 {("G6" 4)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G5" 2)}
wvSetCursor -win $_nWave1 640125.214238 -snap {("G5" 2)}
wvSetCursor -win $_nWave1 643667.620110 -snap {("G5" 2)}
wvSetCursor -win $_nWave1 648436.243400 -snap {("G7" 1)}
wvSetCursor -win $_nWave1 652387.388411 -snap {("G8" 3)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 649117.475298 -snap {("G1" 2)}
wvSelectSignal -win $_nWave1 {( "G7" 4 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G5" 4)}
wvSetPosition -win $_nWave1 {("G5" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
{/TESTBED/inf/OS_inf/C_out_valid} \
{/TESTBED/dut_p/user_money\[15:0\]} \
{/TESTBED/dut_p/user_money_b\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_b\[1:0\]} \
{/TESTBED/dut_p/buy_rd2_count\[2:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G5" 3 4 )} 
wvSetPosition -win $_nWave1 {("G5" 4)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G5" 3)}
wvSetPosition -win $_nWave1 {("G5" 4)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G6" 1)}
wvSetPosition -win $_nWave1 {("G6" 2)}
wvSetPosition -win $_nWave1 {("G6" 3)}
wvSetPosition -win $_nWave1 {("G6" 4)}
wvSetPosition -win $_nWave1 {("G6" 5)}
wvSetPosition -win $_nWave1 {("G6" 6)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G6" 6)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 8)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G6" 9)}
wvSetPosition -win $_nWave1 {("G6" 9)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
{/TESTBED/inf/OS_inf/C_out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_b\[1:0\]} \
{/TESTBED/dut_p/buy_rd2_count\[2:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
{/TESTBED/dut_p/user_money\[15:0\]} \
{/TESTBED/dut_p/user_money_b\[15:0\]} \
{/TESTBED/dut_p/user_r_money\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G6" 9 )} 
wvSetPosition -win $_nWave1 {("G6" 9)}
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G6" 10)}
wvSetPosition -win $_nWave1 {("G6" 10)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[4:0\]} \
{/TESTBED/dut_p/next_state\[4:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
{/TESTBED/dut_p/lack_money} \
{/TESTBED/dut_p/lack_money_t} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
{/TESTBED/inf/OS_inf/C_out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_b\[1:0\]} \
{/TESTBED/dut_p/buy_rd2_count\[2:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
{/TESTBED/dut_p/user_money\[15:0\]} \
{/TESTBED/dut_p/user_money_b\[15:0\]} \
{/TESTBED/dut_p/user_r_money\[15:0\]} \
{/TESTBED/dut_p/total_fee\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G6" 10 )} 
wvSetPosition -win $_nWave1 {("G6" 10)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 545873.600810 -snap {("G6" 10)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvUnknownSaveResult -win $_nWave1 -clear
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
wvZoomOut -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 2 )} 
wvSelectSignal -win $_nWave1 {( "G1" 2 3 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 4)}
wvSetPosition -win $_nWave1 {("G7" 2)}
wvScrollDown -win $_nWave1 0
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G7" 4)}
wvSetPosition -win $_nWave1 {("G7" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
{/TESTBED/inf/OS_inf/C_out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_b\[1:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
{/TESTBED/dut_p/user_money\[15:0\]} \
{/TESTBED/dut_p/user_money_b\[15:0\]} \
{/TESTBED/dut_p/user_r_money\[15:0\]} \
{/TESTBED/dut_p/total_fee\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G7" 3 4 )} 
wvSetPosition -win $_nWave1 {("G7" 4)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G7" 3)}
wvSetPosition -win $_nWave1 {("G6" 8)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G5" 1)}
wvSetPosition -win $_nWave1 {("G4" 3)}
wvSetPosition -win $_nWave1 {("G4" 2)}
wvSetPosition -win $_nWave1 {("G4" 1)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvScrollDown -win $_nWave1 2
wvScrollUp -win $_nWave1 2
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
{/TESTBED/inf/rst_n} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/full} \
{/TESTBED/dut_p/lack} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/item_t\[1:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
{/TESTBED/inf/out_info\[31:0\]} \
{/TESTBED/inf/out_valid} \
{/TESTBED/inf/err_msg\[3:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G5" \
{/TESTBED/inf/OS_inf/C_in_valid} \
{/TESTBED/inf/OS_inf/C_out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G6" \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/item_num_t\[5:0\]} \
{/TESTBED/dut_p/user_level_b\[1:0\]} \
{/TESTBED/dut_p/user_level_ab\[1:0\]} \
{/TESTBED/dut_p/user_money_ab\[15:0\]} \
{/TESTBED/dut_p/user_money\[15:0\]} \
{/TESTBED/dut_p/user_money_b\[15:0\]} \
{/TESTBED/dut_p/user_r_money\[15:0\]} \
{/TESTBED/dut_p/total_fee\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G7" \
{/TESTBED/dut_p/sell_exp\[11:0\]} \
{/TESTBED/dut_p/sell_history\[15:0\]} \
{/TESTBED/dut_p/sell_level_b\[1:0\]} \
{/TESTBED/dut_p/sell_money_abb\[15:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G8" \
{/TESTBED/dut_p/user_stocks\[17:0\]} \
{/TESTBED/dut_p/sell_stocks\[17:0\]} \
{/TESTBED/dut_p/stock_ab1\[5:0\]} \
{/TESTBED/dut_p/stock_ab2\[5:0\]} \
{/TESTBED/dut_p/stocks_sell_ab\[17:0\]} \
{/TESTBED/dut_p/stocks_user_ab\[17:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G9" \
{/TESTBED/dut_p/user_exp\[11:0\]} \
{/TESTBED/dut_p/user_exp_ab\[12:0\]} \
{/TESTBED/dut_p/user_exp_abb\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G10" \
{/TESTBED/inf/OS_inf/C_data_w\[63:0\]} \
{/TESTBED/inf/OS_inf/C_r_wb} \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSetPosition -win $_nWave1 {("G1" 4)}
wvGetSignalClose -win $_nWave1
wvScrollUp -win $_nWave1 3
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvScrollDown -win $_nWave1 3
wvSelectSignal -win $_nWave1 \
           {( "G2" 1 2 )} {( "G3" 1 )} {( "G4" 1 2 3 )} {( "G5" \
           1 2 )} {( "G6" 1 2 3 4 5 6 7 8 9 )} {( "G7" 1 2 3 4 )} {( "G8" 1 2 \
           3 4 5 6 )} {( "G9" 1 2 3 )} {( "G10" 1 2 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 2)}
wvSetCursor -win $_nWave1 596625.377245 -snap {("G11" 0)}
wvSetCursor -win $_nWave1 866809108.558642 -snap {("G1" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/inf/rst_n} \
{/TESTBED/inf/OS_inf/err_msg\[3:0\]} \
{/TESTBED/inf/OS_inf/out_info\[31:0\]} \
{/TESTBED/inf/OS_inf/out_valid} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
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
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvAddSignal -win $_nWave1 -group {"G10" \
}
wvAddSignal -win $_nWave1 -group {"G11" \
}
wvSelectSignal -win $_nWave1 {( "G1" 3 4 5 )} 
wvSetPosition -win $_nWave1 {("G1" 5)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 5)}
wvSetPosition -win $_nWave1 {("G1" 7)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G5" 0)}
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G7" 0)}
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvSetPosition -win $_nWave1 {("G10" 0)}
wvSetPosition -win $_nWave1 {("G11" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G11" 3)}
wvSetPosition -win $_nWave1 {("G11" 3)}
wvSetCursor -win $_nWave1 866886224.009547 -snap {("G11" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G11" 5)}
wvSetPosition -win $_nWave1 {("G11" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/inf/rst_n} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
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
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvAddSignal -win $_nWave1 -group {"G10" \
}
wvAddSignal -win $_nWave1 -group {"G11" \
{/TESTBED/inf/OS_inf/err_msg\[3:0\]} \
{/TESTBED/inf/OS_inf/out_info\[31:0\]} \
{/TESTBED/inf/OS_inf/out_valid} \
{/TESTBED/dut_p/return_qua\[255:0\]} \
{/TESTBED/dut_p/sell_history_array\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G12" \
}
wvSelectSignal -win $_nWave1 {( "G11" 4 5 )} 
wvSetPosition -win $_nWave1 {("G11" 5)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSetPosition -win $_nWave1 {("G11" 0)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 4)}
wvSetPosition -win $_nWave1 {("G2" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G2" 3)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/inf/rst_n} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/return_qua\[255:0\]} \
{/TESTBED/dut_p/sell_history_array\[255:0\]} \
{/TESTBED/dut_p/user_history\[15:0\]} \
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
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvAddSignal -win $_nWave1 -group {"G10" \
}
wvAddSignal -win $_nWave1 -group {"G11" \
{/TESTBED/inf/OS_inf/err_msg\[3:0\]} \
{/TESTBED/inf/OS_inf/out_info\[31:0\]} \
{/TESTBED/inf/OS_inf/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G12" \
}
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSetPosition -win $_nWave1 {("G2" 3)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/inf/rst_n} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/return_qua\[255:0\]} \
{/TESTBED/dut_p/sell_history_array\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/user_history\[15:0\]} \
{/TESTBED/dut_p/id_t1\[7:0\]} \
{/TESTBED/dut_p/id_t2\[7:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvAddSignal -win $_nWave1 -group {"G10" \
}
wvAddSignal -win $_nWave1 -group {"G11" \
{/TESTBED/inf/OS_inf/err_msg\[3:0\]} \
{/TESTBED/inf/OS_inf/out_info\[31:0\]} \
{/TESTBED/inf/OS_inf/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G12" \
}
wvSelectSignal -win $_nWave1 {( "G3" 2 3 )} 
wvSetPosition -win $_nWave1 {("G3" 3)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G3" 2 3 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G3" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 0)}
wvSetPosition -win $_nWave1 {("G3" 2)}
wvSetCursor -win $_nWave1 866638923.205760 -snap {("G3" 1)}
wvSetCursor -win $_nWave1 866805143.788983 -snap {("G3" 2)}
wvSelectSignal -win $_nWave1 {( "G3" 3 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 )} 
wvSetPosition -win $_nWave1 {("G2" 2)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G3" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G3" 4)}
wvSetCursor -win $_nWave1 866863457.239491 -snap {("G1" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 10833668.962856 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 10845014.414844 -snap {("G1" 3)}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetCursor -win $_nWave1 10286745.978703 -snap {("G2" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvSetPosition -win $_nWave1 {("G3" 5)}
wvSetPosition -win $_nWave1 {("G3" 5)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/inf/rst_n} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/id_t1\[7:0\]} \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/user_history\[15:0\]} \
{/TESTBED/dut_p/sell_history_array\[255:0\]} \
{/TESTBED/inf/OS_inf/complete} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvAddSignal -win $_nWave1 -group {"G10" \
}
wvAddSignal -win $_nWave1 -group {"G11" \
{/TESTBED/inf/OS_inf/err_msg\[3:0\]} \
{/TESTBED/inf/OS_inf/out_info\[31:0\]} \
{/TESTBED/inf/OS_inf/out_valid} \
}
wvAddSignal -win $_nWave1 -group {"G12" \
}
wvSelectSignal -win $_nWave1 {( "G3" 5 )} 
wvSetPosition -win $_nWave1 {("G3" 5)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G6" 0)}
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvSetPosition -win $_nWave1 {("G10" 0)}
wvSetPosition -win $_nWave1 {("G11" 0)}
wvSetPosition -win $_nWave1 {("G11" 1)}
wvSetPosition -win $_nWave1 {("G11" 2)}
wvSetPosition -win $_nWave1 {("G11" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSelectSignal -win $_nWave1 {( "G11" 3 )} 
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchPrev -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvExpandBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvScrollDown -win $_nWave1 18
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 5
wvScrollUp -win $_nWave1 87
wvScrollDown -win $_nWave1 4
wvScrollDown -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G2" 175 )} 
wvScrollDown -win $_nWave1 19
wvScrollUp -win $_nWave1 159
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvCollapseBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvExpandBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 244 )} 
wvSelectSignal -win $_nWave1 {( "G2" 245 )} 
wvSelectSignal -win $_nWave1 {( "G2" 242 )} 
wvSelectSignal -win $_nWave1 {( "G2" 243 )} 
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
wvScrollDown -win $_nWave1 1
wvScrollUp -win $_nWave1 204
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvCollapseBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G11" 3 )} 
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 866921190.747059 -snap {("G11" 3)}
wvSetCursor -win $_nWave1 866873520.465357 -snap {("G11" 3)}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvExpandBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvScrollUp -win $_nWave1 4
wvSelectSignal -win $_nWave1 {( "G2" 237 )} 
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 7
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 10
wvScrollUp -win $_nWave1 6
wvScrollUp -win $_nWave1 29
wvScrollUp -win $_nWave1 6
wvScrollUp -win $_nWave1 5
wvScrollUp -win $_nWave1 9
wvScrollUp -win $_nWave1 7
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 7
wvScrollUp -win $_nWave1 2
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 5
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 5
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 7
wvScrollUp -win $_nWave1 8
wvScrollUp -win $_nWave1 7
wvScrollUp -win $_nWave1 7
wvScrollUp -win $_nWave1 6
wvScrollUp -win $_nWave1 5
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 2
wvScrollUp -win $_nWave1 1
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 2
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 3
wvScrollUp -win $_nWave1 2
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 4
wvScrollUp -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvCollapseBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G11" 3 )} 
wvSearchPrev -win $_nWave1
wvSetCursor -win $_nWave1 10649753193.278162 -snap {("G11" 3)}
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchPrev -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G3" 1 )} 
wvSelectSignal -win $_nWave1 {( "G11" 3 )} 
wvSetCursor -win $_nWave1 10657415708.776791 -snap {("G11" 3)}
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 10661591456.509377 -snap {("G11" 3)}
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvExpandBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvScrollDown -win $_nWave1 4
wvSelectSignal -win $_nWave1 {( "G2" 250 )} 
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollDown -win $_nWave1 1
wvScrollUp -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G2" 256 )} 
wvSelectSignal -win $_nWave1 {( "G2" 257 )} 
wvSelectSignal -win $_nWave1 {( "G2" 251 252 253 254 255 256 257 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSelectSignal -win $_nWave1 {( "G2" 249 )} 
wvScrollUp -win $_nWave1 7
wvScrollUp -win $_nWave1 199
wvSelectSignal -win $_nWave1 {( "G2" 26 27 28 29 30 31 32 33 34 35 36 37 38 39 \
           40 41 42 43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 \
           62 63 64 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 \
           84 85 86 87 88 89 90 91 92 93 94 95 96 97 98 99 100 101 102 103 104 \
           105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 \
           122 123 124 125 126 127 128 129 130 131 132 133 134 135 136 137 138 \
           139 140 141 142 143 144 145 146 147 148 149 150 151 152 153 154 155 \
           156 157 158 159 160 161 162 163 164 165 166 167 168 169 170 171 172 \
           173 174 175 176 177 178 179 180 181 182 183 184 185 186 187 188 189 \
           190 191 192 193 194 195 196 197 198 199 200 201 202 203 204 205 206 \
           207 208 209 210 211 212 213 214 215 216 217 218 219 220 221 222 223 \
           224 225 226 227 228 229 230 231 232 233 234 235 236 237 238 239 240 \
           241 242 243 244 245 246 247 248 249 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSelectSignal -win $_nWave1 {( "G2" 24 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 \
           19 20 21 22 23 24 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSelectSignal -win $_nWave1 {( "G2" 3 )} 
wvSelectSignal -win $_nWave1 {( "G3" 2 )} 
wvSelectSignal -win $_nWave1 {( "G3" 1 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 )} {( "G3" 1 2 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 3 )} {( "G3" 1 2 )} 
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 10654674312.479528 -snap {("G2" 2)}
wvSetCursor -win $_nWave1 10556271546.613190 -snap {("G2" 3)}
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvCollapseBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSelectSignal -win $_nWave1 {( "G2" 1 )} 
wvSetPosition -win $_nWave1 {("G2" 1)}
wvExpandBus -win $_nWave1 {("G2" 1)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSetPosition -win $_nWave1 {("G2" 3)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/DRAM"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G2" 4)}
wvSetPosition -win $_nWave1 {("G2" 4)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/inf/rst_n} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/return_qua\[255:0\]} \
{/TESTBED/dut_p/return_qua\[232\]} \
{/TESTBED/dut_p/return_qua\[7\]} \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/id_t1\[7:0\]} \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/dut_p/user_history\[15:0\]} \
{/TESTBED/dut_p/sell_history_array\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvAddSignal -win $_nWave1 -group {"G10" \
}
wvAddSignal -win $_nWave1 -group {"G11" \
{/TESTBED/inf/OS_inf/err_msg\[3:0\]} \
{/TESTBED/inf/OS_inf/out_info\[31:0\]} \
{/TESTBED/inf/OS_inf/out_valid} \
{/TESTBED/inf/OS_inf/complete} \
}
wvAddSignal -win $_nWave1 -group {"G12" \
}
wvSelectSignal -win $_nWave1 {( "G2" 4 )} 
wvSetPosition -win $_nWave1 {("G2" 4)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G2" 4 )} 
wvExpandBus -win $_nWave1 {("G2" 4)}
wvSelectSignal -win $_nWave1 {( "G2" 259 )} 
wvSelectSignal -win $_nWave1 {( "G2" 260 )} 
wvScrollUp -win $_nWave1 24
wvSelectSignal -win $_nWave1 \
           {( "G2" 200 201 202 203 204 205 206 207 208 209 210 \
           211 212 213 214 215 216 217 218 219 220 221 222 223 224 225 226 227 \
           228 229 230 231 232 233 234 235 236 237 238 239 240 241 242 243 244 \
           245 246 247 248 249 250 251 252 253 254 255 256 257 258 259 260 )} \
           
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 199)}
wvSelectSignal -win $_nWave1 {( "G2" 197 )} 
wvSelectSignal -win $_nWave1 {( "G2" 198 )} 
wvScrollUp -win $_nWave1 179
wvSelectSignal -win $_nWave1 {( "G2" 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 \
           21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 41 42 \
           43 44 45 46 47 48 49 50 51 52 53 54 55 56 57 58 59 60 61 62 63 64 \
           65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 \
           87 88 89 90 91 92 93 94 95 96 97 98 99 100 101 102 103 104 105 106 \
           107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 123 \
           124 125 126 127 128 129 130 131 132 133 134 135 136 137 138 139 140 \
           141 142 143 144 145 146 147 148 149 150 151 152 153 154 155 156 157 \
           158 159 160 161 162 163 164 165 166 167 168 169 170 171 172 173 174 \
           175 176 177 178 179 180 181 182 183 184 185 186 187 188 189 190 191 \
           192 193 194 195 196 197 198 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 5)}
wvSelectSignal -win $_nWave1 {( "G2" 5 )} 
wvSelectSignal -win $_nWave1 {( "G2" 3 5 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 3 5 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 3 5 )} {( "G3" 1 )} 
wvSelectSignal -win $_nWave1 {( "G2" 2 3 5 )} {( "G3" 1 2 )} 
wvSetPosition -win $_nWave1 {("G3" 1)}
wvSetPosition -win $_nWave1 {("G4" 0)}
wvSetPosition -win $_nWave1 {("G8" 0)}
wvSetPosition -win $_nWave1 {("G9" 0)}
wvSetPosition -win $_nWave1 {("G10" 0)}
wvSetPosition -win $_nWave1 {("G11" 0)}
wvSetPosition -win $_nWave1 {("G11" 1)}
wvSetPosition -win $_nWave1 {("G11" 2)}
wvSetPosition -win $_nWave1 {("G11" 3)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSetPosition -win $_nWave1 {("G12" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G12" 5)}
wvSetPosition -win $_nWave1 {("G12" 5)}
wvSelectSignal -win $_nWave1 {( "G12" 2 )} 
wvSelectSignal -win $_nWave1 {( "G12" 3 )} 
wvSetCursor -win $_nWave1 10590135250.550833 -snap {("G12" 3)}
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G12" 5 )} 
wvSelectSignal -win $_nWave1 {( "G12" 4 )} 
wvSelectSignal -win $_nWave1 {( "G12" 5 )} 
wvSelectSignal -win $_nWave1 {( "G12" 4 )} 
wvSelectSignal -win $_nWave1 {( "G12" 2 )} 
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 10613322433.866444 -snap {("G12" 4)}
wvSetCursor -win $_nWave1 10613473359.849939 -snap {("G12" 4)}
wvSetCursor -win $_nWave1 10613322433.866444 -snap {("G12" 4)}
wvSetCursor -win $_nWave1 10613454494.102003 -snap {("G12" 4)}
wvSelectSignal -win $_nWave1 {( "G11" 4 )} {( "G12" 2 )} 
wvSelectSignal -win $_nWave1 {( "G11" 3 4 )} {( "G12" 2 )} 
wvSelectSignal -win $_nWave1 {( "G11" 3 4 )} 
wvSetPosition -win $_nWave1 {("G11" 3)}
wvSetPosition -win $_nWave1 {("G11" 4)}
wvSetPosition -win $_nWave1 {("G12" 1)}
wvSetPosition -win $_nWave1 {("G12" 2)}
wvSetPosition -win $_nWave1 {("G12" 3)}
wvSetPosition -win $_nWave1 {("G12" 4)}
wvSetPosition -win $_nWave1 {("G12" 5)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G12" 7)}
wvSetCursor -win $_nWave1 10613435628.354067 -snap {("G12" 4)}
wvSelectSignal -win $_nWave1 {( "G12" 2 )} 
wvSetCursor -win $_nWave1 10613284702.370571 -snap {("G12" 4)}
wvSetCursor -win $_nWave1 10613445061.228035 -snap {("G12" 4)}
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 10613338210.822613 -snap {("G1" 4)}
wvSetCursor -win $_nWave1 10613439614.217773 -snap {("G1" 4)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/\$unit_0x08175a18"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/inf/OS_inf"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/dut_p"
wvSetPosition -win $_nWave1 {("G12" 8)}
wvSetPosition -win $_nWave1 {("G12" 8)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/dut_p/clk} \
{/TESTBED/inf/rst_n} \
{/TESTBED/dut_p/curr_state\[5:0\]} \
{/TESTBED/dut_p/next_state\[5:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
{/TESTBED/dut_p/return_qua\[255:0\]} \
{/TESTBED/dut_p/return_qua\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G3" \
{/TESTBED/dut_p/user_history\[15:0\]} \
{/TESTBED/dut_p/sell_history_array\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G4" \
}
wvAddSignal -win $_nWave1 -group {"G5" \
}
wvAddSignal -win $_nWave1 -group {"G6" \
}
wvAddSignal -win $_nWave1 -group {"G7" \
}
wvAddSignal -win $_nWave1 -group {"G8" \
}
wvAddSignal -win $_nWave1 -group {"G9" \
}
wvAddSignal -win $_nWave1 -group {"G10" \
}
wvAddSignal -win $_nWave1 -group {"G11" \
{/TESTBED/inf/OS_inf/err_msg\[3:0\]} \
{/TESTBED/inf/OS_inf/out_info\[31:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G12" \
{/TESTBED/dut_p/return_qua\[232\]} \
{/TESTBED/dut_p/return_qua\[7\]} \
{/TESTBED/dut_p/return_qua\[61\]} \
{/TESTBED/dut_p/id_t1\[7:0\]} \
{/TESTBED/dut_p/id_t2\[7:0\]} \
{/TESTBED/inf/OS_inf/out_valid} \
{/TESTBED/inf/OS_inf/complete} \
{/TESTBED/dut_p/sell_history_array\[255:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G13" \
}
wvSelectSignal -win $_nWave1 {( "G12" 8 )} 
wvSetPosition -win $_nWave1 {("G12" 8)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G12" 8 )} 
wvExpandBus -win $_nWave1 {("G12" 8)}
wvSelectSignal -win $_nWave1 {( "G12" 248 )} 
wvScrollUp -win $_nWave1 53
wvSelectSignal -win $_nWave1 {( "G12" 203 )} 
wvScrollDown -win $_nWave1 54
wvSelectSignal -win $_nWave1 {( "G12" 257 )} 
wvScrollUp -win $_nWave1 57
wvScrollDown -win $_nWave1 1
wvSelectSignal -win $_nWave1 {( "G12" 203 257 )} 
wvScrollDown -win $_nWave1 55
wvSetPosition -win $_nWave1 {("G12" 257)}
wvSetPosition -win $_nWave1 {("G12" 256)}
wvSetPosition -win $_nWave1 {("G12" 255)}
wvSetPosition -win $_nWave1 {("G12" 254)}
wvSetPosition -win $_nWave1 {("G12" 253)}
wvSetPosition -win $_nWave1 {("G12" 252)}
wvSetPosition -win $_nWave1 {("G12" 251)}
wvSetPosition -win $_nWave1 {("G12" 250)}
wvSetPosition -win $_nWave1 {("G12" 248)}
wvSetPosition -win $_nWave1 {("G12" 247)}
wvSetPosition -win $_nWave1 {("G12" 246)}
wvSetPosition -win $_nWave1 {("G12" 245)}
wvSetPosition -win $_nWave1 {("G12" 244)}
wvSetPosition -win $_nWave1 {("G12" 243)}
wvSetPosition -win $_nWave1 {("G12" 242)}
wvSetPosition -win $_nWave1 {("G12" 241)}
wvSetPosition -win $_nWave1 {("G12" 240)}
wvSetPosition -win $_nWave1 {("G12" 239)}
wvSetPosition -win $_nWave1 {("G12" 238)}
wvSetPosition -win $_nWave1 {("G12" 237)}
wvSetPosition -win $_nWave1 {("G12" 236)}
wvSetPosition -win $_nWave1 {("G12" 235)}
wvSetPosition -win $_nWave1 {("G12" 234)}
wvSetPosition -win $_nWave1 {("G12" 233)}
wvSetPosition -win $_nWave1 {("G12" 235)}
wvSetPosition -win $_nWave1 {("G12" 237)}
wvSetPosition -win $_nWave1 {("G12" 239)}
wvSetPosition -win $_nWave1 {("G12" 241)}
wvSetPosition -win $_nWave1 {("G12" 242)}
wvSetPosition -win $_nWave1 {("G12" 243)}
wvSetPosition -win $_nWave1 {("G12" 244)}
wvSetPosition -win $_nWave1 {("G12" 245)}
wvSetPosition -win $_nWave1 {("G12" 246)}
wvSetPosition -win $_nWave1 {("G12" 247)}
wvSetPosition -win $_nWave1 {("G12" 248)}
wvSetPosition -win $_nWave1 {("G12" 249)}
wvSetPosition -win $_nWave1 {("G12" 250)}
wvSetPosition -win $_nWave1 {("G12" 251)}
wvSetPosition -win $_nWave1 {("G12" 252)}
wvSetPosition -win $_nWave1 {("G12" 253)}
wvSetPosition -win $_nWave1 {("G12" 254)}
wvSetPosition -win $_nWave1 {("G12" 255)}
wvSetPosition -win $_nWave1 {("G12" 256)}
wvSetPosition -win $_nWave1 {("G12" 257)}
wvSetPosition -win $_nWave1 {("G12" 255)}
wvSetPosition -win $_nWave1 {("G12" 253)}
wvSetPosition -win $_nWave1 {("G12" 249)}
wvSetPosition -win $_nWave1 {("G12" 246)}
wvSetPosition -win $_nWave1 {("G12" 241)}
wvSetPosition -win $_nWave1 {("G12" 234)}
wvSetPosition -win $_nWave1 {("G12" 231)}
wvSetPosition -win $_nWave1 {("G12" 226)}
wvSetPosition -win $_nWave1 {("G12" 222)}
wvSetPosition -win $_nWave1 {("G12" 221)}
wvSetPosition -win $_nWave1 {("G12" 220)}
wvSetPosition -win $_nWave1 {("G12" 219)}
wvSetPosition -win $_nWave1 {("G12" 218)}
wvSetPosition -win $_nWave1 {("G12" 217)}
wvSetPosition -win $_nWave1 {("G12" 216)}
wvSetPosition -win $_nWave1 {("G12" 215)}
wvSetPosition -win $_nWave1 {("G12" 214)}
wvSetPosition -win $_nWave1 {("G12" 213)}
wvSetPosition -win $_nWave1 {("G12" 212)}
wvSetPosition -win $_nWave1 {("G12" 211)}
wvSetPosition -win $_nWave1 {("G12" 210)}
wvSetPosition -win $_nWave1 {("G12" 209)}
wvSetPosition -win $_nWave1 {("G12" 208)}
wvSetPosition -win $_nWave1 {("G12" 207)}
wvSetPosition -win $_nWave1 {("G12" 206)}
wvSetPosition -win $_nWave1 {("G12" 205)}
wvSetPosition -win $_nWave1 {("G12" 204)}
wvSetPosition -win $_nWave1 {("G12" 203)}
wvSetPosition -win $_nWave1 {("G12" 202)}
wvSetPosition -win $_nWave1 {("G12" 201)}
wvSetPosition -win $_nWave1 {("G12" 200)}
wvSetPosition -win $_nWave1 {("G12" 199)}
wvSetPosition -win $_nWave1 {("G12" 198)}
wvSetPosition -win $_nWave1 {("G12" 197)}
wvSetPosition -win $_nWave1 {("G12" 196)}
wvSetPosition -win $_nWave1 {("G12" 197)}
wvSetPosition -win $_nWave1 {("G12" 198)}
wvSetPosition -win $_nWave1 {("G12" 199)}
wvSetPosition -win $_nWave1 {("G12" 198)}
wvSetPosition -win $_nWave1 {("G12" 197)}
wvSetPosition -win $_nWave1 {("G12" 196)}
wvSetPosition -win $_nWave1 {("G12" 195)}
wvSetPosition -win $_nWave1 {("G12" 194)}
wvSetPosition -win $_nWave1 {("G12" 193)}
wvSetPosition -win $_nWave1 {("G12" 192)}
wvSetPosition -win $_nWave1 {("G12" 193)}
wvSetPosition -win $_nWave1 {("G12" 194)}
wvSetPosition -win $_nWave1 {("G12" 195)}
wvSetPosition -win $_nWave1 {("G12" 194)}
wvSetPosition -win $_nWave1 {("G12" 193)}
wvSetPosition -win $_nWave1 {("G12" 192)}
wvSetPosition -win $_nWave1 {("G12" 191)}
wvSetPosition -win $_nWave1 {("G12" 190)}
wvSetPosition -win $_nWave1 {("G12" 189)}
wvSetPosition -win $_nWave1 {("G12" 188)}
wvSetPosition -win $_nWave1 {("G12" 187)}
wvSetPosition -win $_nWave1 {("G12" 186)}
wvSetPosition -win $_nWave1 {("G12" 185)}
wvSetPosition -win $_nWave1 {("G12" 186)}
wvSetPosition -win $_nWave1 {("G12" 187)}
wvSetPosition -win $_nWave1 {("G12" 188)}
wvSetPosition -win $_nWave1 {("G12" 189)}
wvSetPosition -win $_nWave1 {("G12" 192)}
wvSetPosition -win $_nWave1 {("G12" 197)}
wvSetPosition -win $_nWave1 {("G12" 199)}
wvSetPosition -win $_nWave1 {("G12" 205)}
wvSetPosition -win $_nWave1 {("G12" 209)}
wvSetPosition -win $_nWave1 {("G12" 216)}
wvSetPosition -win $_nWave1 {("G12" 224)}
wvSetPosition -win $_nWave1 {("G12" 228)}
wvSetPosition -win $_nWave1 {("G12" 221)}
wvSetPosition -win $_nWave1 {("G12" 211)}
wvSetPosition -win $_nWave1 {("G12" 210)}
wvSetPosition -win $_nWave1 {("G12" 209)}
wvSetPosition -win $_nWave1 {("G12" 211)}
wvSetPosition -win $_nWave1 {("G12" 212)}
wvSetPosition -win $_nWave1 {("G12" 215)}
wvSetPosition -win $_nWave1 {("G12" 217)}
wvSetPosition -win $_nWave1 {("G12" 218)}
wvSetPosition -win $_nWave1 {("G12" 220)}
wvSetPosition -win $_nWave1 {("G12" 222)}
wvSetPosition -win $_nWave1 {("G12" 223)}
wvSetPosition -win $_nWave1 {("G12" 225)}
wvSetPosition -win $_nWave1 {("G12" 226)}
wvSetPosition -win $_nWave1 {("G12" 227)}
wvSetPosition -win $_nWave1 {("G12" 226)}
wvSetPosition -win $_nWave1 {("G12" 225)}
wvSetPosition -win $_nWave1 {("G12" 224)}
wvSetPosition -win $_nWave1 {("G12" 225)}
wvSetPosition -win $_nWave1 {("G12" 226)}
wvSetPosition -win $_nWave1 {("G12" 227)}
wvSetPosition -win $_nWave1 {("G12" 228)}
wvSetPosition -win $_nWave1 {("G12" 229)}
wvSetPosition -win $_nWave1 {("G12" 228)}
wvSetPosition -win $_nWave1 {("G12" 229)}
wvSetPosition -win $_nWave1 {("G12" 230)}
wvSetPosition -win $_nWave1 {("G12" 231)}
wvSetPosition -win $_nWave1 {("G12" 232)}
wvSetPosition -win $_nWave1 {("G12" 231)}
wvSetPosition -win $_nWave1 {("G12" 230)}
wvSetPosition -win $_nWave1 {("G12" 231)}
wvSetPosition -win $_nWave1 {("G12" 232)}
wvSetPosition -win $_nWave1 {("G12" 233)}
wvSetPosition -win $_nWave1 {("G12" 234)}
wvSetPosition -win $_nWave1 {("G12" 235)}
wvSetPosition -win $_nWave1 {("G12" 236)}
wvSetPosition -win $_nWave1 {("G12" 237)}
wvSetPosition -win $_nWave1 {("G12" 238)}
wvSetPosition -win $_nWave1 {("G12" 237)}
wvSetPosition -win $_nWave1 {("G12" 238)}
wvSetPosition -win $_nWave1 {("G12" 239)}
wvSetPosition -win $_nWave1 {("G12" 240)}
wvSetPosition -win $_nWave1 {("G12" 238)}
wvSetPosition -win $_nWave1 {("G12" 237)}
wvSetPosition -win $_nWave1 {("G12" 238)}
wvSetPosition -win $_nWave1 {("G12" 239)}
wvSetPosition -win $_nWave1 {("G12" 240)}
wvSetPosition -win $_nWave1 {("G12" 241)}
wvSetPosition -win $_nWave1 {("G12" 242)}
wvSetPosition -win $_nWave1 {("G12" 243)}
wvSetPosition -win $_nWave1 {("G12" 244)}
wvSetPosition -win $_nWave1 {("G12" 245)}
wvSetPosition -win $_nWave1 {("G12" 246)}
wvSetPosition -win $_nWave1 {("G12" 247)}
wvSetPosition -win $_nWave1 {("G12" 248)}
wvSetPosition -win $_nWave1 {("G12" 249)}
wvSetPosition -win $_nWave1 {("G12" 250)}
wvSetPosition -win $_nWave1 {("G12" 251)}
wvSetPosition -win $_nWave1 {("G12" 252)}
wvSetPosition -win $_nWave1 {("G12" 253)}
wvSetPosition -win $_nWave1 {("G12" 254)}
wvSetPosition -win $_nWave1 {("G12" 255)}
wvSetPosition -win $_nWave1 {("G12" 256)}
wvSetPosition -win $_nWave1 {("G12" 257)}
wvSetPosition -win $_nWave1 {("G12" 258)}
wvSetPosition -win $_nWave1 {("G12" 259)}
wvSetPosition -win $_nWave1 {("G12" 260)}
wvSetPosition -win $_nWave1 {("G12" 261)}
wvSetPosition -win $_nWave1 {("G12" 262)}
wvSetPosition -win $_nWave1 {("G12" 263)}
wvSetPosition -win $_nWave1 {("G12" 264)}
wvSetPosition -win $_nWave1 {("G13" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G13" 2)}
wvSetPosition -win $_nWave1 {("G13" 2)}
wvScrollUp -win $_nWave1 243
wvSelectSignal -win $_nWave1 {( "G12" 8 )} 
wvSetPosition -win $_nWave1 {("G12" 8)}
wvCollapseBus -win $_nWave1 {("G12" 8)}
wvSetPosition -win $_nWave1 {("G12" 8)}
wvSetPosition -win $_nWave1 {("G13" 2)}
wvSelectSignal -win $_nWave1 {( "G13" 1 )} 
wvSelectSignal -win $_nWave1 {( "G13" 1 2 )} 
wvSetPosition -win $_nWave1 {("G13" 1)}
wvSetPosition -win $_nWave1 {("G13" 0)}
wvSetPosition -win $_nWave1 {("G12" 8)}
wvSetPosition -win $_nWave1 {("G12" 7)}
wvSetPosition -win $_nWave1 {("G12" 6)}
wvSetPosition -win $_nWave1 {("G12" 5)}
wvSetPosition -win $_nWave1 {("G12" 4)}
wvSetPosition -win $_nWave1 {("G12" 3)}
wvSetPosition -win $_nWave1 {("G12" 2)}
wvSetPosition -win $_nWave1 {("G12" 3)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G12" 3)}
wvSetPosition -win $_nWave1 {("G12" 5)}
wvSelectSignal -win $_nWave1 {( "G12" 9 )} 
wvSelectSignal -win $_nWave1 {( "G12" 10 )} 
wvSelectSignal -win $_nWave1 {( "G12" 4 )} 
wvSelectSignal -win $_nWave1 {( "G12" 4 5 )} 
wvSelectSignal -win $_nWave1 {( "G12" 4 )} 
wvSelectSignal -win $_nWave1 {( "G12" 4 )} 
wvSelectSignal -win $_nWave1 {( "G12" 10 )} 
wvSetPosition -win $_nWave1 {("G12" 10)}
wvSetPosition -win $_nWave1 {("G13" 0)}
wvSetPosition -win $_nWave1 {("G14" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G14" 1)}
wvSetPosition -win $_nWave1 {("G14" 1)}
wvSelectSignal -win $_nWave1 {( "G12" 5 )} 
wvSelectSignal -win $_nWave1 {( "G12" 4 5 )} 
wvSelectSignal -win $_nWave1 {( "G12" 4 5 )} 
wvSetRadix -win $_nWave1 -format UDec
wvSetCursor -win $_nWave1 10613465259.843876 -snap {("G1" 3)}
wvSelectSignal -win $_nWave1 {( "G12" 4 )} 
wvSelectSignal -win $_nWave1 {( "G14" 1 )} 
wvExpandBus -win $_nWave1 {("G14" 1)}
wvScrollUp -win $_nWave1 164
wvSelectSignal -win $_nWave1 {( "G14" 73 )} 
wvSetPosition -win $_nWave1 {("G14" 73)}
wvSetPosition -win $_nWave1 {("G14" 72)}
wvSetPosition -win $_nWave1 {("G14" 71)}
wvSetPosition -win $_nWave1 {("G14" 70)}
wvSetPosition -win $_nWave1 {("G14" 69)}
wvSetPosition -win $_nWave1 {("G14" 68)}
wvSetPosition -win $_nWave1 {("G14" 67)}
wvSetPosition -win $_nWave1 {("G14" 66)}
wvSetPosition -win $_nWave1 {("G14" 64)}
wvSetPosition -win $_nWave1 {("G14" 63)}
wvSetPosition -win $_nWave1 {("G14" 61)}
wvSetPosition -win $_nWave1 {("G14" 59)}
wvSetPosition -win $_nWave1 {("G14" 58)}
wvSetPosition -win $_nWave1 {("G14" 57)}
wvSetPosition -win $_nWave1 {("G14" 56)}
wvSetPosition -win $_nWave1 {("G14" 55)}
wvSetPosition -win $_nWave1 {("G14" 54)}
wvSetPosition -win $_nWave1 {("G14" 53)}
wvSetPosition -win $_nWave1 {("G14" 52)}
wvSetPosition -win $_nWave1 {("G14" 51)}
wvSetPosition -win $_nWave1 {("G14" 50)}
wvSetPosition -win $_nWave1 {("G14" 49)}
wvSetPosition -win $_nWave1 {("G14" 48)}
wvSetPosition -win $_nWave1 {("G14" 47)}
wvSetPosition -win $_nWave1 {("G14" 46)}
wvSetPosition -win $_nWave1 {("G14" 45)}
wvSetPosition -win $_nWave1 {("G14" 44)}
wvSetPosition -win $_nWave1 {("G14" 43)}
wvSetPosition -win $_nWave1 {("G14" 42)}
wvSetPosition -win $_nWave1 {("G14" 41)}
wvSetPosition -win $_nWave1 {("G14" 40)}
wvSetPosition -win $_nWave1 {("G14" 39)}
wvSetPosition -win $_nWave1 {("G14" 38)}
wvSetPosition -win $_nWave1 {("G14" 37)}
wvSetPosition -win $_nWave1 {("G14" 36)}
wvSetPosition -win $_nWave1 {("G14" 35)}
wvSetPosition -win $_nWave1 {("G14" 34)}
wvSetPosition -win $_nWave1 {("G14" 33)}
wvSetPosition -win $_nWave1 {("G14" 32)}
wvSetPosition -win $_nWave1 {("G14" 33)}
wvSetPosition -win $_nWave1 {("G14" 32)}
wvSetPosition -win $_nWave1 {("G14" 31)}
wvSetPosition -win $_nWave1 {("G14" 30)}
wvSetPosition -win $_nWave1 {("G14" 29)}
wvSetPosition -win $_nWave1 {("G14" 28)}
wvSetPosition -win $_nWave1 {("G14" 27)}
wvSetPosition -win $_nWave1 {("G14" 26)}
wvSetPosition -win $_nWave1 {("G14" 25)}
wvSetPosition -win $_nWave1 {("G14" 24)}
wvSetPosition -win $_nWave1 {("G14" 23)}
wvSetPosition -win $_nWave1 {("G14" 22)}
wvSetPosition -win $_nWave1 {("G14" 21)}
wvSetPosition -win $_nWave1 {("G14" 20)}
wvSetPosition -win $_nWave1 {("G14" 19)}
wvSetPosition -win $_nWave1 {("G14" 18)}
wvSetPosition -win $_nWave1 {("G14" 17)}
wvSetPosition -win $_nWave1 {("G14" 16)}
wvSetPosition -win $_nWave1 {("G14" 15)}
wvSetPosition -win $_nWave1 {("G14" 14)}
wvSetPosition -win $_nWave1 {("G14" 13)}
wvSetPosition -win $_nWave1 {("G14" 12)}
wvSetPosition -win $_nWave1 {("G14" 11)}
wvSetPosition -win $_nWave1 {("G14" 10)}
wvSetPosition -win $_nWave1 {("G14" 9)}
wvSetPosition -win $_nWave1 {("G14" 8)}
wvSetPosition -win $_nWave1 {("G14" 7)}
wvSetPosition -win $_nWave1 {("G14" 6)}
wvSetPosition -win $_nWave1 {("G14" 5)}
wvSetPosition -win $_nWave1 {("G14" 4)}
wvSetPosition -win $_nWave1 {("G14" 3)}
wvSetPosition -win $_nWave1 {("G14" 2)}
wvSetPosition -win $_nWave1 {("G14" 1)}
wvSetPosition -win $_nWave1 {("G14" 0)}
wvSetPosition -win $_nWave1 {("G13" 0)}
wvSetPosition -win $_nWave1 {("G12" 9)}
wvSetPosition -win $_nWave1 {("G12" 8)}
wvSetPosition -win $_nWave1 {("G12" 7)}
wvSetPosition -win $_nWave1 {("G12" 6)}
wvSetPosition -win $_nWave1 {("G12" 5)}
wvSetPosition -win $_nWave1 {("G12" 6)}
wvSetPosition -win $_nWave1 {("G12" 7)}
wvSetPosition -win $_nWave1 {("G12" 6)}
wvSetPosition -win $_nWave1 {("G12" 5)}
wvSetPosition -win $_nWave1 {("G12" 4)}
wvSetPosition -win $_nWave1 {("G12" 3)}
wvSetPosition -win $_nWave1 {("G12" 2)}
wvSetPosition -win $_nWave1 {("G12" 1)}
wvSetPosition -win $_nWave1 {("G12" 0)}
wvSetPosition -win $_nWave1 {("G11" 2)}
wvSetPosition -win $_nWave1 {("G11" 1)}
wvSetPosition -win $_nWave1 {("G11" 2)}
wvSetPosition -win $_nWave1 {("G12" 0)}
wvSetPosition -win $_nWave1 {("G12" 1)}
wvSetPosition -win $_nWave1 {("G12" 2)}
wvSetPosition -win $_nWave1 {("G12" 3)}
wvSetPosition -win $_nWave1 {("G12" 4)}
wvSetPosition -win $_nWave1 {("G12" 5)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G12" 5)}
wvSetPosition -win $_nWave1 {("G12" 6)}
wvSelectSignal -win $_nWave1 {( "G14" 1 )} 
wvSetPosition -win $_nWave1 {("G14" 1)}
wvCollapseBus -win $_nWave1 {("G14" 1)}
wvSetPosition -win $_nWave1 {("G14" 1)}
wvSelectSignal -win $_nWave1 {( "G12" 6 )} 
wvExit
