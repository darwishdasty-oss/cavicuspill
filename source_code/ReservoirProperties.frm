VERSION 5.00
Object = "{C0A63B80-4B21-11D3-BD95-D426EF2C7949}#1.0#0"; "VSFLEX7L.OCX"
Begin VB.Form ReservoirPropertiesFrm 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00FFC0C0&
   Caption         =   "Reservoir Properties"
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
      Begin VB.CommandButton Command2 
         Caption         =   "Create Table"
         Height          =   495
         Left            =   1440
         TabIndex        =   15
         Top             =   2040
         Width           =   735
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   3
         Left            =   360
         TabIndex        =   13
         Top             =   3120
         Width           =   975
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   2
         Left            =   360
         TabIndex        =   10
         Top             =   2040
         Width           =   975
      End
      Begin VB.Frame Frame2 
         BackColor       =   &H00A68283&
         Height          =   975
         Left            =   360
         TabIndex        =   6
         Top             =   3720
         Width           =   5895
         Begin VB.CommandButton Command1 
            Caption         =   "&Cancel"
            Height          =   375
            Index           =   1
            Left            =   3480
            TabIndex        =   8
            Top             =   360
            Width           =   1455
         End
         Begin VB.CommandButton Command1 
            Caption         =   "&Ok"
            Height          =   375
            Index           =   0
            Left            =   840
            TabIndex        =   7
            Top             =   360
            Width           =   1455
         End
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   1
         Left            =   360
         TabIndex        =   5
         Top             =   1320
         Width           =   975
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   0
         Left            =   360
         TabIndex        =   2
         Top             =   600
         Width           =   975
      End
      Begin VSFlex7LCtl.VSFlexGrid FlexGrid 
         Height          =   3255
         Left            =   2640
         TabIndex        =   12
         Top             =   240
         Width           =   3555
         _cx             =   6271
         _cy             =   5741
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
         Cols            =   3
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
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "n2   (Number of points between Hieghts  ) "
         ForeColor       =   &H80000008&
         Height          =   525
         Index           =   3
         Left            =   360
         TabIndex        =   14
         Top             =   2640
         Width           =   2415
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "n1   (Number of Hieghts  ) "
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   2
         Left            =   360
         TabIndex        =   11
         Top             =   1800
         Width           =   2415
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m"
         Height          =   195
         Index           =   2
         Left            =   1560
         TabIndex        =   9
         Top             =   600
         Width           =   615
      End
      Begin VB.Label Label2 
         BackStyle       =   0  'Transparent
         Caption         =   "m^3"
         Height          =   195
         Index           =   0
         Left            =   1560
         TabIndex        =   4
         Top             =   1395
         Width           =   615
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "V  (Volume of E  ) "
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   1
         Left            =   360
         TabIndex        =   3
         Top             =   1080
         Width           =   2415
      End
      Begin VB.Label Label1 
         Appearance      =   0  'Flat
         BackColor       =   &H00E6E6E6&
         BackStyle       =   0  'Transparent
         Caption         =   "E  (Spillway Crest Elevation)"
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   0
         Left            =   360
         TabIndex        =   1
         Top             =   360
         Width           =   2535
      End
   End
End
Attribute VB_Name = "ReservoirPropertiesFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False

Private Sub fillDatas()
ReservoiPopertiesDatas.e = Val(Me.Text1(0).Text)
ReservoiPopertiesDatas.v = Val(Me.Text1(1).Text)
ReservoiPopertiesDatas.n1 = Val(Me.Text1(2).Text) + 1
ReservoiPopertiesDatas.n2 = Val(Me.Text1(3).Text)
ReDim ReservoiPopertiesDatas.gridInput.gridArray(ReservoiPopertiesDatas.n1)
Num = (ReservoiPopertiesDatas.n1 - 1) * (ReservoiPopertiesDatas.n2 - 1) + ReservoiPopertiesDatas.n1
ReDim ReservoiPopertiesDatas.gridOutput.gridArray(Num)
ReservoiPopertiesDatas.gridInput.gridArray(1).col1 = ReservoiPopertiesDatas.e
ReservoiPopertiesDatas.gridInput.gridArray(1).col2 = ReservoiPopertiesDatas.v
For i = 2 To ReservoiPopertiesDatas.n1
  ReservoiPopertiesDatas.gridInput.gridArray(i).col1 = Val(Me.FlexGrid.TextMatrix(i - 1, 1))
  ReservoiPopertiesDatas.gridInput.gridArray(i).col2 = Val(Me.FlexGrid.TextMatrix(i - 1, 2))
