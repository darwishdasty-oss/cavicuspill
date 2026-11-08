VERSION 5.00
Object = "{65E121D4-0C60-11D2-A9FC-0000F8754DA1}#2.0#0"; "MSCHRT20.OCX"
Begin VB.Form OutflowDiagramFrm 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00FFC0C0&
   Caption         =   "Outflow Diagram"
   ClientHeight    =   5130
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   6780
   LinkTopic       =   "SpillWayData"
   MDIChild        =   -1  'True
   ScaleHeight     =   342
   ScaleMode       =   0  'User
   ScaleWidth      =   6900
   Begin VB.Frame Frame1 
      Appearance      =   0  'Flat
      BackColor       =   &H00D6C4BE&
      ForeColor       =   &H80000008&
      Height          =   5055
      Left            =   120
      TabIndex        =   0
      Top             =   0
      Width           =   6615
      Begin MSChart20Lib.MSChart MSChart1 
         Height          =   3495
         Left            =   360
         OleObjectBlob   =   "OutflowDiagram.frx":0000
         TabIndex        =   4
         Top             =   240
         Width           =   5775
      End
      Begin VB.Frame Frame2 
         BackColor       =   &H00A68283&
         Height          =   975
         Left            =   360
         TabIndex        =   1
         Top             =   3840
         Width           =   5895
         Begin VB.CommandButton Command1 
            Caption         =   "&Cancel"
            Height          =   375
            Index           =   1
            Left            =   3480
            TabIndex        =   3
            Top             =   360
            Width           =   1455
         End
         Begin VB.CommandButton Command1 
            Caption         =   "&Ok"
            Height          =   375
            Index           =   0
            Left            =   840
            TabIndex        =   2
            Top             =   360
            Width           =   1455
         End
      End
   End
End
Attribute VB_Name = "OutflowDiagramFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Public Sub showDiagram(ByVal QG As Boolean, LIndex As Integer, QGNum As Integer)
Dim Q As Double
Dim G As Double
Dim II As Double
Dim T As Double
Dim O As Double
Dim GQ() As Double
Dim IT() As Double
Dim OT() As Double
If QG Then
  ReDim GQ(QGNum, 2)
  For i = 1 To QGNum
    Q = SpillWayDatas.gridOutput(LIndex).QG.gridArray(i).col1
    G = SpillWayDatas.gridOutput(LIndex).QG.gridArray(i).col2
    GQ(i, 1) = G
    GQ(i, 2) = Q
  Next i
  Call plotAnArray(GQ, Me.MSChart1, 1)
Else
  ReDim IT(InFlowDataS.n, 2)
  ReDim OT(InFlowDataS.n, 2)
  For i = 1 To InFlowDataS.n
    T = InFlowDataS.gridInput.gridArray(i).col1
    II = InFlowDataS.gridInput.gridArray(i).col2
    O = OutFlowDatas.MO.gridArray(i).col2
    IT(i, 1) = II
    IT(i, 2) = T
    OT(i, 1) = O
    OT(i, 2) = T
  Next i
  Call plotAnArray(IT, Me.MSChart1, 1)
  Call plotAnArray(OT, Me.MSChart1, 2)
End If
End Sub
Private Sub ff()
Dim theta_min As Single
Dim theta_max As Single
Dim dtheta As Single
Dim theta As Single
Dim r As Single
Dim values() As Single
Dim i As Integer
Dim num_theta As Integer

    theta_min = 0
    theta_max = 3.14159265
    num_theta = 100
    dtheta = theta_max / (num_theta - 1)
    ReDim values(1 To num_theta, 1 To 2)

    ' Compute the data values.
    theta = theta_min
    For i = 1 To num_theta
        r = Cos(3 * theta)
        values(i, 1) = r * Sin(theta) * 100
        values(i, 2) = r * Cos(theta) * 100
        theta = theta + dtheta
    Next i

    ' Send the data to the chart.
    MSChart1.chartType = VtChChartType2dXY
    MSChart1.RowCount = 2
    MSChart1.ColumnCount = num_theta
    MSChart1.ChartData = values

End Sub

Private Sub dd()
Dim a(1 To 10, 1 To 3) As Integer
For i = 1 To 10
  a(i, 1) = i * 10
  a(i, 2) = i * 20
  a(i, 3) = i * 40
Next i
Me.MSChart1.chartType = VtChChartType2dXY
Me.MSChart1.RowCount = 3
Me.MSChart1.ColumnCount = 10
Me.MSChart1.ChartData = a
End Sub
Private Sub drawDiagram()
Dim i As Integer
'Me.MSChart1.
Me.MSChart1.RowCount = 2
Me.MSChart1.ColumnCount = 8
Me.MSChart1.Row = 1
'Me.MSChart1.SeriesColumn.
For i = 1 To 8
Me.MSChart1.Column = i
Me.MSChart1.Data = i * 10
Next i
Me.MSChart1.Row = 2
For i = 1 To 8
Me.MSChart1.Column = i
Me.MSChart1.Data = i * 20
Next i
'Me.MSChart1.Row = 3
'For i = 1 To 8
'Me.MSChart1.Column = i
'Me.MSChart1.Data = i * 30
'Next i
End Sub
Private Sub Command1_Click(Index As Integer)
 Select Case Index
   Case 0
'     Call drawDiagram
     Call dd
     CavicuspillFrm.Outflow(9).Checked = True
     appState.Outflow = True
     CavicuspillFrm.SpillWayProperties(39).Enabled = True
     CavicuspillFrm.ProfileData(40).Enabled = True
   Case 1
 End Select
  Me.Hide
End Sub

Private Sub Form_Load()
Me.Width = 6900
Me.Height = 5535
Me.Move 0, 0

End Sub

