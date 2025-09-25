wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab07/EXERCISE/01_RTL/CDC.fsdb}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalClose -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvSetPosition -win $_nWave1 {("G1" 51)}
wvSetPosition -win $_nWave1 {("G1" 51)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/u_CDC/cal_out_1\[12:0\]} \
{/TESTBED/u_CDC/cal_out_2\[12:0\]} \
{/TESTBED/u_CDC/cal_out_3\[12:0\]} \
{/TESTBED/u_CDC/cal_out_4\[12:0\]} \
{/TESTBED/u_CDC/cal_out_5\[12:0\]} \
{/TESTBED/u_CDC/clk1} \
{/TESTBED/u_CDC/clk2} \
{/TESTBED/u_CDC/cmp_12} \
{/TESTBED/u_CDC/cmp_13} \
{/TESTBED/u_CDC/cmp_23} \
{/TESTBED/u_CDC/cmp_lv1_1\[20:0\]} \
{/TESTBED/u_CDC/cmp_lv1_2\[20:0\]} \
{/TESTBED/u_CDC/cmp_lv1_3\[20:0\]} \
{/TESTBED/u_CDC/cmp_lv1_4\[20:0\]} \
{/TESTBED/u_CDC/cmp_lv1_5\[20:0\]} \
{/TESTBED/u_CDC/cmp_lv2_1\[20:0\]} \
{/TESTBED/u_CDC/cmp_lv2_2\[20:0\]} \
{/TESTBED/u_CDC/cmp_lv3\[20:0\]} \
{/TESTBED/u_CDC/cmp_temp\[2:0\]} \
{/TESTBED/u_CDC/com_counter\[1:0\]} \
{/TESTBED/u_CDC/curr_state\[3:0\]} \
{/TESTBED/u_CDC/doraemon_data_temp\[0:4\]} \
{/TESTBED/u_CDC/doraemon_id\[4:0\]} \
{/TESTBED/u_CDC/eq_score\[7:0\]} \
{/TESTBED/u_CDC/eq_weight\[2:0\]} \
{/TESTBED/u_CDC/eq_weight_r\[2:0\]} \
{/TESTBED/u_CDC/in_counter\[2:0\]} \
{/TESTBED/u_CDC/in_valid} \
{/TESTBED/u_CDC/in_valid_r} \
{/TESTBED/u_CDC/iq_score\[7:0\]} \
{/TESTBED/u_CDC/iq_weight\[2:0\]} \
{/TESTBED/u_CDC/iq_weight_r\[2:0\]} \
{/TESTBED/u_CDC/next_state\[3:0\]} \
{/TESTBED/u_CDC/out\[7:0\]} \
{/TESTBED/u_CDC/out_counter\[12:0\]} \
{/TESTBED/u_CDC/out_valid} \
{/TESTBED/u_CDC/rdata\[7:0\]} \
{/TESTBED/u_CDC/ready} \
{/TESTBED/u_CDC/rempty} \
{/TESTBED/u_CDC/rinc} \
{/TESTBED/u_CDC/rst_n} \
{/TESTBED/u_CDC/size\[7:0\]} \
{/TESTBED/u_CDC/size_weight\[2:0\]} \
{/TESTBED/u_CDC/size_weight_r\[2:0\]} \
{/TESTBED/u_CDC/start_flag} \
{/TESTBED/u_CDC/w_data_temp1\[7:0\]} \
{/TESTBED/u_CDC/w_data_temp2\[7:0\]} \
{/TESTBED/u_CDC/w_data_temp3\[7:0\]} \
{/TESTBED/u_CDC/wdata\[7:0\]} \
{/TESTBED/u_CDC/wfull} \
{/TESTBED/u_CDC/winc} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 \
           40 41 42 43 44 45 46 47 48 49 50 51 )} 
