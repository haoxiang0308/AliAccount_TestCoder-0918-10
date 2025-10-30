' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To ws.UsedRange.Rows.Count
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format the first column as date if it contains dates
    Dim cell As Range
    For Each cell In ws.Columns(1).Rows
        If IsDate(cell.Value) Then
            ws.Columns(1).NumberFormat = "mm/dd/yyyy"
            Exit For
        End If
    Next cell
    
    MsgBox "Excel sheet has been formatted successfully!"
End Sub

' Optional: Subroutine to run the formatting automatically when opening
Sub Auto_Open()
    FormatExcelSheet
End Sub