Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set variables for the active worksheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (A) if it exists
    If ws.UsedRange.Columns.Count >= 1 Then
        With ws.Columns(1)
            .ColumnWidth = 20
            .HorizontalAlignment = xlLeft
        End With
    End If
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format even rows with a light gray background for better readability
    Dim i As Long
    Dim lastRow As Long
    lastRow = ws.UsedRange.Rows.Count + ws.UsedRange.Row - 1
    
    For i = 2 To lastRow ' Start from row 2 to skip headers
        If i Mod 2 = 0 Then ' Even rows
            ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
        End If
    Next i
    
    ' Format numbers in the used range
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Format numbers with 2 decimal places if they're not dates
            If Not IsDate(cell.Value) Then
                cell.NumberFormat = "#,##0.00"
            End If
        End If
    Next cell
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub