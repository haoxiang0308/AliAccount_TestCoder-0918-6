' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:E1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:E").AutoFit
    
    ' Add borders
    With Range("A1:E100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format the first column as dates if needed
    ' Columns("A:A").NumberFormat = "mm/dd/yyyy"
    
    ' Format numeric columns with currency
    ' Range("C2:C100").NumberFormat = "$#,##0.00"
    
    ' Add alternating row colors
    Dim i As Integer
    For i = 2 To 100 Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format title row
    Range("A1").Value = "Report Title"
    Range("A1").Font.Size = 14
    Range("A1:E1").Merge
    Range("A1").HorizontalAlignment = xlCenter
    
    MsgBox "Formatting completed successfully!", vbInformation
End Sub