wvSetPosition -win $_nWave1 {("G1" 51)}
wvGetSignalClose -win $_nWave1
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
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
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
wvSelectSignal -win $_nWave1 {( "G1" 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 )} 
wvSelectSignal -win $_nWave1 {( "G1" 6 7 )} 
wvSetPosition -win $_nWave1 {("G1" 6)}
wvSetPosition -win $_nWave1 {("G1" 3)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSetPosition -win $_nWave1 {("G1" 2)}
wvScrollDown -win $_nWave1 9
wvSelectSignal -win $_nWave1 {( "G1" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 \
           19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 39 40 \
           41 42 43 44 45 46 47 48 49 50 51 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 1)}
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G2" 0)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk1} \
{/TESTBED/clk2} \
{/TESTBED/doraemon_id\[4:0\]} \
{/TESTBED/eq_score\[7:0\]} \
{/TESTBED/eq_weight\[2:0\]} \
{/TESTBED/in_valid} \
{/TESTBED/iq_score\[7:0\]} \
{/TESTBED/iq_weight\[2:0\]} \
{/TESTBED/out\[7:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/ready} \
{/TESTBED/rst_n} \
{/TESTBED/size\[7:0\]} \
{/TESTBED/size_weight\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 )} 
wvSetPosition -win $_nWave1 {("G1" 14)}
wvGetSignalClose -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSetCursor -win $_nWave1 870003005.260040 -snap {("G1" 10)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvSetPosition -win $_nWave1 {("G1" 15)}
wvSetPosition -win $_nWave1 {("G1" 15)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk1} \
{/TESTBED/clk2} \
{/TESTBED/doraemon_id\[4:0\]} \
{/TESTBED/eq_score\[7:0\]} \
{/TESTBED/eq_weight\[2:0\]} \
{/TESTBED/in_valid} \
{/TESTBED/iq_score\[7:0\]} \
{/TESTBED/iq_weight\[2:0\]} \
{/TESTBED/out\[7:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/ready} \
{/TESTBED/rst_n} \
{/TESTBED/size\[7:0\]} \
{/TESTBED/size_weight\[2:0\]} \
{/TESTBED/u_CDC/out_counter\[12:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 15 )} 
wvSetPosition -win $_nWave1 {("G1" 15)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 12)}
wvSetPosition -win $_nWave1 {("G1" 10)}
wvSetPosition -win $_nWave1 {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 10)}
wvMoveSelected -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 10)}
wvSetPosition -win $_nWave1 {("G1" 11)}
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvShowFilterTextField -win $_nWave1 -on
wvSelectSignal -win $_nWave1 {( "G1" 11 )} 
wvSelectSignal -win $_nWave1 {( "G1" 11 )} 
wvSetRadix -win $_nWave1 -format UDec
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 5 )} 
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvSetPosition -win $_nWave1 {("G1" 11)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk1} \
{/TESTBED/clk2} \
{/TESTBED/doraemon_id\[4:0\]} \
{/TESTBED/eq_score\[7:0\]} \
{/TESTBED/eq_weight\[2:0\]} \
{/TESTBED/in_valid} \
{/TESTBED/iq_score\[7:0\]} \
{/TESTBED/iq_weight\[2:0\]} \
{/TESTBED/out\[7:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/u_CDC/out_counter\[12:0\]} \
{/TESTBED/u_CDC/curr_state\[3:0\]} \
{/TESTBED/u_CDC/next_state\[3:0\]} \
{/TESTBED/ready} \
{/TESTBED/rst_n} \
{/TESTBED/size\[7:0\]} \
{/TESTBED/size_weight\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 12 13 )} 
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 11)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvGetSignalClose -win $_nWave1
wvSetCursor -win $_nWave1 120097978.526109 -snap {("G1" 12)}
wvSetCursor -win $_nWave1 120093442.470764 -snap {("G1" 11)}
wvSetCursor -win $_nWave1 120112201.750494 -snap {("G1" 11)}
wvSetCursor -win $_nWave1 120093980.646822 -snap {("G1" 13)}
wvSetCursor -win $_nWave1 120094672.587468 -snap {("G1" 12)}
wvSetCursor -win $_nWave1 120092212.354060 -snap {("G1" 13)}
wvSetCursor -win $_nWave1 120078527.305733 -snap {("G1" 13)}
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 181442.213779 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 186977.738945 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 190668.089056 -snap {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 110181266.743543 -snap {("G1" 10)}
wvSelectSignal -win $_nWave1 {( "G1" 9 )} 
wvSetCursor -win $_nWave1 110228686.080626 -snap {("G1" 10)}
wvSetCursor -win $_nWave1 110181745.726746 -snap {("G1" 10)}
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 225122.105342 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 110084009.834794 -snap {("G1" 16)}
wvSetCursor -win $_nWave1 110192739.021842 -snap {("G1" 11)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 726658574.718768 -snap {("G1" 9)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvSetCursor -win $_nWave1 120079236.808997 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 120093606.305083 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 120109412.750777 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 120077320.876185 -snap {("G1" 11)}
wvSetCursor -win $_nWave1 120078278.842591 -snap {("G1" 1)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC/AFIFO"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetSignalFilter -win $_nWave1 "r*"
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk1} \
{/TESTBED/clk2} \
{/TESTBED/doraemon_id\[4:0\]} \
{/TESTBED/eq_score\[7:0\]} \
{/TESTBED/eq_weight\[2:0\]} \
{/TESTBED/in_valid} \
{/TESTBED/iq_score\[7:0\]} \
{/TESTBED/iq_weight\[2:0\]} \
{/TESTBED/out\[7:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/u_CDC/out_counter\[12:0\]} \
{/TESTBED/u_CDC/curr_state\[3:0\]} \
{/TESTBED/u_CDC/next_state\[3:0\]} \
{/TESTBED/ready} \
{/TESTBED/rst_n} \
{/TESTBED/size\[7:0\]} \
{/TESTBED/size_weight\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/clk1} \
{/TESTBED/clk2} \
{/TESTBED/doraemon_id\[4:0\]} \
{/TESTBED/eq_score\[7:0\]} \
{/TESTBED/eq_weight\[2:0\]} \
{/TESTBED/in_valid} \
{/TESTBED/iq_score\[7:0\]} \
{/TESTBED/iq_weight\[2:0\]} \
{/TESTBED/out\[7:0\]} \
{/TESTBED/out_valid} \
{/TESTBED/u_CDC/out_counter\[12:0\]} \
{/TESTBED/u_CDC/curr_state\[3:0\]} \
{/TESTBED/u_CDC/next_state\[3:0\]} \
{/TESTBED/u_CDC/rinc} \
{/TESTBED/ready} \
{/TESTBED/rst_n} \
{/TESTBED/size\[7:0\]} \
{/TESTBED/size_weight\[2:0\]} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 14 )} 
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 13)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 120166890.735120 -snap {("G1" 10)}
wvSetCursor -win $_nWave1 120094564.271488 -snap {("G1" 11)}
wvSetCursor -win $_nWave1 120110370.717183 -snap {("G1" 1)}
wvSetCursor -win $_nWave1 120094564.271488 -snap {("G1" 2)}
wvSetCursor -win $_nWave1 120110370.717183 -snap {("G1" 2)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSetCursor -win $_nWave1 120185571.080031 -snap {("G1" 10)}
wvSetCursor -win $_nWave1 120205688.374551 -snap {("G1" 10)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 109772397.028641 -snap {("G1" 10)}
wvSetCursor -win $_nWave1 110024799.122187 -snap {("G1" 10)}
wvSearchNext -win $_nWave1
wvSearchPrev -win $_nWave1
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 109770364.588877 -snap {("G1" 9)}
wvSetCursor -win $_nWave1 109952116.155754 -snap {("G1" 9)}
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab07/EXERCISE/03_GATE/CDC_SYN.fsdb}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvSetPosition -win $_nWave1 {("G1" 14)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 105991632.187205 -snap {("G1" 11)}
wvSetCursor -win $_nWave1 109770142.379569 -snap {("G1" 10)}
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 10 )} 
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 109790873.935272 -snap {("G1" 9)}
wvSetCursor -win $_nWave1 109790873.935272 -snap {("G1" 9)}
wvSearchNext -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 1 )} 
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 )} 
wvCut -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalClose -win $_nWave1
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvSetPosition -win $_nWave1 {("G1" 0)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_PATTERN"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvGetSignalClose -win $_nWave1
wvExit
