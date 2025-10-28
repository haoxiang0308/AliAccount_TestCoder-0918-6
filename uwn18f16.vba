' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternating rows
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Add borders
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format date columns (if any) - assuming common date column headers
    Dim cell As Range
    For Each cell In ws.Rows(1).UsedRange
        Select Case LCase(Trim(cell.Value))
            Case "date", "start date", "end date", "created date", "modified date"
                ws.Columns(cell.Column).NumberFormat = "mm/dd/yyyy"
        End Select
    Next cell
    
    MsgBox "Formatting completed successfully!", vbInformation, "Format Complete"
End Sub

' Optional: Sub to run the formatting automatically when sheet is activated
Private Sub Worksheet_Activate()
    ' Uncomment the next line if you want formatting to apply automatically
    ' Call FormatExcelSheet
End Sub