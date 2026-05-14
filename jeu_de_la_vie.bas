Dim liste(0 To 3, 0 To 7) As Integer
Dim suivant(0 To 3, 0 To 7) As String

liste(0, 0) = 1
liste(0, 1) = 1
liste(0, 2) = 1
liste(0, 3) = 1
liste(0, 4) = 1
liste(0, 5) = 1
liste(0, 6) = 1
liste(0, 7) = 1

liste(1, 0) = 1
liste(1, 1) = 1
liste(1, 2) = 1
liste(1, 3) = 1
liste(1, 4) = 1
liste(1, 5) = 0
liste(1, 6) = 1
liste(1, 7) = 1

liste(2, 0) = 1
liste(2, 1) = 1
liste(2, 2) = 1
liste(2, 3) = 1
liste(2, 4) = 1
liste(2, 5) = 0
liste(2, 6) = 1
liste(2, 7) = 1

liste(3, 0) = 1
liste(3, 1) = 1
liste(3, 2) = 1
liste(3, 3) = 1
liste(3, 4) = 1
liste(3, 5) = 0
liste(3, 6) = 1
liste(3, 7) = 1

suivant(0, 0) = "X"
suivant(0, 1) = "X"
suivant(0, 2) = "X"
suivant(0, 3) = "X"
suivant(0, 4) = "X"
suivant(0, 5) = "X"
suivant(0, 6) = "X"
suivant(0, 7) = "X"

suivant(1, 0) = "X"
suivant(1, 1) = "X"
suivant(1, 2) = "X"
suivant(1, 3) = "X"
suivant(1, 4) = "X"
suivant(1, 5) = "X"
suivant(1, 6) = "X"
suivant(1, 7) = "X"

suivant(2, 0) = "X"
suivant(2, 1) = "X"
suivant(2, 2) = "X"
suivant(2, 3) = "X"
suivant(2, 4) = "X"
suivant(2, 5) = "X"
suivant(2, 6) = "X"
suivant(2, 7) = "X"

suivant(3, 0) = "X"
suivant(3, 1) = "X"
suivant(3, 2) = "X"
suivant(3, 3) = "X"
suivant(3, 4) = "X"
suivant(3, 5) = "X"
suivant(3, 6) = "X"
suivant(3, 7) = "X"


' affiche la grille de liste
For i = 0 To 3
    For j = 0 To 7
        Print liste(i, j);
    Next j
    Print
Next i



' play
nb = 0
For i = 0 To 3
    ligneplus1 = i + 1
    lignemoin1 = i - 1
    For j = 0 To 7
        coloneplus1 = j + 1
        colonemoin1 = j - 1

        If ligneplus1 < 4 Then
            If liste(ligneplus1, j) = 0 Then nb = nb + 1
            If coloneplus1 <= 7 Then
                If liste(ligneplus1, coloneplus1) = 0 Then nb = nb + 1
            End If
            If colonemoin1 >= 0 Then
                If liste(ligneplus1, colonemoin1) = 0 Then nb = nb + 1
            End If
        End If

        If lignemoin1 >= 0 Then
            If liste(lignemoin1, j) = 0 Then nb = nb + 1
            If coloneplus1 <= 7 Then
                If liste(lignemoin1, coloneplus1) = 0 Then nb = nb + 1
            End If
            If colonemoin1 >= 0 Then
                If liste(lignemoin1, colonemoin1) = 0 Then nb = nb + 1
            End If
        End If

        If coloneplus1 <= 7 Then
            If liste(i, coloneplus1) = 0 Then nb = nb + 1
        End If
        If colonemoin1 >= 0 Then
            If liste(i, colonemoin1) = 0 Then nb = nb + 1
        End If

        If liste(i, j) = 0 Then
            If nb < 2 Or nb > 3 Then
                suivant(i, j) = "X" ' Meurt par isolement ou surpopulation
            Else
                suivant(i, j) = "O" ' Reste vivante
            End If
        Else
            If nb = 3 Then
                suivant(i, j) = "O" ' Naissance
            Else
                suivant(i, j) = "X" ' Reste morte
            End If
        End If

        nb = 0
    Next j
Next i

' affiche la grille de suivant
For i = 0 To 3
    For j = 0 To 7
        Print suivant(i, j);
    Next j
    Print
Next i



