VERSION 5.00
Begin VB.Form OutflowFrm 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00FFC0C0&
   Caption         =   "Outflow"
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
      Begin VB.ComboBox Combo1 
         Height          =   315
         Left            =   2040
         Style           =   2  'Dropdown List
         TabIndex        =   9
         Top             =   960
         Width           =   1455
      End
      Begin VB.Frame Frame3 
         BackColor       =   &H00D1A098&
         Caption         =   "Select Curve Type"
         Height          =   1455
         Left            =   360
         TabIndex        =   6
         Top             =   1560
         Width           =   5895
         Begin VB.OptionButton Option1 
            BackColor       =   &H00FFC0C0&
            Caption         =   "Outflow - Inflow  Curve"
            Height          =   375
            Index           =   1
            Left            =   240
            TabIndex        =   8
            Top             =   360
            Value           =   -1  'True
            Width           =   2535
         End
         Begin VB.OptionButton Option1 
            BackColor       =   &H00FFC0C0&
            Caption         =   "( G - Q )  Curve"
            Height          =   375
            Index           =   0
            Left            =   240
            TabIndex        =   7
            Top             =   840
            Width           =   2535
         End
      End
      Begin VB.Frame Frame2 
         BackColor       =   &H00A68283&
         Height          =   975
         Left            =   360
         TabIndex        =   2
         Top             =   3360
         Width           =   5895
         Begin VB.CommandButton Command1 
            Caption         =   "&Cancel"
            Height          =   375
            Index           =   1
            Left            =   3480
            TabIndex        =   4
            Top             =   360
            Width           =   1455
         End
         Begin VB.CommandButton Command1 
            Caption         =   "&Ok"
            Height          =   375
            Index           =   0
            Left            =   840
            TabIndex        =   3
            Top             =   360
            Width           =   1455
         End
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m"
         Height          =   195
         Index           =   0
         Left            =   3600
         TabIndex        =   5
         Top             =   960
         Width           =   615
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "L  ( SpillWay Lenght )"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   0
         Left            =   360
         TabIndex        =   1
         Top             =   960
         Width           =   2295
      End
   End
End
Attribute VB_Name = "OutflowFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Public lnum As Double
Public Num As Integer
Public LIndex As Integer
Private Function calc_On(ByVal Mn As Double) As Double
num1 = ReservoiPopertiesDatas.n1
num2 = ReservoiPopertiesDatas.n2
Num = (num1 - 1) * (num2 - 1) + num1
For i = 1 To Num - 1
  G1 = SpillWayDatas.gridOutput(LIndex).QG.gridArray(i).col2
  G2 = SpillWayDatas.gridOutput(LIndex).QG.gridArray(i + 1).col2
  Q1 = SpillWayDatas.gridOutput(LIndex).QG.gridArray(i).col1
  Q2 = SpillWayDatas.gridOutput(LIndex).QG.gridArray(i + 1).col1
  If Mn = G1 Then
    calc_On = Q1
    Exit For
  Else
    If Mn = G2 Then
      calc_On = Q2
      Exit For
    Else
      If Mn < G2 And Mn > G1 Then
         calc_On = (Q2 - Q1) * (Mn - G1) / (G2 - G1) + Q1
         Exit For
      End If
    End If
  End If
Next i
End Function
Private Sub calc_JXMO()
  OutFlowDatas.l = Val(Me.Combo1.Text)
  LIndex = Me.Combo1.ListIndex + 1
  ReDim OutFlowDatas.JX.gridArray(InFlowDataS.n)
  ReDim OutFlowDatas.MO.gridArray(InFlowDataS.n)
  OutFlowDatas.JX.gridArray(1).col1 = 0
  OutFlowDatas.JX.gridArray(1).col2 = SpillWayDatas.gridOutput(LIndex).QG.gridArray(1).col2  'Q0
  OutFlowDatas.MO.gridArray(1).col1 = SpillWayDatas.gridOutput(LIndex).QG.gridArray(1).col2  'Q0
  OutFlowDatas.MO.gridArray(1).col2 = 0
  For i = 2 To InFlowDataS.n
    OutFlowDatas.JX.gridArray(i).col1 = InFlowDataS.gridInput.gridArray(i).col2 + InFlowDataS.gridInput.gridArray(i - 1).col2
    OutFlowDatas.MO.gridArray(i).col1 = OutFlowDatas.JX.gridArray(i).col1 + OutFlowDatas.JX.gridArray(i - 1).col2
    OutFlowDatas.MO.gridArray(i).col2 = calc_On(OutFlowDatas.MO.gridArray(i).col1)
    OutFlowDatas.JX.gridArray(i).col2 = OutFlowDatas.MO.gridArray(i).col1 - 2 * OutFlowDatas.MO.gridArray(i).col2
  Next i
End Sub
Private Sub Command1_Click(Index As Integer)
 Dim n1 As Integer
 Select Case Index
   Case 0
       num1 = ReservoiPopertiesDatas.n1
       num2 = ReservoiPopertiesDatas.n2
       Num = (num1 - 1) * (num2 - 1) + num1
       LIndex = Me.Combo1.ListIndex + 1

     If Me.Option1(1).Value Then
       Call calc_JXMO
       CavicuspillFrm.Command1(3).Enabled = True
       n1 = InFlowDataS.n
       Call OutflowDiagramFrm.showDiagram(False, LIndex, n1)
       OutflowDiagramFrm.Show
     Else
       Call OutflowDiagramFrm.showDiagram(True, LIndex, Num)
       OutflowDiagramFrm.Show
     End If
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
lnum = (SpillWayDatas.L_max - SpillWayDatas.L_min) / SpillWayDatas.b + 1
If (SpillWayDatas.L_max - SpillWayDatas.L_min) Mod SpillWayDatas.b <> 0 Then
lnum = Int(lnum) + 1
End If
For i = 1 To lnum
    Me.Combo1.AddItem SpillWayDatas.gridOutput(i).l
Next i

End Sub