Next i
cn = 0
For i = 1 To ReservoiPopertiesDatas.n1 - 1
  h1 = ReservoiPopertiesDatas.gridInput.gridArray(i).col1
  h2 = ReservoiPopertiesDatas.gridInput.gridArray(i + 1).col1
  v1 = ReservoiPopertiesDatas.gridInput.gridArray(i).col2
  v2 = ReservoiPopertiesDatas.gridInput.gridArray(i + 1).col2
  incUnit = (h2 - h1) / ReservoiPopertiesDatas.n2
  'For j = h1 To h2 Step incUnit
  j = h1
  For k = 1 To ReservoiPopertiesDatas.n2
    cn = cn + 1
    rnj = Round(j, 3)
    ReservoiPopertiesDatas.gridOutput.gridArray(cn).col1 = rnj
    ReservoiPopertiesDatas.gridOutput.gridArray(cn).col2 = Round((rnj - h1) * (v2 - v1) / (h2 - h1) + v1, 3)
    j = j + incUnit
  Next k
Next i
cn = cn + 1
j = h2
ReservoiPopertiesDatas.gridOutput.gridArray(cn).col1 = j
ReservoiPopertiesDatas.gridOutput.gridArray(cn).col2 = (j - h1) * (v2 - v1) / (h2 - h1) + v1

End Sub
Private Function isGridNumeric() As Boolean
 valid = True
 For i = 1 To Me.FlexGrid.Rows - 1
   For j = 1 To Me.FlexGrid.Cols - 1
     If Not IsNumeric(Me.FlexGrid.TextMatrix(i, j)) Then
        MsgBox "fill all table with numeric data"
        Me.FlexGrid.SetFocus
        Me.FlexGrid.Row = i
        Me.FlexGrid.Col = j
        valid = False
        Exit For
     End If
    Next j
    If Not valid Then Exit For
 Next i
 isGridNumeric = valid
End Function
Private Function isGridDataValid() As Boolean
 valid = True
 For i = 1 To Me.FlexGrid.Rows - 1
     If Val(Me.FlexGrid.TextMatrix(i, 1)) <= Val(Me.Text1(0).Text) Then
        MsgBox "heights should be greater than E"
        Me.FlexGrid.SetFocus
        Me.FlexGrid.Row = i
        Me.FlexGrid.Col = 1
        valid = False
        Exit For
     End If
    If Not valid Then Exit For
 Next i
 If valid Then
 For i = 1 To Me.FlexGrid.Rows - 1
     If Val(Me.FlexGrid.TextMatrix(i, 2)) <= Val(Me.Text1(1).Text) Then
        MsgBox "Volumes should be greater than V"
        Me.FlexGrid.SetFocus
        Me.FlexGrid.Row = i
        Me.FlexGrid.Col = 2
        valid = False
        Exit For
     End If
    If Not valid Then Exit For
 Next i
 End If
 isGridDataValid = valid
End Function

Private Sub formatflexgrid()
Me.FlexGrid.AutoSizeMode = flexAutoSizeColWidth
Me.FlexGrid.AutoSize 0, 2, False


End Sub
Private Sub Command1_Click(Index As Integer)
 Select Case Index
   Case 0
     valid = isGridNumeric()
     If valid Then
       valid = isGridDataValid()
       If valid Then
           Call fillDatas
           CavicuspillFrm.ReservoirProperties(41).Checked = True
           appState.reservoir = True
           CavicuspillFrm.SpillwayData(8).Enabled = True
           CavicuspillFrm.Command1(0).Enabled = True
       End If
     End If
   Case 1
 End Select
   Me.Hide
  
End Sub

Private Sub Command2_Click()
If Not IsNumeric(Me.Text1(2).Text) Then
  MsgBox ("please enter a number in n1 field")
  Me.Text1(2).SetFocus
Else
  n = Val(Me.Text1(2).Text) + 1
  Me.FlexGrid.Rows = n
  For i = 1 To n - 1
     Me.FlexGrid.TextMatrix(i, 0) = i
  Next i
  
End If

End Sub

Private Sub Form_Load()
Me.Width = 6900
Me.Height = 5535
Me.Move 0, 0


Me.FlexGrid.TextMatrix(0, 0) = "Row#"
Me.FlexGrid.TextMatrix(0, 1) = "heigth (m)"
Me.FlexGrid.TextMatrix(0, 2) = "volume (m^3)"
Call formatflexgrid
End Sub

