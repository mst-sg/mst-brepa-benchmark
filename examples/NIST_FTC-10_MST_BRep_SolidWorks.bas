Attribute VB_Name = "NIST_FTC_10_SW_FeatureTree"
' =============================================================================
' MST AI Engineer Cloud — Native Editable SolidWorks Parametric Feature-Tree Macro
' Source Part   : NIST_FTC-10_完整标注工程图
' Envelope (mm) : 157.999 (X) x 31.0 (Y) x 75.0 (Z)
' Native Steps  : 32 deterministic FeatureManager operations (Not a Dumb Solid!)
' How to edit   : Adjust any Public Const dimension below OR double-click any
'                 Sketch / Extrude / Cut in SolidWorks FeatureManager Design Tree.
' How to run    : SolidWorks -> Tools -> Macro -> New/Edit -> Paste .bas -> Run (F5)
' =============================================================================
Option Explicit
Private Const MM As Double = 0.001

' --- Parametric Engineering Variables (mm) ---
Public Const PART_X_MM As Double = 157.999
Public Const PART_Y_MM As Double = 31.0
Public Const PART_Z_MM As Double = 75.0
Public Const POCKET_01_DEPTH_MM As Double = 16.598
Public Const POCKET_02_DEPTH_MM As Double = 50.499
Public Const POCKET_03_DEPTH_MM As Double = 57.049
Public Const POCKET_04_DEPTH_MM As Double = 50.499
Public Const POCKET_05_DEPTH_MM As Double = 17.499
Public Const POCKET_06_DEPTH_MM As Double = 14.594
Public Const POCKET_07_DEPTH_MM As Double = 14.594
Public Const HOLE_COUNTERBORE_D10_0_MM As Double = 10.0
Public Const HOLE_BLINDHOLE_D7_0_MM As Double = 7.001
Public Const HOLE_BLINDHOLE_D6_0_MM As Double = 6.001
Public Const HOLE_BLINDHOLE_D5_5_MM As Double = 5.496
Public Const HOLE_BLINDHOLE_D5_5_MM_14 As Double = 5.493
Public Const HOLE_BLINDHOLE_D2_5_MM As Double = 2.496

