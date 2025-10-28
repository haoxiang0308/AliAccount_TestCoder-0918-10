' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Format currency columns (assuming columns with "Price", "Cost", "Amount" in header)
    Dim j As Long
    For j = 1 To ws.UsedRange.Columns.Count
        If InStr(UCase(ws.Cells(1, j).Value), "PRICE") > 0 Or _
           InStr(UCase(ws.Cells(1, j).Value), "COST") > 0 Or _
           InStr(UCase(ws.Cells(1, j).Value), "AMOUNT") > 0 Or _
           InStr(UCase(ws.Cells(1, j).Value), "TOTAL") > 0 Then
            ws.Columns(j).NumberFormat = "$#,##0.00"
        End If
    Next j
    
    ' Adjust row heights for better readability
    ws.Rows.RowHeight = 18
    
    MsgBox "Excel sheet formatted successfully!", vbInformation
End Sub

' Optional: Subroutine to run the formatting automatically when the workbook opens
Sub Auto_Open()
    FormatExcelSheet
End Sub