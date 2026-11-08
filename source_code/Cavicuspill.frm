VERSION 5.00
Object = "{F9043C88-F6F2-101A-A3C9-08002B2F49FB}#1.2#0"; "COMDLG32.OCX"
Object = "{831FDD16-0C5C-11D2-A9FC-0000F8754DA1}#2.0#0"; "MSCOMCTL.OCX"
Begin VB.MDIForm CavicuspillFrm 
   BackColor       =   &H00D6C4BE&
   Caption         =   "Cavitation In Chutes And SpillWays(C-A-V-I-C-U-S-P-I-L-L)"
   ClientHeight    =   8310
   ClientLeft      =   165
   ClientTop       =   735
   ClientWidth     =   8880
   LinkTopic       =   "Cavicuspill"
   StartUpPosition =   3  'Windows Default
   Begin MSComDlg.CommonDialog CommonDialog1 
      Left            =   1080
      Top             =   1800
      _ExtentX        =   847
      _ExtentY        =   847
      _Version        =   393216
      DialogTitle     =   "Select file"
      Filter          =   "*.cav"
      InitDir         =   "d:\"
   End
   Begin MSComctlLib.Toolbar Toolbar1 
      Align           =   1  'Align Top
      Height          =   630
      Left            =   0
      TabIndex        =   1
      Top             =   0
      Width           =   8880
      _ExtentX        =   15663
      _ExtentY        =   1111
      ButtonWidth     =   609
      ButtonHeight    =   953
      Appearance      =   1
      _Version        =   393216
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   10
         Left            =   3720
         MouseIcon       =   "Cavicuspill.frx":0000
         Picture         =   "Cavicuspill.frx":27A2
         TabIndex        =   12
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   9
         Left            =   3360
         MouseIcon       =   "Cavicuspill.frx":4F44
         Picture         =   "Cavicuspill.frx":76E6
         TabIndex        =   11
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   8
         Left            =   3000
         MouseIcon       =   "Cavicuspill.frx":9E88
         Picture         =   "Cavicuspill.frx":C62A
         TabIndex        =   10
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   7
         Left            =   2640
         MouseIcon       =   "Cavicuspill.frx":EDCC
         Picture         =   "Cavicuspill.frx":1156E
         TabIndex        =   9
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   6
         Left            =   2280
         MouseIcon       =   "Cavicuspill.frx":13D10
         Picture         =   "Cavicuspill.frx":164B2
         TabIndex        =   8
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   5
         Left            =   1920
         MouseIcon       =   "Cavicuspill.frx":18C54
         Picture         =   "Cavicuspill.frx":1B3F6
         TabIndex        =   7
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   4
         Left            =   1560
         MouseIcon       =   "Cavicuspill.frx":1DB98
         Picture         =   "Cavicuspill.frx":2033A
         TabIndex        =   6
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   3
         Left            =   1200
         MouseIcon       =   "Cavicuspill.frx":22ADC
         Picture         =   "Cavicuspill.frx":2527E
         TabIndex        =   5
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   2
         Left            =   840
         MouseIcon       =   "Cavicuspill.frx":27A20
         Picture         =   "Cavicuspill.frx":2A1C2
         TabIndex        =   4
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   1
         Left            =   480
         MouseIcon       =   "Cavicuspill.frx":2C964
         Picture         =   "Cavicuspill.frx":2F106
         TabIndex        =   3
         Top             =   30
         Width           =   350
      End
      Begin VB.CommandButton Command1 
         Caption         =   "T"
         Height          =   350
         Index           =   0
         Left            =   120
         MouseIcon       =   "Cavicuspill.frx":318A8
         Picture         =   "Cavicuspill.frx":3404A
         TabIndex        =   2
         Top             =   30
         Width           =   350
      End
   End
   Begin MSComctlLib.StatusBar StatusBar1 
      Align           =   2  'Align Bottom
      Height          =   375
      Left            =   0
      TabIndex        =   0
      Top             =   7935
      Width           =   8880
      _ExtentX        =   15663
      _ExtentY        =   661
      _Version        =   393216
      BeginProperty Panels {8E3867A5-8586-11D1-B16A-00C0F0283628} 
         NumPanels       =   1
         BeginProperty Panel1 {8E3867AB-8586-11D1-B16A-00C0F0283628} 
         EndProperty
      EndProperty
   End
   Begin VB.Menu File 
      Caption         =   "File"
      Index           =   0
      Begin VB.Menu Newm 
         Caption         =   "New"
         Index           =   1
      End
      Begin VB.Menu Openm 
         Caption         =   "Open"
         Index           =   2
      End
      Begin VB.Menu Savem 
         Caption         =   "Save"
         Index           =   3
      End
      Begin VB.Menu SaveAsm 
         Caption         =   "Save As..."
         Index           =   4
      End
      Begin VB.Menu Exit 
         Caption         =   "Exit..."
         Index           =   5
      End
   End
   Begin VB.Menu FloodRouting 
      Caption         =   "Flood Routing"
      Index           =   6
      Begin VB.Menu ReservoirProperties 
         Caption         =   "Reservoir Properties"
         Index           =   41
      End
      Begin VB.Menu SpillwayData 
         Caption         =   "Spillway Data"
         Index           =   8
      End
      Begin VB.Menu InFlowData 
         Caption         =   "InFlow Data"
         Index           =   7
      End
      Begin VB.Menu Outflow 
         Caption         =   "Outflow"
         Index           =   9
      End
   End
   Begin VB.Menu SpillWay 
      Caption         =   "SpillWay"
      Index           =   38
      Begin VB.Menu SpillWayProperties 
         Caption         =   "SpillWay Properties"
         Index           =   39
      End
      Begin VB.Menu SpillwayProfile 
         Caption         =   "Spillway Profile"
         Index           =   24
      End
   End
   Begin VB.Menu CrossSections 
      Caption         =   "Cross-Sections"
      Index           =   10
      Begin VB.Menu Rectangular 
         Caption         =   "Rectangular"
         Index           =   11
      End
      Begin VB.Menu Trapezoidal 
         Caption         =   "Trapezoidal"
         Index           =   12
      End
      Begin VB.Menu Circular 
         Caption         =   "Circular"
         Index           =   13
      End
      Begin VB.Menu EggShap 
         Caption         =   "Egg-Shap"
         Index           =   14
      End
      Begin VB.Menu HorseShoe 
         Caption         =   "HorseShoe"
         Index           =   15
         Begin VB.Menu ModifiedHorseShoe 
            Caption         =   "Modified - HorseShoe"
            Index           =   16
         End
         Begin VB.Menu HorseShoeSubMenu 
            Caption         =   "HorseShoe"
            Index           =   17
         End
      End
      Begin VB.Menu RectangularCorner 
         Caption         =   "Rectangular Corner"
         Index           =   18
      End
      Begin VB.Menu SemiCircular 
         Caption         =   "SemiCircular"
         Index           =   19
      End
      Begin VB.Menu Tringular 
         Caption         =   "Tringular"
         Index           =   20
      End
      Begin VB.Menu Parabolic 
         Caption         =   "Parabolic"
         Index           =   21
      End
      Begin VB.Menu TrangularCorner 
         Caption         =   "Trangular Corner"
         Index           =   22
      End
   End
   Begin VB.Menu Calculatios 
      Caption         =   "Calculatios"
      Index           =   23
      Begin VB.Menu SurfaceProfile 
         Caption         =   "Surface Profile"
         Index           =   25
      End
      Begin VB.Menu CavitationNo 
         Caption         =   "Cavitation No."
         Index           =   26
      End
      Begin VB.Menu CavitationDamage 
         Caption         =   "Cavitation Damage"
         Index           =   27
      End
      Begin VB.Menu AirEntrainment 
         Caption         =   "Air Entrainment"
         Index           =   28
      End
   End
   Begin VB.Menu ShowDiagrams 
      Caption         =   "Show Diagrams"
      Index           =   29
      Begin VB.Menu ShowSpillwayProfile 
         Caption         =   "Spillway Profile"
         Index           =   30
      End
      Begin VB.Menu ShowSurfaceProfile 
         Caption         =   "Surface Profile"
         Index           =   31
      End
      Begin VB.Menu ShowCavitationNo 
         Caption         =   "Cavitation No."
         Index           =   32
      End
      Begin VB.Menu ShowCavitationDamage 
         Caption         =   "Cavitation Damage"
         Index           =   33
      End
      Begin VB.Menu ShowAirEntrainment 
         Caption         =   "Air Entrainment"
         Index           =   34
      End
   End
   Begin VB.Menu Help 
      Caption         =   "Help"
      Index           =   35
      Begin VB.Menu QuickHelp 
         Caption         =   "Quick Help"
         Index           =   36
      End
      Begin VB.Menu About 
         Caption         =   "About..."
         Index           =   37
      End
      Begin VB.Menu ApplicationSteps 
         Caption         =   "Application Steps"
         Index           =   42
      End
   End
