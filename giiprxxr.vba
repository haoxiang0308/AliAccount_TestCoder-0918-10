Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the data area
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Add borders to the data range
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format alternate rows with light gray background
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Range(ws.Cells(i, 1), ws.Cells(i, lastCol)).Interior.Color = RGB(240, 240, 240)
    Next i
    
    ' Format date columns (assuming dates are in column A) - if any cells look like dates
    On Error Resume Next
    ws.Columns(1).NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Add a title to the sheet
    ws.Range("A1").Select
    Application.ScreenUpdating = False
    ws.Range("A1").Activate
    Application.ScreenUpdating = True
    
    MsgBox "Excel sheet formatted successfully!", vbInformation, "Format Complete"
End Sub