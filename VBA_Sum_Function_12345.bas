' VBA Function to calculate sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range and returns the sum of all numeric values in that range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range
    For Each cell In rng
        ' Check if the cell contains a number
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    ' Return the total sum
    SumCells = total
End Function

' Alternative version that can handle multiple ranges
Function SumMultipleRanges(ParamArray ranges() As Variant) As Double
    Dim i As Integer
    Dim rng As Range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each range passed to the function
    For i = 0 To UBound(ranges)
        Set rng = ranges(i)
        ' Loop through each cell in the current range
        For Each cell In rng
            ' Check if the cell contains a number
            If IsNumeric(cell.Value) Then
                total = total + cell.Value
            End If
        Next cell
    Next i
    
    ' Return the total sum
    SumMultipleRanges = total
End Function

' Subroutine to demonstrate usage
Sub TestSumFunction()
    ' Example of how to use the SumCells function
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of A1:A10 is: " & result
End Sub