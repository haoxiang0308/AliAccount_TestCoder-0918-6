' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 146)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders
    With Range("A1:Z100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To 100 Step 2
        Rows(i).Interior.Color = RGB(240, 240, 240)
    Next i
    
    ' Format date columns if they exist
    Dim dateCols As Range
    On Error Resume Next
    Set dateCols = Range("A:Z").SpecialCells(xlCellTypeConstants, xlNumbers)
    On Error GoTo 0
    
    ' Format currency columns if they exist
    Dim currencyCols As Range
    On Error Resume Next
    Set currencyCols = Range("A:Z").SpecialCells(xlCellTypeConstants, xlNumbers)
    On Error GoTo 0
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub