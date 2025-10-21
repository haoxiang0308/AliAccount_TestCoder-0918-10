Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set headers formatting
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Format any numbers in the sheet
    With Cells
        .NumberFormat = "General"
    End With
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format date columns if any are detected
    Dim cell As Range
    For Each cell In UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub