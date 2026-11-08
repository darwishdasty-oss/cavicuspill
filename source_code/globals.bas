Attribute VB_Name = "globals"
Type statesType
 inFlow As Boolean
 SpillwayData As Boolean
 reservoir As Boolean
 Outflow As Boolean
 SpillWayProperties As Boolean
 ProfileData As Boolean
 CrossSections As Boolean
 SpillwayProfile As Boolean
 SurfaceProfile As Boolean
 CavitationNo As Boolean
 CavitationDamage As Boolean
 AirEntrainment As Boolean
 openFile As Boolean
End Type
'######################################################
Type GridItem
  col1 As Double
  col2 As Double
End Type
Type GridData
   gridArray() As GridItem
End Type
'######################################################
Type ReservoiPopertiesType
e As Double
v As Double
n1 As Long
n2 As Long
gridInput As GridData
gridOutput As GridData
End Type
'######################################################
Type L_Q_G
    l As Double
    QG As GridData
End Type
Type SpillwayData
    L_min As Double
    L_max As Double
    b As Double
    c As Double
    deltaT As Double
    gridOutput() As L_Q_G
End Type
Type InFlowData
    n As Long
    gridInput As GridData
End Type
Type OutFlowdata
    l As Double
    JX  As GridData
    MO  As GridData
End Type
'######################################################
Global OutFlowDatas As OutFlowdata
Global InFlowDataS As InFlowData
Global ReservoiPopertiesDatas As ReservoiPopertiesType
Global SpillWayDatas As SpillwayData
Global appState As statesType
Global CrossSections As Integer
'######################################################

Public Sub uncheckedCrossSections()
CavicuspillFrm.Rectangular(11).Checked = False
CavicuspillFrm.Trapezoidal(12).Checked = False
CavicuspillFrm.Circular(13).Checked = False
CavicuspillFrm.EggShap(14).Checked = False
CavicuspillFrm.ModifiedHorseShoe(16).Checked = False
CavicuspillFrm.HorseShoeSubMenu(17).Checked = False
CavicuspillFrm.RectangularCorner(18).Checked = False
CavicuspillFrm.Tringular(20).Checked = False
CavicuspillFrm.TrangularCorner(22).Checked = False

End Sub
Public Sub uncheckedAllMenus()
Call uncheckedCrossSections
CavicuspillFrm.InFlowData(7).Checked = False
CavicuspillFrm.SpillwayData(8).Checked = False
CavicuspillFrm.ReservoirProperties(41).Checked = False
CavicuspillFrm.Outflow(9).Checked = False
CavicuspillFrm.SpillWayProperties(39).Checked = False
CavicuspillFrm.ProfileData(40).Checked = False
CavicuspillFrm.SpillwayProfile(24).Checked = False
CavicuspillFrm.SurfaceProfile(25).Checked = False
CavicuspillFrm.CavitationNo(26).Checked = False
CavicuspillFrm.CavitationDamage(27).Checked = False
CavicuspillFrm.AirEntrainment(28).Checked = False
CavicuspillFrm.ShowSpillwayProfile(30).Checked = False
CavicuspillFrm.ShowSurfaceProfile(31).Checked = False
CavicuspillFrm.ShowCavitationNo(32).Checked = False
CavicuspillFrm.ShowCavitationDamage(33).Checked = False
CavicuspillFrm.ShowAirEntrainment(34).Checked = False

End Sub
Public Sub plotAnArray(ByRef ChartPoints() As Double, ByRef MSChart1 As MSChart, CurSeries As Integer)
MousePointer = 11
CurSeries = 1
MSChart1.ColumnCount = CurSeries * 2

With MSChart1

    
    .ColumnLabelCount = CurSeries * 2
    
    'If the current series has more plot points that the previous
    'one, we need to change .RowCount accordingly:
    If UBound(ChartPoints, 1) > OldRowCount& Then
        .RowCount = UBound(ChartPoints, 1)
    End If
    'Both of the next 2 lines seem to do the same thing:
'    .Plot.SeriesCollection(CurSeries * 2 - 1).SeriesMarker.Show = ShowMarker
 '   .Plot.SeriesCollection.Item(CurSeries * 2 - 1).SeriesMarker.Show = ShowMarker

    'Create the plot points for this series from the ChartPoints array:
    For lRow = 1 To UBound(ChartPoints, 1)
         .DataGrid.SetData lRow, CurSeries * 2 - 1, ChartPoints(lRow, 1), False
         .DataGrid.SetData lRow, CurSeries * 2, ChartPoints(lRow, 2), False
    Next
    'Remove null points from *this* series, if it has *fewer*
    'points than the prior ones.  If you don't remove null points,
    'then the graph will add 0,0 points, erroneously.  See MS
    'Knowledge Base article Q177685 for more info:
    For lRow2 = lRow To OldRowCount&
        .DataGrid.SetData lRow2, CurSeries * 2 - 1, 0, True
        .DataGrid.SetData lRow2, CurSeries * 2, 0, True
    Next
    
    'Remove null points from *prior* series, if this series
    'has *more* points  than the prior ones:
    If CurSeries > 1 Then
        For lRow = OldRowCount& + 1 To .RowCount
            For lRow2 = 1 To CurSeries - 1
                .DataGrid.SetData lRow, lRow2 * 2 - 1, 0, True
                .DataGrid.SetData lRow, lRow2 * 2, 0, True
            Next
        Next
    End If
    
    'Store the current RowCount
    OldRowCount& = .RowCount
    
    .Column = CurSeries * 2 - 1
    .ColumnLabel = "Series " & Str(CurSeries)

    .Refresh
End With

SubExit:
MousePointer = 0

End Sub