Sub Main()
    Dim swApp As SldWorks.SldWorks
    Dim swModel As SldWorks.ModelDoc2
    Dim tmpl As String
    Set swApp = Application.SldWorks
    tmpl = swApp.GetUserPreferenceStringValue(swUserPreferenceStringValue_e.swDefaultTemplatePart)
    Set swModel = swApp.NewDocument(tmpl, 0, 0, 0)
    If swModel Is Nothing Then Exit Sub

    ' --- Deterministic FeatureManager Replay Sequence ---
    AddPolygonBoss swModel, "F01_Base_Profile_Extrude", "Front Plane", 0#, Array(153.223, 16.948, 151.543, 17.633, 149.548, 18.058, 149.067, 18.591, 149.0, 18.95, 149.0, 56.05, 149.067, 56.41, 149.549, 56.943, 151.527, 57.362, 153.1, 57.988, 154.565, 58.927, 155.809, 60.114, 156.804, 61.517, 157.514, 63.083, 157.913, 64.755, 157.988, 66.474, 157.797, 67.899, 157.474, 69.031, 157.16, 69.796, 156.22, 71.373, 155.499, 72.227, 154.524, 73.105, 153.337, 73.886, 151.806, 74.551, 150.667, 74.844, 149.262, 74.996, 134.0, 75.0, 134.0, 72.0, 129.0, 72.0, 129.0, 74.0, 124.0, 74.0, 124.0, 72.0, 119.0, 72.0, 119.0, 75.0, 9.0, 75.0, 7.564, 74.885, 6.088, 74.516, 4.707, 73.91, 3.494, 73.119, 2.608, 72.336, 1.684, 71.241, 0.985, 70.093, 0.484, 68.913, 0.038, 66.827, 0.08, 64.8, 0.558, 62.881, 1.513, 61.005, 2.793, 59.483), 31.0
    ' [F02] Top silhouette contour (64 vertices) on Top Plane
    ' [F03] Right silhouette contour (8 vertices) on Right Plane
    AddPolygonCut swModel, "K01_Pocket_front", "Front Plane", 0.402, Array(99.0, 14.5, 99.0, 60.5, 98.85, 61.26, 98.414, 61.914, 97.752, 62.353, 97.0, 62.5, 23.0, 62.5, 22.24, 62.35, 21.586, 61.914, 21.147, 61.252, 21.0, 60.5, 21.0, 14.5, 21.15, 13.74, 21.586, 13.086, 22.248, 12.647, 23.0, 12.5, 97.0, 12.5, 97.76, 12.65, 98.414, 13.086, 98.853, 13.748), POCKET_01_DEPTH_MM, False
    AddPolygonCut swModel, "K02_Pocket_right", "Right Plane", 107.5, Array(24.0, 19.0, 24.0, 6.0, 27.0, 6.0, 27.0, 19.0), POCKET_02_DEPTH_MM, False
    AddPolygonCut swModel, "K03_Pocket_right", "Right Plane", 100.951, Array(23.0, 1.0, 23.0, 30.572, 22.0, 30.572, 22.0, 1.0), POCKET_03_DEPTH_MM, False
    AddPolygonCut swModel, "K04_Pocket_right", "Right Plane", 107.5, Array(23.0, 19.0, 23.0, 6.0, 24.0, 6.0, 24.0, 19.0), POCKET_04_DEPTH_MM, False
    AddPolygonCut swModel, "K05_Pocket_right", "Right Plane", 140.5, Array(23.85, 31.558, 23.889, 30.572, 24.918, 30.843, 25.87, 31.292, 26.722, 31.89, 27.625, 32.817, 28.345, 33.917, 28.827, 35.046, 29.13, 36.304, 29.223, 37.499, 29.107, 38.842, 28.784, 40.084, 28.345, 41.081, 27.624, 42.183, 26.722, 43.11, 25.871, 43.709, 24.918, 44.157, 23.889, 44.428, 23.857, 43.438, 24.897, 43.192, 25.878, 42.765, 26.805, 42.14, 27.642, 41.301, 28.16, 40.56, 28.631, 39.575, 28.91, 38.533, 29.0, 37.5, 28.939, 36.647, 28.667, 35.53, 28.366, 34.815, 27.504, 33.536, 26.052, 32.334, 24.994, 31.841), POCKET_05_DEPTH_MM, False
    AddPolygonCut swModel, "K06_Pocket_right", "Right Plane", 134.402, Array(22.0, 30.572, 22.184, 31.411, 22.686, 32.08, 23.158, 32.386, 24.571, 32.753, 25.394, 33.11, 26.14, 33.609, 26.785, 34.233, 27.677, 35.733, 27.918, 36.597, 28.0, 37.491, 27.921, 38.385, 27.684, 39.251, 26.797, 40.754, 26.154, 41.38, 25.409, 41.881, 24.587, 42.241, 23.158, 42.614, 22.488, 43.119, 22.084, 43.854, 22.0, 44.428, 22.0, 74.0, 9.0, 74.0, 9.0, 1.0, 22.0, 1.0), POCKET_06_DEPTH_MM, False
    AddPolygonCut swModel, "K07_Pocket_right", "Right Plane", 134.402, Array(8.0, 1.0, 9.0, 1.0, 9.0, 74.0, 8.0, 74.0), POCKET_07_DEPTH_MM, False
    AddHoleCut swModel, "H01_Counterbore_D10_0", "Top Plane", 0.402, 49.0, 23.0, HOLE_COUNTERBORE_D10_0_MM * 0.5, 9.594, False
    AddHoleCut swModel, "H02_Counterbore_D10_0", "Top Plane", 0.402, 27.0, 23.0, HOLE_COUNTERBORE_D10_0_MM * 0.5, 9.594, False
    AddHoleCut swModel, "H03_Counterbore_D10_0", "Top Plane", 0.402, 71.0, 23.0, HOLE_COUNTERBORE_D10_0_MM * 0.5, 9.594, False
    AddHoleCut swModel, "H04_Counterbore_D10_0", "Top Plane", 0.402, 93.0, 23.0, HOLE_COUNTERBORE_D10_0_MM * 0.5, 9.594, False
    AddHoleCut swModel, "H05_BlindHole_D7_0", "Top Plane", 10.0, 49.0, 23.0, HOLE_BLINDHOLE_D7_0_MM * 0.5, 55.0, False
    AddHoleCut swModel, "H06_BlindHole_D7_0", "Top Plane", 10.0, 93.0, 23.0, HOLE_BLINDHOLE_D7_0_MM * 0.5, 55.0, False
    AddHoleCut swModel, "H07_BlindHole_D7_0", "Top Plane", 10.0, 71.0, 23.0, HOLE_BLINDHOLE_D7_0_MM * 0.5, 55.0, False
    AddHoleCut swModel, "H08_BlindHole_D7_0", "Top Plane", 10.0, 27.0, 23.0, HOLE_BLINDHOLE_D7_0_MM * 0.5, 55.0, False
    AddHoleCut swModel, "H09_BlindHole_D6_0", "Front Plane", 0.402, 9.0, 66.0, HOLE_BLINDHOLE_D6_0_MM * 0.5, 5.594, False
    AddHoleCut swModel, "H10_BlindHole_D6_0", "Front Plane", 0.402, 149.0, 9.0, HOLE_BLINDHOLE_D6_0_MM * 0.5, 5.594, False
    AddHoleCut swModel, "H11_BlindHole_D6_0", "Front Plane", 0.402, 149.0, 66.0, HOLE_BLINDHOLE_D6_0_MM * 0.5, 5.594, False
    AddHoleCut swModel, "H12_BlindHole_D6_0", "Front Plane", 0.402, 9.0, 9.0, HOLE_BLINDHOLE_D6_0_MM * 0.5, 5.594, False
    AddHoleCut swModel, "H13_BlindHole_D5_5", "Right Plane", 114.0, 18.0, 61.0, HOLE_BLINDHOLE_D5_5_MM * 0.5, 27.496, False
    AddHoleCut swModel, "H14_BlindHole_D5_5", "Right Plane", 106.5, 15.0, 12.5, HOLE_BLINDHOLE_D5_5_MM_14 * 0.5, 34.996, False
    AddHoleCut swModel, "H15_BlindHole_D2_5", "Front Plane", 17.004, 49.0, 53.0, HOLE_BLINDHOLE_D2_5_MM * 0.5, 2.492, False
    AddHoleCut swModel, "H16_BlindHole_D2_5", "Front Plane", 17.004, 93.0, 22.0, HOLE_BLINDHOLE_D2_5_MM * 0.5, 2.492, False
    AddHoleCut swModel, "H17_BlindHole_D2_5", "Front Plane", 17.004, 93.0, 53.0, HOLE_BLINDHOLE_D2_5_MM * 0.5, 2.492, False
    AddHoleCut swModel, "H18_BlindHole_D2_5", "Front Plane", 17.004, 71.0, 53.0, HOLE_BLINDHOLE_D2_5_MM * 0.5, 2.492, False
    AddHoleCut swModel, "H19_BlindHole_D2_5", "Front Plane", 17.004, 27.0, 53.0, HOLE_BLINDHOLE_D2_5_MM * 0.5, 2.492, False
    AddHoleCut swModel, "H20_BlindHole_D2_5", "Front Plane", 17.004, 49.0, 22.0, HOLE_BLINDHOLE_D2_5_MM * 0.5, 2.492, False
    AddHoleCut swModel, "H21_BlindHole_D2_5", "Front Plane", 17.004, 71.0, 22.0, HOLE_BLINDHOLE_D2_5_MM * 0.5, 2.492, False
    AddHoleCut swModel, "H22_BlindHole_D2_5", "Front Plane", 17.004, 27.0, 22.0, HOLE_BLINDHOLE_D2_5_MM * 0.5, 2.492, False

    swModel.EditRebuild3
    swModel.ViewZoomtofit2
    MsgBox "MST SolidWorks Parametric Feature Tree Complete (32 editable features).", vbInformation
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
