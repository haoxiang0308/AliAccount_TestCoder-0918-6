Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with common formatting tasks
    
    ' Disable screen updating for faster execution
    Application.ScreenUpdating = False
    
    ' Get the active worksheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming row 1 contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White font
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Set minimum column width
    Dim col As Range
    For Each col In ws.UsedRange.Columns
        If col.ColumnWidth < 8 Then
            col.ColumnWidth = 8
        End If
    Next col
    
    ' Format the used range with borders
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with a light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242)
    Next i
    
    ' Format numbers to have thousand separators
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Value, ".") > 0 Then
                cell.NumberFormat = "#,##0.00"
            Else
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    ' Add filter to headers
    ws.Range("A1").AutoFilter
    
    ' Format date columns if any (assuming dates are in recognizable format)
    Dim colNum As Long
    For colNum = 1 To ws.UsedRange.Columns.Count
        For Each cell In ws.Cells(2, colNum).Resize(5, 1) ' Check first 5 data rows
            If IsDate(cell.Value) Then
                ws.Columns(colNum).NumberFormat = "mm/dd/yyyy"
                Exit For
            End If
        Next cell
    Next colNum
    
    ' Re-enable screen updating
    Application.ScreenUpdating = True
    
    ' Notify user that formatting is complete
    MsgBox "Excel sheet has been formatted successfully!", vbInformation, "Format Complete"
End Sub