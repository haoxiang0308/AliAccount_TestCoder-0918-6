Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers (row 1)
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit
    
    ' Format alternate rows
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray for alternate rows
    Next i
    
    ' Add borders to the data range
    Range(Cells(1, 1), Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format date columns if any (assuming dates might be in certain columns)
    Dim j As Long
    For j = 1 To lastCol
        If Cells(2, j).Value Like "*/#/*" Or Cells(2, j).Value Like "#/*/*" Then
            Columns(j).NumberFormat = "mm/dd/yyyy"
        End If
    Next j
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub