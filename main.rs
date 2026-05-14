type Plateau = Vec<Vec<char>>;

fn affiche(plateau: &Plateau) {
    for row in plateau {
        for val in row {
            print!("{} ", val);
        }
        println!();
    }
}

fn chang(coordo: &Vec<[usize; 2]>, plateau: &mut Plateau) {
    plateau[coordo[0][0]][coordo[0][1]] = 'O';
}

fn play(plateau: &Plateau) -> Plateau {
    let mut nb = 0;
    let mut plateau2 = plateau.clone();
    for ligne in 0..plateau.len() {
        for colone in 0..plateau[ligne].len() {
            if plateau[ligne][colone] == 'O' {
                if ligne+1 < plateau.len() && plateau[ligne+1][colone] == 'O' {
                    nb += 1;
                }
                if ligne > 0 && plateau[ligne-1][colone] == 'O' {
                    nb += 1;
                }
                if colone+1 < plateau[ligne].len() && plateau[ligne][colone+1] == 'O' {
                    nb += 1;
                }
                if colone > 0 && plateau[ligne][colone-1] == 'O' {
                    nb += 1;
                }
                if ligne+1 < plateau.len() && colone+1 < plateau[ligne].len() && plateau[ligne+1][colone+1] == 'O' {
                    nb += 1;
                }
                if ligne+1 < plateau.len() && colone > 0 && plateau[ligne+1][colone-1] == 'O' {
                    nb += 1;
                }
                if ligne > 0 && colone+1 < plateau[ligne].len() && plateau[ligne-1][colone+1] == 'O' {
                    nb += 1;
                }
                if ligne > 0 && colone > 0 && plateau[ligne-1][colone-1] == 'O' {
                    nb += 1;
                }
                if nb < 2 || nb > 3 {
                    plateau2[ligne][colone] = 'X';
                }
            } 
            else {
                if ligne+1 < plateau.len() && plateau[ligne+1][colone] == 'O' {
                    nb += 1;
                }
                if ligne > 0 && plateau[ligne-1][colone] == 'O' {
                    nb += 1;
                }
                if colone+1 < plateau[ligne].len() && plateau[ligne][colone+1] == 'O' {
                    nb += 1;
                }
                if colone > 0 && plateau[ligne][colone-1] == 'O' {
                    nb += 1;
                }
                if ligne+1 < plateau.len() && colone+1 < plateau[ligne].len() && plateau[ligne+1][colone+1] == 'O' {
                    nb += 1;
                }
                if ligne+1 < plateau.len() && colone > 0 && plateau[ligne+1][colone-1] == 'O' {
                    nb += 1;
                }
                if ligne > 0 && colone+1 < plateau[ligne].len() && plateau[ligne-1][colone+1] == 'O' {
                    nb += 1;
                }
                if ligne > 0 && colone > 0 && plateau[ligne-1][colone-1] == 'O' {
                    nb += 1;
                }
                if nb == 3 {
                    plateau2[ligne][colone] = 'O';
                }
            }
            nb = 0;
        }
    }
    plateau2
}

fn main() {

    let mut plateau: Plateau = vec![
        vec!['X', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X'],
        vec!['X', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X'],
        vec!['X', 'X', 'X', 'X', 'X', 'O', 'X', 'X', 'X', 'X'],
        vec!['X', 'X', 'X', 'X', 'X', 'O', 'X', 'X', 'X', 'X'],
        vec!['X', 'X', 'X', 'X', 'X', 'O', 'X', 'X', 'X', 'X'],
        vec!['X', 'O', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X'],
        vec!['X', 'O', 'O', 'X', 'X', 'X', 'X', 'X', 'X', 'X'],
        vec!['X', 'O', 'O', 'X', 'X', 'X', 'X', 'X', 'X', 'X'],
        vec!['X', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X'],
        vec!['X', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X', 'X'],
    ];

    let coordo = vec![[0usize, 0usize]];

    //println!("Hello world!");
    chang(&coordo, &mut plateau);
    affiche(&plateau);
    plateau = play(&plateau);
    println!("suivant : ");
    affiche(&plateau);
}
