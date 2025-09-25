wvResizeWindow -win $_nWave1 0 23 1920 1017
wvSetPosition -win $_nWave1 {("G1" 0)}
wvOpenFile -win $_nWave1 \
           {/RAID2/COURSE/iclab/iclab081/Lab02/Exercise/01_RTL/QUEEN.fsdb}
wvRestoreSignal -win $_nWave1 \
           "/RAID2/COURSE/iclab/iclab081/Lab02/Exercise/01_RTL/signal.rc" \
           -overWriteAutoAlias on -appendSignals on
wvResizeWindow -win $_nWave1 0 23 1920 1017
wvUnknownSaveResult -win $_nWave1 -clear
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvZoomOut -win $_nWave1
wvSetCursor -win $_nWave1 186853825.026139 -snap {("G1" 9)}
wvExit
