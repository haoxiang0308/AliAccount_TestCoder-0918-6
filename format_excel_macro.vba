Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' Format Excel Sheet Macro
    ' This macro formats the active worksheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format numbers in the sheet
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Value, ".") > 0 Then
                ' Format as currency if it looks like a price
                If cell.Value > 0 And cell.Value < 1000000 Then
                    cell.NumberFormat = "$#,##0.00"
                End If
            Else
                ' Format as number
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub