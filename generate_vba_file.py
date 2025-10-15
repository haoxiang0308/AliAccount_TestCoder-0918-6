import random
import string

def generate_random_vba_file():
    # VBA function code
    vba_code = """' VBA function to calculate sum of cells
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative version that accepts a range address as string
Function SumCellsByAddress(rangeAddress As String) As Double
    Dim rng As Range
    Dim cell As Range
    Dim total As Double
    
    Set rng = Range(rangeAddress)
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCellsByAddress = total
End Function"""

    # Generate a random file name
    random_name = "VBA_Sum_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".vba"
    
    # Write the VBA code to the file
    with open(random_name, 'w') as file:
        file.write(vba_code)
    
    print(f"VBA function saved to file: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba_file()