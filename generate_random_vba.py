import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.vba"

def create_vba_macro_content():
    """Return the VBA macro content"""
    vba_content = """' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format the active worksheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 146) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Apply alternating row colors
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Range(ws.Cells(i, 1), ws.Cells(i, lastCol)).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Add borders to the data range
    ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format date columns (if any) - assuming dates might be in columns with "date" in header
    Dim j As Long
    For j = 1 To lastCol
        If InStr(LCase(ws.Cells(1, j).Value), "date") > 0 Then
            ws.Columns(j).NumberFormat = "mm/dd/yyyy"
        End If
    Next j
    
    MsgBox "Excel sheet formatted successfully!", vbInformation
End Sub"""
    return vba_content

def main():
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    
    # Get the VBA content
    vba_content = create_vba_macro_content()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")

if __name__ == "__main__":
    main()