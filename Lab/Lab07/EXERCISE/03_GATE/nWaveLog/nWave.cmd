wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab07/EXERCISE/03_GATE/CDC_SYN.fsdb}
wvGetSignalOpen -win $_nWave1
wvGetSignalSetScope -win $_nWave1 "/TESTBED"
wvGetSignalSetScope -win $_nWave1 "/TESTBED/u_CDC"
wvSetPosition -win $_nWave1 {("G1" 20)}
wvSetPosition -win $_nWave1 {("G1" 20)}
wvAddSignal -win $_nWave1 -clear
wvAddSignal -win $_nWave1 -group {"G1" \
{/TESTBED/u_CDC/clk1} \
{/TESTBED/u_CDC/clk2} \
{/TESTBED/u_CDC/com_counter\[1:0\]} \
{/TESTBED/u_CDC/curr_state\[2:0\]} \
{/TESTBED/u_CDC/doraemon_id\[4:0\]} \
{/TESTBED/u_CDC/eq_score\[7:0\]} \
{/TESTBED/u_CDC/eq_weight\[2:0\]} \
{/TESTBED/u_CDC/in_counter\[2:0\]} \
{/TESTBED/u_CDC/in_valid} \
{/TESTBED/u_CDC/iq_score\[7:0\]} \
{/TESTBED/u_CDC/iq_weight\[2:0\]} \
{/TESTBED/u_CDC/next_state\[2:0\]} \
{/TESTBED/u_CDC/out\[7:0\]} \
{/TESTBED/u_CDC/out_valid} \
{/TESTBED/u_CDC/ready} \
{/TESTBED/u_CDC/rst_n} \
{/TESTBED/u_CDC/size\[7:0\]} \
{/TESTBED/u_CDC/size_weight\[2:0\]} \
{/TESTBED/u_CDC/wfull} \
{/TESTBED/u_CDC/winc} \
}
wvAddSignal -win $_nWave1 -group {"G2" \
}
wvSelectSignal -win $_nWave1 {( "G1" 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           18 19 20 )} 
wvSetPosition -win $_nWave1 {("G1" 20)}
wvGetSignalClose -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSetCursor -win $_nWave1 199075187.413016 -snap {("G1" 15)}
wvSetCursor -win $_nWave1 273598.552326 -snap {("G1" 14)}
wvSetCursor -win $_nWave1 112210.734603 -snap {("G1" 14)}
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 14 )} 
wvSearchNext -win $_nWave1
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 650312.211904 -snap {("G1" 14)}
wvSetCursor -win $_nWave1 703867.335237 -snap {("G1" 14)}
wvSetCursor -win $_nWave1 446292.694444 -snap {("G1" 14)}
wvSetCursor -win $_nWave1 431841.311957 -snap {("G1" 13)}
wvSetCursor -win $_nWave1 425040.661375 -snap {("G1" 13)}
wvZoomIn -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 397838.059047 -snap {("G1" 4)}
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSearchNext -win $_nWave1
wvSetCursor -win $_nWave1 691116.115396 -snap {("G1" 17)}
wvSetCursor -win $_nWave1 9246887.100413 -snap {("G1" 14)}
wvSetCursor -win $_nWave1 252474.152857 -snap {("G1" 14)}
wvSelectSignal -win $_nWave1 {( "G1" 16 )} 
wvSetCursor -win $_nWave1 19551.870423 -snap {("G1" 17)}
wvSetCursor -win $_nWave1 19551.870423 -snap {("G1" 15)}
wvSetCursor -win $_nWave1 221021.143915 -snap {("G1" 3)}
wvZoomOut -win $_nWave1
wvZoomIn -win $_nWave1
wvZoomIn -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 20 )} 
wvSetCursor -win $_nWave1 395287.815079 -snap {("G1" 20)}
wvSetCursor -win $_nWave1 381261.473253 -snap {("G1" 14)}
wvSetCursor -win $_nWave1 388062.123835 -snap {("G1" 14)}
wvSetCursor -win $_nWave1 375735.944656 -snap {("G2" 0)}
wvSetCursor -win $_nWave1 384236.757883 -snap {("G1" 20)}
wvSelectSignal -win $_nWave1 {( "G1" 14 )} 
wvSelectSignal -win $_nWave1 {( "G1" 13 )} 
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvUnknownSaveResult -win $_nWave1 -clear
wvSetCursor -win $_nWave1 293703.097010 -snap {("G1" 14)}
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSelectSignal -win $_nWave1 {( "G1" 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 3 )} 
wvSelectSignal -win $_nWave1 {( "G1" 4 )} 
wvSelectSignal -win $_nWave1 {( "G1" 17 )} 
wvSetCursor -win $_nWave1 221871.225238 -snap {("G1" 8)}
wvSelectSignal -win $_nWave1 {( "G1" 7 )} 
wvSelectSignal -win $_nWave1 {( "G1" 8 )} 
wvSetCursor -win $_nWave1 309004.560820 -snap {("G1" 19)}
wvDisplayGridCount -win $_nWave1 -off
wvGetSignalClose -win $_nWave1
wvReloadFile -win $_nWave1
wvSelectSignal -win $_nWave1 {( "G1" 13 )} 
wvSetCursor -win $_nWave1 111205177.868694 -snap {("G1" 13)}
