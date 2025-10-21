' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set the worksheet to work with (current active sheet)
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (this example assumes column C might be dates)
    On Error Resume Next
    ws.Columns("C:C").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Format currency columns if any (this example assumes column D might be currency)
    On Error Resume Next
    ws.Columns("D:D").NumberFormat = "$#,##0.00"
    On Error GoTo 0
    
    ' Set row height for better readability
    ws.Rows.RowHeight = 18
    
    ' Freeze the top row
    ws.Rows("2:2").Select
    ActiveWindow.FreezePanes = True
    
    ' Format alternate rows (zebra striping)
    Dim lastRow As Long
    Dim i As Long
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation, "Format Complete"
End Sub

' Optional: A subroutine to run the formatting automatically when opening
Sub Auto_Open()
    FormatExcelSheet
End Sub