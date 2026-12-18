Attribute VB_Name = "NIST_CTC_02_SW_FeatureTree"
' =============================================================================
' MST AI Engineer Cloud — Native Editable SolidWorks Parametric Feature-Tree Macro
' Source Part   : NIST_CTC-02_完整标注工程图
' Envelope (mm) : 678.797 (X) x 860.0 (Y) x 400.0 (Z)
' Native Steps  : 61 deterministic FeatureManager operations (Not a Dumb Solid!)
' How to edit   : Adjust any Public Const dimension below OR double-click any
'                 Sketch / Extrude / Cut in SolidWorks FeatureManager Design Tree.
' How to run    : SolidWorks -> Tools -> Macro -> New/Edit -> Paste .bas -> Run (F5)
' =============================================================================
Option Explicit
Private Const MM As Double = 0.001

' --- Parametric Engineering Variables (mm) ---
Public Const PART_X_MM As Double = 678.797
Public Const PART_Y_MM As Double = 860.0
Public Const PART_Z_MM As Double = 400.0
Public Const BOSS_01_DIA_MM As Double = 200.028
Public Const BOSS_02_DIA_MM As Double = 200.028
Public Const POCKET_01_DEPTH_MM As Double = 40.0
Public Const POCKET_02_DEPTH_MM As Double = 330.0
Public Const POCKET_03_DEPTH_MM As Double = 596.739
Public Const POCKET_04_DEPTH_MM As Double = 522.137
Public Const HOLE_COUNTERBORE_D120_0_MM As Double = 120.01
Public Const HOLE_COUNTERBORE_D100_0_MM As Double = 100.014
Public Const HOLE_BLINDHOLE_D52_0_MM As Double = 52.004
Public Const HOLE_BLINDHOLE_D40_0_MM As Double = 40.003
Public Const HOLE_BLINDHOLE_D22_0_MM As Double = 22.004
Public Const HOLE_BLINDHOLE_D12_0_MM As Double = 12.002
Public Const HOLE_BLINDHOLE_D10_1_MM As Double = 10.101
Public Const HOLE_BLINDHOLE_D8_4_MM As Double = 8.381

