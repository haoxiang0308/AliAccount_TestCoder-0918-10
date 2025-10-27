' VBA function to calculate sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range and returns the sum of all cells in that range
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative version that sums multiple ranges
Function SumMultipleRanges(ParamArray ranges() As Variant) As Double
    Dim total As Double
    Dim i As Integer
    
    total = 0
    
    For i = LBound(ranges) To UBound(ranges)
        If TypeName(ranges(i)) = "Range" Then
            total = total + Application.WorksheetFunction.Sum(ranges(i))
        End If
    Next i
    
    SumMultipleRanges = total
End Function