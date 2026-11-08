VERSION 5.00
Begin VB.Form SpillWayProfileFrm 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00FFC0C0&
   Caption         =   "SpillWay Profile"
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
      Begin VB.OptionButton Option1 
         BackColor       =   &H00D1A098&
         Caption         =   "( Slope 3/3 )"
         Height          =   255
         Index           =   3
         Left            =   3480
         TabIndex        =   11
         Top             =   3720
         Width           =   3015
      End
      Begin VB.OptionButton Option1 
         BackColor       =   &H00D1A098&
         Caption         =   "( Slope 3/2 )"
         Height          =   255
         Index           =   2
         Left            =   120
         TabIndex        =   10
         Top             =   3720
         Width           =   3015
      End
      Begin VB.OptionButton Option1 
         BackColor       =   &H00D1A098&
         Caption         =   "( Slope 3/1 )"
         Height          =   255
         Index           =   1
         Left            =   3480
         TabIndex        =   9
         Top             =   1800
         Width           =   3015
      End
      Begin VB.OptionButton Option1 
         BackColor       =   &H00D1A098&
         Caption         =   "( Slope 3/0 )"
         Height          =   255
         Index           =   0
         Left            =   120
         TabIndex        =   8
         Top             =   1800
         Width           =   3015
      End
      Begin VB.PictureBox Picture1 
         Height          =   1695
         Index           =   3
         Left            =   3480
         ScaleHeight     =   1635
         ScaleWidth      =   2955
         TabIndex        =   7
         Top             =   2040
         Width           =   3015
      End
      Begin VB.PictureBox Picture1 
         Height          =   1695
         Index           =   2
         Left            =   120
         ScaleHeight     =   1635
         ScaleWidth      =   2955
         TabIndex        =   6
         Top             =   2040
         Width           =   3015
      End
      Begin VB.PictureBox Picture1 
         Height          =   1695
         Index           =   1
         Left            =   3480
         ScaleHeight     =   1635
         ScaleWidth      =   2955
         TabIndex        =   5
         Top             =   120
         Width           =   3015
      End
      Begin VB.PictureBox Picture1 
         Height          =   1695
         Index           =   0
         Left            =   120
         ScaleHeight     =   1635
         ScaleWidth      =   2955
         TabIndex        =   4
         Top             =   120
         Width           =   3015
      End
      Begin VB.Frame Frame2 
         BackColor       =   &H00A68283&
         Height          =   975
         Left            =   360
         TabIndex        =   1
         Top             =   3960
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
Attribute VB_Name = "SpillWayProfileFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Private Sub Command1_Click(Index As Integer)
 Select Case Index
   Case 0
     CavicuspillFrm.SpillwayProfile(24).Checked = True
     appState.SpillwayProfile = True
     CavicuspillFrm.ShowSpillwayProfile(30).Enabled = True
   Case 1
 End Select
  Me.Hide
End Sub

Private Sub Form_Load()
Me.Width = 6900
Me.Height = 5535
Me.Move 0, 0

End Sub

Private Sub Label2_Click(Index As Integer)

End Sub
