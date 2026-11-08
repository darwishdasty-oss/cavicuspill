VERSION 5.00
Object = "{C0A63B80-4B21-11D3-BD95-D426EF2C7949}#1.0#0"; "VSFLEX7L.OCX"
Begin VB.Form InFlowDataFrm 
   AutoRedraw      =   -1  'True
   BackColor       =   &H00FFC0C0&
   Caption         =   "InFlow Data"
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
         Left            =   1920
         TabIndex        =   7
         Top             =   2280
         Width           =   735
      End
      Begin VB.Frame Frame2 
         BackColor       =   &H00A68283&
         Height          =   975
         Left            =   360
         TabIndex        =   3
         Top             =   3720
         Width           =   5895
         Begin VB.CommandButton Command1 
            Caption         =   "&Cancel"
            Height          =   375
            Index           =   1
            Left            =   3480
            TabIndex        =   5
            Top             =   360
            Width           =   1455
         End
         Begin VB.CommandButton Command1 
            Caption         =   "&Ok"
            Height          =   375
            Index           =   0
            Left            =   840
            TabIndex        =   4
            Top             =   360
            Width           =   1455
         End
      End
      Begin VB.TextBox Text1 
         Height          =   285
         Index           =   1
         Left            =   1680
         TabIndex        =   2
         Top             =   1920
         Width           =   975
      End
      Begin VSFlex7LCtl.VSFlexGrid FlexGrid 
         Height          =   3255
         Left            =   2880
         TabIndex        =   6
         Top             =   360
         Width           =   3435
         _cx             =   6059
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
         AutoResize      =   0   'False
         AutoSizeMode    =   0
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
         Caption         =   "n   (Number of Data) "
         ForeColor       =   &H80000008&
         Height          =   285
         Index           =   1
         Left            =   120
         TabIndex        =   1
         Top             =   1920
         Width           =   2415
      End
   End
End
Attribute VB_Name = "inFlowDataFrm"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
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
 For i = 1 To Me.FlexGrid.Rows - 2
     If Val(Me.FlexGrid.TextMatrix(i + 1, 1)) - Val(Me.FlexGrid.TextMatrix(i, 1)) <> SpillWayDatas.deltaT Then
        MsgBox "Tn-T1 should be equal to DeltaT( " & Str(SpillWayDatas.deltaT) & " )"
        Me.FlexGrid.SetFocus
        Me.FlexGrid.Row = i
        Me.FlexGrid.Col = 1
        valid = False
        Exit For
     End If
    If Not valid Then Exit For
 Next i
 isGridDataValid = valid
End Function

Private Sub fillInputDatas()
InFlowDataS.n = Val(Me.Text1(1).Text)
ReDim InFlowDataS.gridInput.gridArray(InFlowDataS.n)
For i = 1 To InFlowDataS.n
  InFlowDataS.gridInput.gridArray(i).col1 = Val(Me.FlexGrid.TextMatrix(i, 1))
  InFlowDataS.gridInput.gridArray(i).col2 = Val(Me.FlexGrid.TextMatrix(i, 2))
Next i
End Sub
Private Sub formatflexgrid()
Me.FlexGrid.AutoSizeMode = flexAutoSizeColWidth
Me.FlexGrid.AutoSize 0, 2, False
End Sub
Private Sub Command1_Click(Index As Integer)
 Select Case Index
   Case 0
     If isGridNumeric() Then
       If isGridDataValid Then
         Call fillInputDatas
         CavicuspillFrm.InFlowData(7).Checked = True
         appState.inFlow = True
         CavicuspillFrm.Outflow(9).Enabled = True
         CavicuspillFrm.Command1(2).Enabled = True

       End If
     End If
   Case 1
 End Select
 
  Me.Hide
End Sub

Private Sub Command2_Click()
If Not IsNumeric(Me.Text1(1).Text) Then
  MsgBox ("please enter a number in n field")
  Me.Text1(1).SetFocus
Else
  n = Val(Me.Text1(1).Text) + 1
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
Me.FlexGrid.TextMatrix(0, 1) = "Time (hr)"
Me.FlexGrid.TextMatrix(0, 2) = "Discharge (m^3/hr)"

Call formatflexgrid
End Sub

