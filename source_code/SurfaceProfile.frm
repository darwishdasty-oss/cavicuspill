VERSION 5.00
Begin VB.Form SurfaceProfileFrm 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00FFC0C0&
   Caption         =   "Surface profile Data"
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
      Begin VB.Frame Frame2 
         BackColor       =   &H00A68283&
         Height          =   975
         Left            =   360
         TabIndex        =   9
         Top             =   3360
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
         Left            =   2760
         TabIndex        =   7
         Top             =   2400
         Width           =   975
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   1
         Left            =   2760
         TabIndex        =   5
         Top             =   1680
         Width           =   975
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   0
         Left            =   2760
         TabIndex        =   2
         Top             =   960
         Width           =   975
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m"
         Height          =   195
         Index           =   1
         Left            =   3960
         TabIndex        =   8
         Top             =   2445
         Width           =   615
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "y  (  Initial depth  )"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   2
         Left            =   360
         TabIndex        =   6
         Top             =   2400
         Width           =   1815
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m^3/s"
         Height          =   195
         Index           =   0
         Left            =   3960
         TabIndex        =   4
         Top             =   1755
         Width           =   615
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "Q (  Discharge  )"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   1
         Left            =   360
         TabIndex        =   3
         Top             =   1680
         Width           =   1815
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "n    (Manning Coefficient)"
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
Attribute VB_Name = "SurfaceProfileFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Private Sub Command1_Click(Index As Integer)
 Select Case Index
   Case 0
     CavicuspillFrm.SurfaceProfile(25).Checked = True
     appState.SurfaceProfile = True
     CavicuspillFrm.ShowSurfaceProfile(31).Enabled = True
     CavicuspillFrm.CavitationNo(26).Enabled = True
     CavicuspillFrm.CavitationDamage(27).Enabled = True
     CavicuspillFrm.AirEntrainment(28).Enabled = True
   Case 1
 End Select
  Me.Hide
End Sub

Private Sub Form_Load()
Me.Width = 6900
Me.Height = 5535
Me.Move 0, 0

End Sub