End
Attribute VB_Name = "CavicuspillFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Private Sub disableIcons()
For i = 0 To 10
  Me.Command1(i).Enabled = False
Next i
End Sub
Private Sub disableMenues()
Me.SaveAsm(4).Enabled = False
Me.Savem(3).Enabled = False
Me.SpillwayData(8).Enabled = False
Me.InFlowData(7).Enabled = False
Me.Outflow(9).Enabled = False
Me.SpillWayProperties(39).Enabled = False
Me.ProfileData(40).Enabled = False
Me.SpillwayProfile(24).Enabled = False
Me.SurfaceProfile(25).Enabled = False
Me.CavitationNo(26).Enabled = False
Me.CavitationDamage(27).Enabled = False
Me.AirEntrainment(28).Enabled = False
Me.ShowSpillwayProfile(30).Enabled = False
Me.ShowSurfaceProfile(31).Enabled = False
Me.ShowCavitationNo(32).Enabled = False
Me.ShowCavitationDamage(33).Enabled = False
Me.ShowAirEntrainment(34).Enabled = False
End Sub

Private Sub AirEntrainment_Click(Index As Integer)
AirEntrainmentFrm.Show
End Sub

Private Sub CavitationNo_Click(Index As Integer)
CavitationNoFrm.Show
End Sub

