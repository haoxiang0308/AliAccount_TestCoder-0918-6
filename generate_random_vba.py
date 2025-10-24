import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    # Generate a random string for the filename
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"format_macro_{random_string}_{timestamp}.vba"
    return filename

def create_vba_file():
    # VBA macro content
    vba_content = """' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 146)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders
    With Range("A1:Z100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To 100 Step 2
        Rows(i).Interior.Color = RGB(240, 240, 240)
    Next i
    
    ' Format date columns if they exist
    Dim dateCols As Range
    On Error Resume Next
    Set dateCols = Range("A:Z").SpecialCells(xlCellTypeConstants, xlNumbers)
    On Error GoTo 0
    
    ' Format currency columns if they exist
    Dim currencyCols As Range
    On Error Resume Next
    Set currencyCols = Range("A:Z").SpecialCells(xlCellTypeConstants, xlNumbers)
    On Error GoTo 0
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub"""

    # Generate random filename
    random_filename = generate_random_vba_filename()
    filepath = f"/workspace/{random_filename}"
    
    # Write the VBA content to the file
    with open(filepath, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    create_vba_file()