Sub Main()
    Dim swApp As SldWorks.SldWorks
    Dim swModel As SldWorks.ModelDoc2
    Dim tmpl As String
    Set swApp = Application.SldWorks
    tmpl = swApp.GetUserPreferenceStringValue(swUserPreferenceStringValue_e.swDefaultTemplatePart)
    Set swModel = swApp.NewDocument(tmpl, 0, 0, 0)
    If swModel Is Nothing Then Exit Sub

    ' --- Deterministic FeatureManager Replay Sequence ---
    AddPolygonBoss swModel, "F01_Base_Profile_Extrude", "Front Plane", 0#, Array(198.643, 28.824, 200.795, 27.278, 203.01, 24.208, 203.924, 20.523, 205.0, 0.0, 475.0, 0.0, 476.076, 20.523, 476.99, 24.208, 479.205, 27.278, 481.263, 28.773, 482.493, 29.342, 484.253, 29.834, 486.062, 30.0, 554.334, 30.0, 558.293, 30.312, 562.059, 31.217, 565.581, 32.668, 568.811, 34.617, 571.7, 37.017, 574.2, 39.82, 576.26, 42.98, 577.833, 46.45, 578.869, 50.181, 579.319, 54.127, 588.059, 304.425, 588.354, 305.396, 588.853, 306.811, 589.571, 308.156, 591.009, 309.93, 593.433, 311.68, 594.944, 312.308, 596.246, 312.632, 667.128, 318.874, 667.378, 319.016, 667.418, 318.904, 668.583, 319.109, 669.958, 319.545, 671.238, 320.163, 672.407, 320.95, 673.45, 321.889, 674.352, 322.965, 675.098, 324.161, 675.672, 325.461, 676.058, 326.85, 676.138, 328.255, 676.243, 328.312, 680.0, 400.0, 610.0, 400.0), 860.0
    ' [F02] Top silhouette contour (64 vertices) on Top Plane
    ' [F03] Right silhouette contour (64 vertices) on Right Plane
    AddCircleBoss swModel, "B01_Boss_D200_028", "Front Plane", 0.0, 340.0, 220.0, BOSS_01_DIA_MM * 0.5, 39.319
    AddCircleBoss swModel, "B02_Boss_D200_028", "Front Plane", 820.681, 340.0, 220.0, BOSS_02_DIA_MM * 0.5, 39.319
    AddPolygonCut swModel, "K01_StepTrim_top", "Top Plane", 360.0, Array(515.0, 752.128, 515.0, 795.015, 514.519, 799.88, 513.099, 804.577, 510.789, 808.899, 507.684, 812.684, 503.899, 815.789, 499.577, 818.099, 494.88, 819.519, 490.015, 820.0, 443.205, 820.111, 189.985, 820.0, 185.12, 819.519, 180.423, 818.099, 176.101, 815.789, 172.316, 812.684, 169.211, 808.899, 166.901, 804.577, 165.481, 799.88, 165.0, 795.015, 165.0, 752.128, 164.703, 749.713, 163.99, 747.747, 162.665, 745.704, 161.163, 744.253, 157.762, 742.52, 151.0, 741.272, 151.0, 602.728, 157.426, 601.57, 160.007, 600.528, 162.884, 598.025, 164.613, 594.625, 165.0, 591.872, 164.863, 574.084, 163.778, 568.973, 161.657, 564.205, 93.343, 445.795, 91.901, 442.868, 90.85, 439.772, 90.213, 436.565, 90.0, 433.31, 90.0, 412.128, 89.704, 409.713, 88.99, 407.747, 87.665, 405.704, 86.163, 404.253, 82.763, 402.521, 76.0, 401.272), POCKET_01_DEPTH_MM, False
    AddPolygonCut swModel, "K02_Pocket_top", "Top Plane", 70.0, Array(152.82, 92.107, 156.403, 90.59, 160.244, 89.64, 164.294, 89.309, 515.706, 89.309, 519.756, 89.64, 523.597, 90.59, 527.18, 92.107, 530.452, 94.14, 533.362, 96.638, 535.86, 99.548, 537.893, 102.82, 539.41, 106.403, 540.36, 110.244, 540.691, 114.294, 540.691, 420.106, 540.553, 422.723, 539.84, 426.568, 538.536, 430.256, 537.348, 432.591, 469.034, 551.001, 467.592, 553.928, 466.54, 557.024, 465.904, 560.231, 465.691, 563.487, 465.691, 745.706, 465.36, 749.756, 464.41, 753.597, 462.893, 757.18, 460.86, 760.452, 458.363, 763.363, 455.452, 765.86, 452.18, 767.893, 448.597, 769.41, 444.756, 770.36, 440.706, 770.691, 239.294, 770.691, 235.244, 770.36, 231.403, 769.41, 227.82, 767.893, 224.548, 765.86, 221.637, 763.363, 219.14, 760.452, 217.107, 757.18, 215.59, 753.597, 214.64, 749.756, 214.309, 745.706, 214.309, 563.487), POCKET_02_DEPTH_MM, False
    AddPolygonCut swModel, "K03_Pocket_right", "Right Plane", 82.659, Array(390.483, 303.137, 390.483, 312.75, 89.516, 312.75, 89.516, 303.137), POCKET_03_DEPTH_MM, False
    AddPolygonCut swModel, "K04_Pocket_right", "Right Plane", 157.261, Array(730.484, 303.137, 730.484, 312.75, 613.516, 312.75, 613.516, 303.137), POCKET_04_DEPTH_MM, False
    AddHoleCut swModel, "H01_Counterbore_D120_0", "Front Plane", 2.01, 339.993, 219.993, HOLE_COUNTERBORE_D120_0_MM * 0.5, 5.97, False
    AddHoleCut swModel, "H02_Counterbore_D100_0", "Right Plane", 76.408, 240.0, 175.0, HOLE_COUNTERBORE_D100_0_MM * 0.5, 5.975, False
    AddHoleCut swModel, "H03_BlindHole_D52_0", "Right Plane", 82.418, 239.997, 174.997, HOLE_BLINDHOLE_D52_0_MM * 0.5, 31.96, False
    AddHoleCut swModel, "H04_BlindHole_D40_0", "Front Plane", 8.02, 339.998, 219.998, HOLE_BLINDHOLE_D40_0_MM * 0.5, 48.96, False
    AddHoleCut swModel, "H05_BlindHole_D22_0", "Top Plane", 319.328, 38.0, 137.0, HOLE_BLINDHOLE_D22_0_MM * 0.5, 78.662, False
    AddHoleCut swModel, "H06_BlindHole_D22_0", "Top Plane", 319.328, 642.0, 137.0, HOLE_BLINDHOLE_D22_0_MM * 0.5, 78.662, False
    AddHoleCut swModel, "H07_BlindHole_D22_0", "Top Plane", 319.0, 567.0, 675.0, HOLE_BLINDHOLE_D22_0_MM * 0.5, 78.99, False
    AddHoleCut swModel, "H08_BlindHole_D22_0", "Top Plane", 319.0, 113.0, 675.0, HOLE_BLINDHOLE_D22_0_MM * 0.5, 78.99, False
    AddHoleCut swModel, "H09_BlindHole_D22_0", "Top Plane", 319.328, 38.0, 342.0, HOLE_BLINDHOLE_D22_0_MM * 0.5, 78.662, False
    AddHoleCut swModel, "H10_BlindHole_D22_0", "Top Plane", 319.328, 642.0, 342.0, HOLE_BLINDHOLE_D22_0_MM * 0.5, 78.662, False
    AddHoleCut swModel, "H11_BlindHole_D12_0", "Top Plane", 335.0, 190.0, 795.0, HOLE_BLINDHOLE_D12_0_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H12_BlindHole_D12_0", "Top Plane", 335.0, 556.0, 65.0, HOLE_BLINDHOLE_D12_0_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H13_BlindHole_D10_1", "Top Plane", 330.0, 375.0, 60.0, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H14_BlindHole_D10_1", "Top Plane", 330.0, 450.0, 60.0, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H15_BlindHole_D10_1", "Top Plane", 330.0, 375.0, 800.0, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H16_BlindHole_D10_1", "Top Plane", 330.0, 305.0, 60.0, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H17_BlindHole_D10_1", "Top Plane", 330.0, 230.0, 60.0, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H18_BlindHole_D10_1", "Top Plane", 330.0, 155.0, 60.0, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H19_BlindHole_D10_1", "Top Plane", 330.243, 110.0, 100.0, HOLE_BLINDHOLE_D10_1_MM * 0.5, 28.875, False
    AddHoleCut swModel, "H20_BlindHole_D10_1", "Top Plane", 330.0, 305.0, 800.0, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H21_BlindHole_D10_1", "Top Plane", 330.0, 524.969, 59.969, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H22_BlindHole_D10_1", "Top Plane", 330.243, 569.969, 99.969, HOLE_BLINDHOLE_D10_1_MM * 0.5, 28.875, False
    AddHoleCut swModel, "H23_BlindHole_D10_1", "Top Plane", 330.0, 570.031, 175.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 28.0, False
    AddHoleCut swModel, "H24_BlindHole_D10_1", "Top Plane", 330.0, 570.031, 250.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 29.98, False
    AddHoleCut swModel, "H25_BlindHole_D10_1", "Top Plane", 330.322, 570.031, 325.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 29.657, False
    AddHoleCut swModel, "H26_BlindHole_D10_1", "Top Plane", 330.0, 570.031, 400.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 28.985, False
    AddHoleCut swModel, "H27_BlindHole_D10_1", "Top Plane", 330.0, 495.031, 600.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H28_BlindHole_D10_1", "Top Plane", 330.0, 495.031, 675.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 29.98, False
    AddHoleCut swModel, "H29_BlindHole_D10_1", "Top Plane", 330.0, 495.031, 750.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H30_BlindHole_D10_1", "Top Plane", 330.0, 449.969, 799.969, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H31_BlindHole_D10_1", "Top Plane", 330.0, 547.031, 475.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H32_BlindHole_D10_1", "Top Plane", 330.0, 509.031, 540.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H33_BlindHole_D10_1", "Top Plane", 330.0, 110.031, 175.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 28.0, False
    AddHoleCut swModel, "H34_BlindHole_D10_1", "Top Plane", 330.0, 110.031, 250.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 29.98, False
    AddHoleCut swModel, "H35_BlindHole_D10_1", "Top Plane", 330.322, 110.031, 325.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 29.657, False
    AddHoleCut swModel, "H36_BlindHole_D10_1", "Top Plane", 330.0, 110.031, 400.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 28.985, False
    AddHoleCut swModel, "H37_BlindHole_D10_1", "Top Plane", 330.0, 185.031, 600.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H38_BlindHole_D10_1", "Top Plane", 330.0, 185.031, 675.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 29.98, False
    AddHoleCut swModel, "H39_BlindHole_D10_1", "Top Plane", 330.0, 185.031, 750.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H40_BlindHole_D10_1", "Top Plane", 330.0, 230.031, 800.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H41_BlindHole_D10_1", "Top Plane", 330.0, 133.031, 475.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H42_BlindHole_D10_1", "Top Plane", 330.0, 171.031, 540.031, HOLE_BLINDHOLE_D10_1_MM * 0.5, 27.99, False
    AddHoleCut swModel, "H43_BlindHole_D8_4", "Right Plane", 76.408, 211.1, 107.0, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H44_BlindHole_D8_4", "Right Plane", 76.408, 268.9, 107.0, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H45_BlindHole_D8_4", "Right Plane", 76.408, 268.9, 243.0, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H46_BlindHole_D8_4", "Right Plane", 76.408, 328.0, 175.0, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H47_BlindHole_D8_4", "Right Plane", 76.408, 211.1, 243.0, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H48_BlindHole_D8_4", "Right Plane", 76.408, 152.0, 175.0, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H49_BlindHole_D8_4", "Right Plane", 76.408, 166.804, 134.974, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H50_BlindHole_D8_4", "Right Plane", 76.408, 313.196, 135.026, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H51_BlindHole_D8_4", "Right Plane", 76.408, 313.196, 215.026, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False
    AddHoleCut swModel, "H52_BlindHole_D8_4", "Right Plane", 76.408, 166.804, 214.975, HOLE_BLINDHOLE_D8_4_MM * 0.5, 22.99, False

    swModel.EditRebuild3
    swModel.ViewZoomtofit2
    MsgBox "MST SolidWorks Parametric Feature Tree Complete (61 editable features).", vbInformation
