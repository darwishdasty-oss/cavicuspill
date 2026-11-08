VERSION 5.00
Begin VB.Form SpillWayDataFrm 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00FFC0C0&
   Caption         =   "SpillWay Data"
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
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   4
         Left            =   3120
         TabIndex        =   18
         Top             =   3000
         Width           =   975
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   3
         Left            =   3120
         TabIndex        =   16
         Text            =   "2.225"
         Top             =   2280
         Width           =   975
      End
      Begin VB.Frame Frame2 
         BackColor       =   &H00A68283&
         Height          =   975
         Left            =   360
         TabIndex        =   9
         Top             =   3720
         Width           =   5895
         Begin VB.CommandButton Command1 
            Caption         =   "&Cancel"
            Height          =   375
            Index           =   1
            Left            =   3480
            TabIndex        =   11
            Top             =   360
            Width           =   1455
         End
         Begin VB.CommandButton Command1 
            Caption         =   "&Ok"
            Height          =   375
            Index           =   0
            Left            =   840
            TabIndex        =   10
            Top             =   360
            Width           =   1455
         End
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   2
         Left            =   3120
         TabIndex        =   7
         Top             =   1560
         Width           =   975
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   1
         Left            =   3120
         TabIndex        =   5
         Top             =   840
         Width           =   975
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   0
         Left            =   3120
         TabIndex        =   2
         Top             =   240
         Width           =   975
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "hr"
         Height          =   195
         Index           =   3
         Left            =   4320
         TabIndex        =   19
         Top             =   3120
         Width           =   615
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "Incremental Time"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   6
         Left            =   360
         TabIndex        =   17
         Top             =   3000
         Width           =   2535
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "C  ( Spillway Coefficient)"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   5
         Left            =   360
         TabIndex        =   15
         Top             =   2400
         Width           =   1815
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m"
         Height          =   195
         Index           =   2
         Left            =   4320
         TabIndex        =   14
         Top             =   240
         Width           =   615
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "max"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   4
         Left            =   480
         TabIndex        =   13
         Top             =   1080
         Width           =   375
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "min"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   3
         Left            =   480
         TabIndex        =   12
         Top             =   360
         Width           =   375
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m"
         Height          =   195
         Index           =   1
         Left            =   4320
         TabIndex        =   8
         Top             =   1605
         Width           =   615
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "b  (Increment Length)"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   2
         Left            =   360
         TabIndex        =   6
         Top             =   1680
         Width           =   1815
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m"
         Height          =   195
         Index           =   0
         Left            =   4320
         TabIndex        =   4
         Top             =   915
         Width           =   615
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "L        (Max Spillway Length) "
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   1
         Left            =   360
         TabIndex        =   3
         Top             =   960
         Width           =   2415
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "L        (Min Spillway Length)"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   0
         Left            =   360
         TabIndex        =   1
         Top             =   240
         Width           =   2535
      End
   End
End
Attribute VB_Name = "SpillWayDataFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Private Sub calc()
num1 = ReservoiPopertiesDatas.n1
num2 = ReservoiPopertiesDatas.n2
Num = (num1 - 1) * (num2 - 1) + num1
lnum = (SpillWayDatas.L_max - SpillWayDatas.L_min) / SpillWayDatas.b + 1
If (SpillWayDatas.L_max - SpillWayDatas.L_min) Mod SpillWayDatas.b <> 0 Then
lnum = Int(lnum) + 1
End If
ReDim SpillWayDatas.gridOutput(lnum)
h0 = ReservoiPopertiesDatas.e
For i = 1 To lnum
  If (i - 1) * SpillWayDatas.b + SpillWayDatas.L_min > SpillWayDatas.L_max Then
    SpillWayDatas.gridOutput(i).l = SpillWayDatas.L_max
  Else
    SpillWayDatas.gridOutput(i).l = (i - 1) * SpillWayDatas.b + SpillWayDatas.L_min
  End If
  ReDim SpillWayDatas.gridOutput(i).QG.gridArray(Num)
  For j = 1 To Num
    hn = ReservoiPopertiesDatas.gridOutput.gridArray(j).col1
    Vn = ReservoiPopertiesDatas.gridOutput.gridArray(j).col2
    Ln = SpillWayDatas.gridOutput(i).l
    ' calculate Qn
    SpillWayDatas.gridOutput(i).QG.gridArray(j).col1 = Ln * SpillWayDatas.c * (hn - h0) ^ (1.5)
    ' calculate Gn
    SpillWayDatas.gridOutput(i).QG.gridArray(j).col2 = 2 * Vn / (SpillWayDatas.deltaT * 3600) + SpillWayDatas.gridOutput(i).QG.gridArray(j).col1
  Next j
Next i
End Sub
Private Function fillDatas() As Boolean
fillDatas = False
If Not IsNumeric(Me.Text1(0).Text) Then
  MsgBox "Lmin should be numeric"
  Me.Text1(0).SetFocus
  Exit Function
End If
If Not IsNumeric(Me.Text1(1).Text) Then
  MsgBox "Lmax should be numeric"
  Me.Text1(1).SetFocus
  Exit Function
End If
If Not IsNumeric(Me.Text1(2).Text) Then
  MsgBox "b should be numeric"
  Me.Text1(2).SetFocus
  Exit Function
End If
If Not IsNumeric(Me.Text1(3).Text) Then
  MsgBox "C should be numeric"
  Me.Text1(3).SetFocus
  Exit Function
End If
If Not IsNumeric(Me.Text1(4).Text) Then
  MsgBox "Incremental Time should be numeric"
  Me.Text1(4).SetFocus
  Exit Function
End If
SpillWayDatas.L_min = Val(Me.Text1(0).Text)
SpillWayDatas.L_max = Val(Me.Text1(1).Text)
SpillWayDatas.b = Val(Me.Text1(2).Text)
If SpillWayDatas.L_max <= SpillWayDatas.L_min Then
  MsgBox "Lmax should be greater than Lmin"
  Me.Text1(1).SetFocus
  Exit Function
End If
If SpillWayDatas.L_max - SpillWayDatas.L_min < b Then
  MsgBox "b is invalid"
  Me.Text1(2).SetFocus
  Exit Function
End If

SpillWayDatas.c = Val(Me.Text1(3).Text)
SpillWayDatas.deltaT = Val(Me.Text1(4).Text)
fillDatas = True
End Function
Private Sub Command1_Click(Index As Integer)
 Select Case Index
   Case 0
     If fillDatas() Then
         Call calc
         CavicuspillFrm.SpillwayData(8).Checked = True
         appState.SpillwayData = True
         CavicuspillFrm.InFlowData(7).Enabled = True
         CavicuspillFrm.Command1(1).Enabled = True
     End If
   Case 1
 End Select
  Me.Hide
End Sub

Private Sub Form_Load()
Me.Width = 6900
Me.Height = 5535
Me.Move 0, 0

End Sub

