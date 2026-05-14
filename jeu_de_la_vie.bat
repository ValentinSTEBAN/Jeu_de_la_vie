@echo off
setlocal EnableDelayedExpansion

set ligne[0][0]=X
set ligne[0][1]=X
set ligne[0][2]=X
set ligne[0][3]=X
set ligne[0][4]=X
set ligne[0][5]=X
set ligne[0][6]=X
set ligne[0][7]=X

set ligne[1][0]=X
set ligne[1][1]=X
set ligne[1][2]=X
set ligne[1][3]=X
set ligne[1][4]=0
set ligne[1][5]=X
set ligne[1][6]=X
set ligne[1][7]=X

set ligne[2][0]=X
set ligne[2][1]=X
set ligne[2][2]=X
set ligne[2][3]=X
set ligne[2][4]=0
set ligne[2][5]=X
set ligne[2][6]=X
set ligne[2][7]=X

set ligne[3][0]=X
set ligne[3][1]=X
set ligne[3][2]=X
set ligne[3][3]=X
set ligne[3][4]=0
set ligne[3][5]=X
set ligne[3][6]=X
set ligne[3][7]=X

set next[0][0]=X
set next[0][1]=X
set next[0][2]=X
set next[0][3]=X
set next[0][4]=X
set next[0][5]=X
set next[0][6]=X
set next[0][7]=X

set next[1][0]=X
set next[1][1]=X
set next[1][2]=X
set next[1][3]=X
set next[1][4]=X
set next[1][5]=X
set next[1][6]=X
set next[1][7]=X

set next[2][0]=X
set next[2][1]=X
set next[2][2]=X
set next[2][3]=X
set next[2][4]=X
set next[2][5]=X
set next[2][6]=X
set next[2][7]=X

set next[3][0]=X
set next[3][1]=X
set next[3][2]=X
set next[3][3]=X
set next[3][4]=X
set next[3][5]=X
set next[3][6]=X
set next[3][7]=X

echo Grille initiale :
call :affiche
echo.

set nb=0
for %%i in (0 1 2 3) do (
    set /a ligneplus1=%%i+1
    set /a lignemoin1=%%i-1
    for %%j in (0 1 2 3 4 5 6 7) do (
        set /a coloneplus1=%%j+1
        set /a colonemoin1=%%j-1
        
        if !ligneplus1! LSS 4 (
            
            call set "valeur_ligneplus=%%ligne[!ligneplus1!][%%j]%%"
            if "!valeur_ligneplus!" == "0" (
                set /a nb+=1
            )
            
            if !coloneplus1! LEQ 7 (
                call set "valeur_colone_ligneplus=%%ligne[!ligneplus1!][!coloneplus1!]%%"

                if "!valeur_colone_ligneplus!" == "0" (
                    set /a nb+=1
                )
            )

            if !colonemoin1! GEQ 0 (
                call set "valeur_ligneplus_colonemoin=%%ligne[!ligneplus1!][!colonemoin1!]%%"

                if "!valeur_ligneplus_colonemoin!" == "0" (
                    set /a nb+=1
                )
            )
        )
    
        
        if !lignemoin1! GEQ 0 (
            call set "valeur_lignemoin=%%ligne[!lignemoin1!][%%j]%%"

            if "!valeur_lignemoin!" == "0" (
                set /a nb+=1
            )
            
            if !coloneplus1! LEQ 7 (
                call set "valeur_lignemoin_coloneplus=%%ligne[!lignemoin1!][!coloneplus1!]%%"

                if "!valeur_lignemoin_coloneplus!" == "0" (
                    set /a nb+=1
                )
            )

            if !colonemoin1! GEQ 0 (
                call set "valeur_lignemoin_colonemoin=%%ligne[!lignemoin1!][!colonemoin1!]%%"

                if "!valeur_lignemoin_colonemoin!" == "0" (
                    set /a nb+=1
                )
            )
        )

        if !coloneplus1! LEQ 7 (
            call set "valeur_coloneplus=%%ligne[%%i][!coloneplus1!]%%"

            if "!valeur_coloneplus!" == "0" (
                set /a nb+=1
            )
        )
        if !colonemoin1! GEQ 0 (
            call set "valeur_colonemoin=%%ligne[%%i][!colonemoin1!]%%"

            if "!valeur_colonemoin!" == "0" (
                set /a nb+=1
            )
        )

        if "!ligne[%%i][%%j]!" == "0" (
            if !nb! LSS 2 (
                set next[%%i][%%j]=X
            ) else if !nb! GTR 3 (
                set next[%%i][%%j]=X
            ) else (
                set next[%%i][%%j]=0
            )
        ) else (
            if !nb! EQU 3 (
                set next[%%i][%%j]=0
            ) else (
                set next[%%i][%%j]=X
            )
        )

        set /a nb=0
    )
)

echo Grille apres 1 iteration :
for %%i in (0 1 2 3) do (
    for %%j in (0 1 2 3 4 5 6 7) do (
        <nul set /p=!next[%%i][%%j]!
    )
    echo.
)
pause


:affiche
for %%i in (0 1 2 3) do (
    for %%j in (0 1 2 3 4 5 6 7) do (
        <nul set /p=!ligne[%%i][%%j]!
    )
    echo.
)
exit /b