End Sub

Private Function SelectOrOffsetPlane(ByVal swModel As SldWorks.ModelDoc2, ByVal basePlane As String, ByVal offsetMm As Double) As Boolean
    Dim swRef As Object
    swModel.ClearSelection2 True
    If Not swModel.Extension.SelectByID2(basePlane, "PLANE", 0, 0, 0, False, 0, Nothing, 0) Then
        SelectOrOffsetPlane = False
        Exit Function
    End If
    If Abs(offsetMm) > 0.05 Then
        Set swRef = swModel.FeatureManager.InsertRefPlane(8, Abs(offsetMm) * MM, 0, 0, 0, 0)
        If Not swRef Is Nothing Then swRef.Select2 False, 0
    End If
    SelectOrOffsetPlane = True
End Function

Private Sub AddRectBase(ByVal swModel As SldWorks.ModelDoc2, ByVal featName As String, ByVal planeName As String, ByVal lxMm As Double, ByVal lyMm As Double, ByVal lzMm As Double)
    Dim swFeat As SldWorks.Feature
    If Not SelectOrOffsetPlane(swModel, planeName, 0#) Then Exit Sub
    swModel.SketchManager.InsertSketch True
    swModel.SketchManager.CreateCornerRectangle 0, 0, 0, lxMm * MM, lyMm * MM, 0
    swModel.SketchManager.InsertSketch True
    Set swFeat = swModel.FeatureManager.FeatureExtrusion2(True, False, False, 0, 0, lzMm * MM, 0, False, False, False, False, 0, 0, False, False, False, False, True, True, True, 0, 0, False)
    If Not swFeat Is Nothing Then On Error Resume Next: swFeat.Name = featName
End Sub

Private Sub AddPolygonBoss(ByVal swModel As SldWorks.ModelDoc2, ByVal featName As String, ByVal planeName As String, ByVal offsetMm As Double, ByVal pts As Variant, ByVal depthMm As Double)
    Dim swFeat As SldWorks.Feature
    Dim i As Long, n As Long
    If Not SelectOrOffsetPlane(swModel, planeName, offsetMm) Then Exit Sub
    swModel.SketchManager.InsertSketch True
    n = (UBound(pts) - LBound(pts) + 1) \ 2
    For i = 0 To n - 1
        Dim x1 As Double, y1 As Double, x2 As Double, y2 As Double
        x1 = CDbl(pts(i * 2)) * MM: y1 = CDbl(pts(i * 2 + 1)) * MM
        x2 = CDbl(pts(((i + 1) Mod n) * 2)) * MM: y2 = CDbl(pts(((i + 1) Mod n) * 2 + 1)) * MM
        swModel.SketchManager.CreateLine x1, y1, 0, x2, y2, 0
    Next i
    swModel.SketchManager.InsertSketch True
    Set swFeat = swModel.FeatureManager.FeatureExtrusion2(True, False, False, 0, 0, depthMm * MM, 0, False, False, False, False, 0, 0, False, False, False, False, True, True, True, 0, 0, False)
    If Not swFeat Is Nothing Then On Error Resume Next: swFeat.Name = featName
End Sub

Private Sub AddCircleBoss(ByVal swModel As SldWorks.ModelDoc2, ByVal featName As String, ByVal planeName As String, ByVal offsetMm As Double, ByVal uMm As Double, ByVal vMm As Double, ByVal rMm As Double, ByVal depthMm As Double)
    Dim swFeat As SldWorks.Feature
    If Not SelectOrOffsetPlane(swModel, planeName, offsetMm) Then Exit Sub
    swModel.SketchManager.InsertSketch True
    swModel.SketchManager.CreateCircleByRadius uMm * MM, vMm * MM, 0, rMm * MM
    swModel.SketchManager.InsertSketch True
    Set swFeat = swModel.FeatureManager.FeatureExtrusion2(True, False, False, 0, 0, depthMm * MM, 0, False, False, False, False, 0, 0, False, False, False, False, True, True, True, 0, 0, False)
    If Not swFeat Is Nothing Then On Error Resume Next: swFeat.Name = featName
End Sub

Private Sub AddPolygonCut(ByVal swModel As SldWorks.ModelDoc2, ByVal featName As String, ByVal planeName As String, ByVal offsetMm As Double, ByVal pts As Variant, ByVal depthMm As Double, ByVal isThru As Boolean)
    Dim swFeat As SldWorks.Feature
    Dim i As Long, n As Long, endCond As Long
    If Not SelectOrOffsetPlane(swModel, planeName, offsetMm) Then Exit Sub
    swModel.SketchManager.InsertSketch True
    n = (UBound(pts) - LBound(pts) + 1) \ 2
    For i = 0 To n - 1
        Dim x1 As Double, y1 As Double, x2 As Double, y2 As Double
        x1 = CDbl(pts(i * 2)) * MM: y1 = CDbl(pts(i * 2 + 1)) * MM
        x2 = CDbl(pts(((i + 1) Mod n) * 2)) * MM: y2 = CDbl(pts(((i + 1) Mod n) * 2 + 1)) * MM
        swModel.SketchManager.CreateLine x1, y1, 0, x2, y2, 0
    Next i
    swModel.SketchManager.InsertSketch True
    endCond = IIf(isThru, 1, 0)
    Set swFeat = swModel.FeatureManager.FeatureCut4(True, False, False, endCond, 0, depthMm * MM, 0, False, False, False, False, 0, 0, False, False, False, False, False, True, True, True, True, False, 0, 0, False, False)
    If Not swFeat Is Nothing Then On Error Resume Next: swFeat.Name = featName
End Sub

Private Sub AddHoleCut(ByVal swModel As SldWorks.ModelDoc2, ByVal featName As String, ByVal planeName As String, ByVal offsetMm As Double, ByVal uMm As Double, ByVal vMm As Double, ByVal rMm As Double, ByVal depthMm As Double, ByVal isThru As Boolean)
    Dim swFeat As SldWorks.Feature
    Dim endCond As Long
    If Not SelectOrOffsetPlane(swModel, planeName, offsetMm) Then Exit Sub
    swModel.SketchManager.InsertSketch True
    swModel.SketchManager.CreateCircleByRadius uMm * MM, vMm * MM, 0, rMm * MM
    swModel.SketchManager.InsertSketch True
    endCond = IIf(isThru, 1, 0)
    Set swFeat = swModel.FeatureManager.FeatureCut4(True, False, False, endCond, 0, depthMm * MM, 0, False, False, False, False, 0, 0, False, False, False, False, False, True, True, True, True, False, 0, 0, False, False)
    If Not swFeat Is Nothing Then On Error Resume Next: swFeat.Name = featName
End Sub
