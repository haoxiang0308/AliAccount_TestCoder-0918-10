import random
import string
import os
from datetime import datetime

def generate_random_vba_file():
    # VBA macro content for formatting Excel sheet
    vba_content = '''Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (first row)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray background
    Next i
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming dates might be in columns with "date" in header)
    Dim col As Integer
    For col = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(Cells(1, col).Value), "date") > 0 Then
            Columns(col).NumberFormat = "mm/dd/yyyy"
        End If
    Next col
    
    ' Adjust row heights if needed
    ws.Rows.RowHeight = 15
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub'''

    # Generate a random filename with 10 random characters
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"ExcelFormat_{random_chars}_{timestamp}.vba"
    
    # Write the VBA content to the randomly named file
    with open(filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {filename}")
    return filename

if __name__ == "__main__":
    generate_random_vba_file()