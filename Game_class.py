from copy import deepcopy

PLATEAU = [["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"],
           ["X", "X", "X", "X", "X", "X", "X", "X", "X", "X"]]


class jeu_de_la_vie:
    def __init__(self, changement:list[list[int]]):
        self.changement = changement
    
    def __str__(self):
        res = ""
        for p in PLATEAU:
            res += str(p)
            res += "\n"
        return res
    
    def __repr__(self):
        return str(PLATEAU)
    
    def chang(self):
        for c in self.changement :
            PLATEAU[c[0]][c[1]] = "O"
        return jeu_de_la_vie([[]])
    
    def play(self):
        global PLATEAU
        PLATEAU2 = deepcopy(PLATEAU)
        nb = 0
        for ligne in range(len(PLATEAU)):
            for colone in range(len(PLATEAU[ligne])) :
                if PLATEAU[ligne][colone] == "O":
                    if ligne+1 < len(PLATEAU) and PLATEAU[ligne+1][colone] == "O" :
                        nb += 1
                    if ligne-1 >= 0 and PLATEAU[ligne-1][colone] == "O":
                        nb += 1
                    if colone+1 < len(PLATEAU[ligne]) and PLATEAU[ligne][colone+1] == "O":
                        nb += 1
                    if colone-1 >= 0 and PLATEAU[ligne][colone-1] == "O":
                        nb += 1
                    if ligne+1 < len(PLATEAU) and colone+1 < len(PLATEAU[ligne]) and PLATEAU[ligne+1][colone+1] == "O" :
                        nb += 1
                    if ligne-1 >= 0 and colone-1 >= 0 and PLATEAU[ligne-1][colone-1] == "O" :
                        nb += 1
                    if ligne+1 < len(PLATEAU) and colone-1 >= 0 and PLATEAU[ligne+1][colone-1] == "O" :
                        nb += 1
                    if ligne-1 >= 0 and colone+1 < len(PLATEAU[ligne]) and PLATEAU[ligne-1][colone+1] == "O" :
                        nb += 1
                    if nb < 2 or nb > 3:
                        PLATEAU2[ligne][colone] = "X"
                else :
                    if ligne+1 < len(PLATEAU) and PLATEAU[ligne+1][colone] == "O" :
                        nb += 1
                    if ligne-1 >= 0 and PLATEAU[ligne-1][colone] == "O":
                        nb += 1
                    if colone+1 < len(PLATEAU[ligne]) and PLATEAU[ligne][colone+1] == "O":
                        nb += 1
                    if colone-1 >= 0 and PLATEAU[ligne][colone-1] == "O":
                        nb += 1
                    if ligne+1 < len(PLATEAU) and colone+1 < len(PLATEAU[ligne]) and PLATEAU[ligne+1][colone+1] == "O" :
                        nb += 1
                    if ligne-1 >= 0 and colone-1 >= 0 and PLATEAU[ligne-1][colone-1] == "O" :
                        nb += 1
                    if ligne+1 < len(PLATEAU) and colone-1 >= 0 and PLATEAU[ligne+1][colone-1] == "O" :
                        nb += 1
                    if ligne-1 >= 0 and colone+1 < len(PLATEAU[ligne]) and PLATEAU[ligne-1][colone+1] == "O" :
                        nb += 1
                    if nb == 3:
                        PLATEAU2[ligne][colone] = "O"
                nb = 0
        PLATEAU = PLATEAU2
        return jeu_de_la_vie([[]])
    
# jeu_de_la_vie([[0, 0],[1, 2]]).chang()
# jeu_de_la_vie([[]]).play()
