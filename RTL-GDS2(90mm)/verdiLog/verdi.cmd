simSetSimulator "-vcssv" -exec "./simv" -args " " -uvmDebug on
debImport "-i" "-simflow" "-dbdir" "./simv.daidir"
verdiSetActWin -win $_InteractiveConsole_2
verdiWindowResize -win $_Verdi_1 "190" "38" "900" "700"
srcTBInvokeSim
verdiSetActWin -dock widgetDock_<Member>
verdiWindowResize -win $_Verdi_1 "190" "38" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcTBRunSim
verdiSetActWin -win $_InteractiveConsole_2
wvCreateWindow
verdiSetActWin -win $_nWave3
wvSelectGroup -win $_nWave3 {G1}
wvAddAllSignals -win $_nWave3
wvSetCursor -win $_nWave3 3532.378626
wvGetSignalOpen -win $_nWave3
wvSelectGroup -win $_nWave3 {G1}
wvSelectGroup -win $_nWave3 {G1}
verdiDockWidgetSetCurTab -dock widgetDock_<Message>
verdiSetActWin -dock widgetDock_<Message>
verdiDockWidgetSetCurTab -dock windowDock_InteractiveConsole_2
verdiSetActWin -win $_InteractiveConsole_2
wvCreateWindow
verdiSetActWin -win $_nWave4
wvCloseWindow -win $_nWave4
wvGetSignalClose -win $_nWave3
wvCloseWindow -win $_nWave3
verdiSetActWin -win $_InteractiveConsole_2
wvCreateWindow
verdiSetActWin -win $_nWave5
srcHBSelect "tb_AHB_top.uut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
verdiSetActWin -win $_nWave5
wvAddAllSignals -win $_nWave5
srcHBSelect "tb_AHB_top.uut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBDrag -win $_nTrace1
wvDumpScope "tb_AHB_top.uut"
wvSetPosition -win $_nWave5 {("uut" 0)}
wvRenameGroup -win $_nWave5 {G1} {uut}
wvAddSignal -win $_nWave5 "/tb_AHB_top/uut/HCLK" "/tb_AHB_top/uut/HRESET" \
           "/tb_AHB_top/uut/HSEL" "/tb_AHB_top/uut/HWRITE" \
           "/tb_AHB_top/uut/HWDATA\[31:0\]" "/tb_AHB_top/uut/HADDR\[31:0\]" \
           "/tb_AHB_top/uut/HSIZE\[1:0\]" "/tb_AHB_top/uut/HBURST\[2:0\]" \
           "/tb_AHB_top/uut/HTRANS\[1:0\]" "/tb_AHB_top/uut/HRDATA\[31:0\]" \
           "/tb_AHB_top/uut/HREADYOUT" "/tb_AHB_top/uut/HRESP"
wvSetPosition -win $_nWave5 {("uut" 0)}
wvSetPosition -win $_nWave5 {("uut" 12)}
wvSetPosition -win $_nWave5 {("uut" 12)}
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 1
verdiSetActWin -win $_nWave5
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 1
wvZoomAll -win $_nWave5
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvZoomOut -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
srcTBSimReset
wvSelectSignal -win $_nWave5 {( "uut" 8 )} 
wvSelectSignal -win $_nWave5 {( "uut" 9 )} 
wvSelectSignal -win $_nWave5 {( "uut" 8 )} 
wvSetCursor -win $_nWave5 210.577290 -snap {("uut" 12)}
wvZoomAll -win $_nWave5
srcTBRunSim
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
wvScrollDown -win $_nWave5 0
wvSetCursor -win $_nWave5 67297.709924 -snap {("uut" 9)}
wvSetCursor -win $_nWave5 57160.305344 -snap {("uut" 9)}
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvZoomOut -win $_nWave5
wvZoomOut -win $_nWave5
wvScrollDown -win $_nWave5 3
wvAddAllSignals -win $_nWave5
wvScrollDown -win $_nWave5 3
wvScrollUp -win $_nWave5 8
wvSetCursor -win $_nWave5 55206.106870 -snap {("uut" 1)}
wvZoomIn -win $_nWave5
wvZoomIn -win $_nWave5
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvSetCursor -win $_nWave5 65279.570017 -snap {("uut" 2)}
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 0
wvScrollDown -win $_nWave5 0
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvSelectSignal -win $_nWave5 {( "uut" 1 2 3 4 5 6 )} 
wvSelectSignal -win $_nWave5 {( "uut" 1 )} 
wvSetPosition -win $_nWave5 {("uut" 1)}
wvSetPosition -win $_nWave5 {("uut" 2)}
wvSetPosition -win $_nWave5 {("uut" 3)}
wvSetPosition -win $_nWave5 {("uut" 4)}
wvSetPosition -win $_nWave5 {("uut" 5)}
wvSetPosition -win $_nWave5 {("uut" 6)}
wvSetPosition -win $_nWave5 {("uut" 7)}
wvSetPosition -win $_nWave5 {("uut" 8)}
wvSetPosition -win $_nWave5 {("uut" 9)}
wvSetPosition -win $_nWave5 {("uut" 10)}
wvSetPosition -win $_nWave5 {("uut" 11)}
wvSetPosition -win $_nWave5 {("uut" 12)}
wvSetPosition -win $_nWave5 {("uut" 13)}
wvSetPosition -win $_nWave5 {("uut" 14)}
wvSetPosition -win $_nWave5 {("uut" 15)}
wvSetPosition -win $_nWave5 {("uut" 14)}
wvSetPosition -win $_nWave5 {("uut" 13)}
wvSetPosition -win $_nWave5 {("uut" 11)}
wvMoveSelected -win $_nWave5
wvSetPosition -win $_nWave5 {("uut" 11)}
wvSetCursor -win $_nWave5 55083.969466 -snap {("uut" 11)}
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 1
wvSetCursor -win $_nWave5 64732.824427 -snap {("uut" 11)}
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvScrollUp -win $_nWave5 1
wvScrollDown -win $_nWave5 1
wvScrollDown -win $_nWave5 1
wvSetPosition -win $_nWave5 {("uut" 10)}
wvSetPosition -win $_nWave5 {("uut" 9)}
wvSetPosition -win $_nWave5 {("uut" 8)}
wvSetPosition -win $_nWave5 {("uut" 7)}
wvSetPosition -win $_nWave5 {("uut" 6)}
wvSetPosition -win $_nWave5 {("uut" 5)}
wvSetPosition -win $_nWave5 {("uut" 6)}
wvMoveSelected -win $_nWave5
wvSetPosition -win $_nWave5 {("uut" 6)}
wvSetPosition -win $_nWave5 {("uut" 7)}
wvSetCursor -win $_nWave5 25038.167939 -snap {("uut" 6)}
wvSetCursor -win $_nWave5 25038.167939 -snap {("uut" 6)}
wvSetCursor -win $_nWave5 25038.167939 -snap {("uut" 7)}
wvSetCursor -win $_nWave5 34809.160305 -snap {("uut" 7)}
wvSetCursor -win $_nWave5 65642.275481 -snap {("uut" 9)}
wvSetCursor -win $_nWave5 64909.451054 -snap {("uut" 9)}
wvSetCursor -win $_nWave5 64909.451054 -snap {("uut" 9)}
wvSetCursor -win $_nWave5 64909.451054 -snap {("uut" 9)}
wvSetCursor -win $_nWave5 64787.313649 -snap {("uut" 7)}
wvSetCursor -win $_nWave5 74802.580825 -snap {("uut" 7)}
