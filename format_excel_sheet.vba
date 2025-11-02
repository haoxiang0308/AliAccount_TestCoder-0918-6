Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To 100 Step 2
        With Rows(i)
            .Interior.Color = RGB(242, 242, 242) ' Light gray
        End With
    Next i
    
    ' Add borders
    With Range("A1:Z100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format first column
    Columns("A:A").ColumnWidth = 15
    
    MsgBox "Excel sheet formatted successfully!"
End Sub