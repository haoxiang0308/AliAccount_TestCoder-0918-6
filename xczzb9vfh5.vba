Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Add borders to used range
    With ActiveSheet.UsedRange
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format any currency columns (assuming columns with "Price" or "Cost" in header)
    Dim col As Range
    For Each col In ActiveSheet.UsedRange.Columns
        If InStr(LCase(Cells(1, col.Column).Value), "price") > 0 Or _
           InStr(LCase(Cells(1, col.Column).Value), "cost") > 0 Or _
           InStr(LCase(Cells(1, col.Column).Value), "amount") > 0 Then
            Columns(col.Column).NumberFormat = "$#,##0.00"
        End If
    Next col
    
    ' Format date columns (assuming columns with "Date" in header)
    For Each col In ActiveSheet.UsedRange.Columns
        If InStr(LCase(Cells(1, col.Column).Value), "date") > 0 Then
            Columns(col.Column).NumberFormat = "mm/dd/yyyy"
        End If
    Next col
    
    MsgBox "Worksheet formatting completed!", vbInformation
End Sub