Sub SaveVBAFunctionToFile()
    Dim fs As Object
    Dim f As Object
    Dim fileName As String
    Dim randomName As String
    Dim vbaCode As String
    
    ' Generate a random file name
    Randomize
    randomName = "VBA_Sum_Function_" & Int(Rnd() * 10000) & ".vba"
    
    ' VBA code for the sum function
    vbaCode = "' VBA function to calculate sum of cells" & vbCrLf & _
              "Function SumCells(rng As Range) As Double" & vbCrLf & _
              "    Dim cell As Range" & vbCrLf & _
              "    Dim total As Double" & vbCrLf & _
              "" & vbCrLf & _
              "    total = 0" & vbCrLf & _
              "    For Each cell In rng" & vbCrLf & _
              "        If IsNumeric(cell.Value) Then" & vbCrLf & _
              "            total = total + cell.Value" & vbCrLf & _
              "        End If" & vbCrLf & _
              "    Next cell" & vbCrLf & _
              "" & vbCrLf & _
              "    SumCells = total" & vbCrLf & _
              "End Function" & vbCrLf & vbCrLf & _
              "' Alternative version that accepts a range address as string" & vbCrLf & _
              "Function SumCellsByAddress(rangeAddress As String) As Double" & vbCrLf & _
              "    Dim rng As Range" & vbCrLf & _
              "    Dim cell As Range" & vbCrLf & _
              "    Dim total As Double" & vbCrLf & _
              "" & vbCrLf & _
              "    Set rng = Range(rangeAddress)" & vbCrLf & _
              "    total = 0" & vbCrLf & _
              "" & vbCrLf & _
              "    For Each cell In rng" & vbCrLf & _
              "        If IsNumeric(cell.Value) Then" & vbCrLf & _
              "            total = total + cell.Value" & vbCrLf & _
              "        End If" & vbCrLf & _
              "    Next cell" & vbCrLf & _
              "" & vbCrLf & _
              "    SumCellsByAddress = total" & vbCrLf & _
              "End Function"
    
    ' Create FileSystemObject to handle file operations
    Set fs = CreateObject("Scripting.FileSystemObject")
    
    ' Create and write to the file
    Set f = fs.CreateTextFile(randomName, True)
    f.Write vbaCode
    f.Close
    
    MsgBox "VBA function saved to file: " & randomName
End Sub