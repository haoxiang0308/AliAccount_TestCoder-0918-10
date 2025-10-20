Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set variables for the active sheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming row 1 contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the data range (assuming data starts from A1)
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Add borders to the data range
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format even rows with a light gray background for better readability
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Format number columns (assuming columns with numbers should have specific formatting)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Value, ".") > 0 Then
                ' Format as currency or number with 2 decimal places
                cell.NumberFormat = "#,##0.00"
            End If
        End If
    Next cell
    
    ' Add a title to the sheet
    ws.Range("A1").Select
    ws.Range("A1").Value = "FORMATTED DATA"
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub