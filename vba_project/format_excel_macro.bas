Attribute VB_Name = "format_excel_macro"
Sub FormatExcelSheet()
'
' FormatExcelSheet Macro
' This macro formats the active Excel sheet.

'
    Cells.Select
    With Selection.Font
        .Name = "Calibri"
        .Size = 11
    End With
    Range("A1").Select
End Sub