Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' Format the active worksheet with various formatting options
    
    ' Format headers (Row 1)
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196)  ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns("A:Z").AutoFit
    
    ' Format data range with borders
    Dim lastRow As Long
    Dim lastCol As Long
    
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    
    With Range(Cells(1, 1), Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format alternate rows with light gray
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242)
    Next i
    
    ' Format currency columns (assuming columns D, E, F are currency)
    On Error Resume Next
    Columns("D:F").NumberFormat = "$#,##0.00"
    On Error GoTo 0
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub