debImport "-sv"
wvCreateWindow
wvOpenFile -win $_nWave2 {/ve/ws_home/ws_bhavya_1/ahb_wave.fsdb}
verdiWindowResize -win $_Verdi_1 "0" "27" "879" "706"
verdiWindowResize -win $_Verdi_1 "0" "27" "879" "706"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
simSetSimulator "-vcssv" -exec "/ve/ws_home/ws_bhavya_1/bhavya/simv" -args
nsMsgSwitchTab -tab general
debImport "-dbdir" "/ve/ws_home/ws_bhavya_1/bhavya/simv.daidir"
debLoadSimResult /ve/ws_home/ws_bhavya_1/bhavya/ahb_wave.fsdb
wvCreateWindow
verdiSetActWin -win $_nWave3
wvAddAllSignals -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
verdiDockWidgetMaximize -dock windowDock_nWave_3
wvSetCursor -win $_nWave3 64880.211203 -snap {("G1" 15)}
srcActiveTrace "tb_AHB_top.uut.HCLK" -TraceByDConWave -TraceTime 60000 \
           -TraceValue 0 -win $_nTrace1
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomIn -win $_nWave3
wvZoomIn -win $_nWave3
wvScrollDown -win $_nWave3 0
wvScrollDown -win $_nWave3 0
wvZoomIn -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvZoomOut -win $_nWave3
wvScrollDown -win $_nWave3 0
wvScrollDown -win $_nWave3 0
wvScrollDown -win $_nWave3 0
wvSetCursor -win $_nWave3 35202.020202 -snap {("G1" 11)}
wvSetCursor -win $_nWave3 59788.797062 -snap {("G1" 4)}
wvSetCursor -win $_nWave3 65174.471993 -snap {("G1" 8)}
wvSetCursor -win $_nWave3 65174.471993 -snap {("G1" 8)}
wvSetCursor -win $_nWave3 71496.786042 -snap {("G1" 9)}
debExit
