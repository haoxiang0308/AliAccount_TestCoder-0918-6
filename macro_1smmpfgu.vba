' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet ' or specify a particular worksheet
    
    ' Format headers (assuming headers are in row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (example: assuming column C might contain dates)
    On Error Resume Next
    ws.Columns("C:C").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Format numeric columns (example: assuming column D might contain numbers)
    On Error Resume Next
    ws.Columns("D:D").NumberFormat = "#,##0.00"
    On Error GoTo 0
    
    ' Set the width of specific columns if needed
    ws.Columns("A:A").ColumnWidth = 15
    ws.Columns("B:B").ColumnWidth = 20
    ws.Columns("E:E").ColumnWidth = 12
    
    ' Format the title row if needed
    ws.Range("A1").Select
    Selection.Font.Size = 14
    
    ' Add alternating row colors for better readability
    Dim rng As Range
    Dim i As Long
    
    Set rng = ws.UsedRange
    For i = 2 To rng.Rows.Count ' Start from row 2 to skip headers
        If i Mod 2 = 0 Then
            rng.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
        End If
    Next i
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub