Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet with a title, headers, and basic styling.
    '

    ' Set the title in cell A1 and merge cells A1 to D1
    Range("A1:D1").Select
    Selection.Merge
    Selection.Value = "Monthly Sales Report"
    Selection.Font.Bold = True
    Selection.Font.Size = 14
    Selection.HorizontalAlignment = xlCenter

    ' Add headers to row 3
    Range("A3").Value = "Product"
    Range("B3").Value = "Q1 Sales"
    Range("C3").Value = "Q2 Sales"
    Range("D3").Value = "Total Sales"

    ' Format header row (row 3)
    Range("A3:D3").Font.Bold = True
    Range("A3:D3").Interior.Color = RGB(200, 200, 200) ' Light grey background

    ' Auto-fit columns
    Columns("A:D").AutoFit

    ' Format the total sales column (D) as Currency
    Columns("D:D").Select
    Selection.NumberFormat = "$#,##0.00"

    ' Add a basic border to the data range A3:D (assuming 10 data rows)
    Range("A3:D13").Borders.LineStyle = xlContinuous

    ' Return selection to top-left
    Range("A1").Select

End Sub