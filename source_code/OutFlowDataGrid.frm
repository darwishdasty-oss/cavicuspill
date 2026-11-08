VERSION 5.00
Object = "{C0A63B80-4B21-11D3-BD95-D426EF2C7949}#1.0#0"; "VSFLEX7L.OCX"
Begin VB.Form OutFlowDataGridFrm 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00FFC0C0&
   Caption         =   "OutFlowData Grid"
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
         TabIndex        =   1
         Top             =   3720
         Width           =   5895
         Begin VB.CommandButton Command1 
            Caption         =   "&Cancel"
            Height          =   375
            Index           =   1
            Left            =   3600
            TabIndex        =   3
            Top             =   360
            Width           =   1455
         End
         Begin VB.CommandButton Command1 
            Caption         =   "&Print"
            Height          =   375
            Index           =   0
            Left            =   960
            TabIndex        =   2
            Top             =   360
            Width           =   1455
         End
      End
      Begin VSFlex7LCtl.VSFlexGrid FlexGrid 
         Height          =   2775
         Left            =   360
         TabIndex        =   4
         Top             =   720
         Width           =   5835
         _cx             =   10292
         _cy             =   4895
         _ConvInfo       =   1
         Appearance      =   1
         BorderStyle     =   1
         Enabled         =   -1  'True
         BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
            Name            =   "Tahoma"
            Size            =   8.25
            Charset         =   178
            Weight          =   400
            Underline       =   0   'False
            Italic          =   0   'False
            Strikethrough   =   0   'False
         EndProperty
         MousePointer    =   0
         BackColor       =   -2147483643
         ForeColor       =   -2147483640
         BackColorFixed  =   -2147483633
         ForeColorFixed  =   -2147483630
         BackColorSel    =   -2147483635
         ForeColorSel    =   -2147483634
         BackColorBkg    =   -2147483636
         BackColorAlternate=   -2147483643
         GridColor       =   -2147483633
         GridColorFixed  =   -2147483632
         TreeColor       =   -2147483632
         FloodColor      =   192
         SheetBorder     =   -2147483642
         FocusRect       =   1
         HighLight       =   1
         AllowSelection  =   0   'False
         AllowBigSelection=   0   'False
         AllowUserResizing=   0
         SelectionMode   =   0
         GridLines       =   1
         GridLinesFixed  =   2
         GridLineWidth   =   1
         Rows            =   2
         Cols            =   5
         FixedRows       =   1
         FixedCols       =   1
         RowHeightMin    =   0
         RowHeightMax    =   0
         ColWidthMin     =   0
         ColWidthMax     =   0
         ExtendLastCol   =   0   'False
         FormatString    =   ""
         ScrollTrack     =   0   'False
         ScrollBars      =   3
         ScrollTips      =   0   'False
         MergeCells      =   0
         MergeCompare    =   0
         AutoResize      =   -1  'True
         AutoSizeMode    =   1
         AutoSearch      =   0
         AutoSearchDelay =   2
         MultiTotals     =   -1  'True
         SubtotalPosition=   1
         OutlineBar      =   0
         OutlineCol      =   0
         Ellipsis        =   0
         ExplorerBar     =   0
         PicturesOver    =   0   'False
         FillStyle       =   0
         RightToLeft     =   0   'False
         PictureType     =   0
         TabBehavior     =   0
         OwnerDraw       =   0
         Editable        =   2
         ShowComboButton =   -1  'True
         WordWrap        =   0   'False
         TextStyle       =   0
         TextStyleFixed  =   0
         OleDragMode     =   0
         OleDropMode     =   0
         ComboSearch     =   3
         AutoSizeMouse   =   -1  'True
         FrozenRows      =   0
         FrozenCols      =   0
         AllowUserFreezing=   0
         BackColorFrozen =   0
         ForeColorFrozen =   0
         WallPaperAlignment=   9
      End
      Begin VB.Label Label3 
         Height          =   255
         Left            =   1680
         TabIndex        =   7
         Top             =   240
         Width           =   855
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "L  ( SpillWay Lenght )"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   0
         Left            =   120
         TabIndex        =   6
         Top             =   240
         Width           =   2295
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m"
         Height          =   195
         Index           =   0
         Left            =   3480
         TabIndex        =   5
         Top             =   240
         Width           =   615
      End
   End
End
Attribute VB_Name = "OutFlowDataGridFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Dim LIndex As Integer
Private Sub fillGrid()
Dim n As Integer
'OutFlowDatas.l = Val(Me.Combo1.Text)
n = InFlowDataS.n
'LIndex = Me.Combo1.ListIndex + 1
Me.FlexGrid.Rows = n + 1
For i = 1 To n
  Me.FlexGrid.TextMatrix(i, 1) = Round(OutFlowDatas.JX.gridArray(i).col1, 2)
  Me.FlexGrid.TextMatrix(i, 2) = Round(OutFlowDatas.JX.gridArray(i).col2, 2)
  Me.FlexGrid.TextMatrix(i, 3) = Round(OutFlowDatas.MO.gridArray(i).col1, 2)
  Me.FlexGrid.TextMatrix(i, 4) = Round(OutFlowDatas.MO.gridArray(i).col2, 2)
Next i
End Sub
Private Sub formatflexgrid()
Me.FlexGrid.AutoSizeMode = flexAutoSizeColWidth
Me.FlexGrid.AutoSize 0, 4, False
End Sub

Private Sub Combo1_Change()

End Sub

Private Sub Command1_Click(Index As Integer)
 Select Case Index
   Case 0
     Me.FlexGrid.PrintGrid "InFlowData", True, 1
   Case 1
   Me.Hide
   
 End Select
  
End Sub

Private Sub Command2_Click()
End Sub

Private Sub Form_Activate()
Me.Label3.Caption = Str(OutFlowDatas.l)
Me.FlexGrid.TextMatrix(0, 0) = "Row#"
Me.FlexGrid.TextMatrix(0, 1) = "I1+I2 m^3/s "
Me.FlexGrid.TextMatrix(0, 2) = "2S/dt-O m^3/s"
Me.FlexGrid.TextMatrix(0, 3) = "2S/dt+O m^3/s"
Me.FlexGrid.TextMatrix(0, 4) = "Q(out) m^3/s"
Me.FlexGrid.Refresh
Call fillGrid
End Sub

Private Sub Form_GotFocus()
Me.Label3.Caption = Str(OutFlowDatas.l)
Call fillGrid

End Sub

Private Sub Form_Load()
Me.Width = 6900
Me.Height = 5535
Me.Move 0, 0
Me.FlexGrid.TextMatrix(0, 0) = "Row#"
Me.FlexGrid.TextMatrix(0, 1) = "I1+I2 m^3/s "
Me.FlexGrid.TextMatrix(0, 2) = "2S/dt-O m^3/s"
Me.FlexGrid.TextMatrix(0, 3) = "2S/dt+O m^3/s"
Me.FlexGrid.TextMatrix(0, 4) = "Q(out) m^3/s"


Call formatflexgrid
End Sub