Private Sub Circular_Click(Index As Integer)
CircularFrm.Show
End Sub

Private Sub Command1_Click(Index As Integer)
Select Case Index
 Case 0
   ReservoirPropertiesGridFrm.Show
 Case 1
   SpillWayDataGridFrm.Show
 Case 2
   InFlowDataGridFrm.Show
 Case 3
   OutFlowDataGridFrm.Show
End Select
End Sub

Private Sub EggShap_Click(Index As Integer)
EggShapeFrm.Show
End Sub

Private Sub Exit_Click(Index As Integer)
End
End Sub

Private Sub HorseShoeSubMenu_Click(Index As Integer)
HorseShoeFrm.Show
End Sub

Private Sub InFlowData_Click(Index As Integer)
inFlowDataFrm.Show
End Sub

Private Sub MDIForm_Load()
Me.AutoShowChildren = False
Call disableMenues
Call disableIcons
End Sub

Private Sub ModifiedHorseShoe_Click(Index As Integer)
ModifiedHorseShoeFrm.Show
End Sub

Private Sub Newm_Click(Index As Integer)
OutflowDiagramFrm.Show
Call disableMenues
Call uncheckedAllMenus
End Sub

Private Sub Openm_Click(Index As Integer)
Me.CommonDialog1.InitDir = App.Path
Me.CommonDialog1.ShowOpen


If Not Me.CommonDialog1.CancelError Then
    Me.SpillwayProfile(24).Enabled = True
    Me.SurfaceProfile(25).Enabled = True
    appState.openFile = True
End If
End Sub

Private Sub Outflow_Click(Index As Integer)
OutflowFrm.Show
End Sub

Private Sub ProfileData_Click(Index As Integer)
ProfileDataFrm.Show
End Sub

Private Sub Rectangular_Click(Index As Integer)
RectangularFrm.Show
End Sub

Private Sub RectangularCorner_Click(Index As Integer)
RectangularCornerFrm.Show

End Sub

Private Sub ReservoirProperties_Click(Index As Integer)
ReservoirPropertiesFrm.Show
End Sub

Private Sub ShowSpillwayProfile_Click(Index As Integer)
ProfileDataFrm.Show
End Sub

Private Sub SpillwayData_Click(Index As Integer)
SpillWayDataFrm.Show
End Sub

Private Sub SpillwayProfile_Click(Index As Integer)
SpillWayProfileFrm.Show
End Sub

Private Sub SpillWayProperties_Click(Index As Integer)
SpillWayPropertiesFrm.Show
End Sub

Private Sub SurfaceProfile_Click(Index As Integer)
SurfaceProfileFrm.Show
End Sub

Private Sub TrangularCorner_Click(Index As Integer)
TrangularCornerFrm.Show
End Sub

Private Sub Trapezoidal_Click(Index As Integer)
TropizodalFrm.Show
End Sub

Private Sub Tringular_Click(Index As Integer)
TrangularFrm.Show
End Sub
