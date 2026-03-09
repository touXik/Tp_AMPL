# ============================================================
# PARTIE I – Modele a temps discret
# Critere   : Minimisation du makespan
# Fichier   : I_1_makespan.mod
#
# Donnees   : periodes de dp=30 min, durees p[i] en minutes
#             T = nombre total de periodes de l'horizon
# ============================================================

set I;                      # ensemble des operations
set J;                      # ensemble des blocs operatoires

param T;                    # nombre de periodes (horizon)
param dp;                   # duree d'une periode en minutes (= 30)
param p {I};                # duree de chaque operation (en minutes)
param d {I};                # deadline de chaque operation (en minutes)

# Conversion : nombre de periodes necessaires pour l'operation i
param np {i in I} := ceil(p[i] / dp);

# Conversion : deadline en numero de periode
param td {i in I} := floor(d[i] / dp);

# Variable : x[i,j,t] = 1 si l'operation i commence a la periode t dans le bloc j
var x {i in I, j in J, t in 1..T : t + np[i] - 1 <= T} binary;

# Variable : makespan (en periodes)
var Cmax >= 0;

# --- Objectif ---
minimize makespan: Cmax;

# Chaque operation planifiee exactement une fois
subject to assign {i in I}:
    sum {j in J, t in 1..T : t + np[i] - 1 <= T} x[i,j,t] = 1;

# Pas de chevauchement dans un meme bloc
subject to no_overlap {j in J, t in 1..T}:
    sum {i in I, t2 in max(1, t - np[i] + 1)..t : t2 + np[i] - 1 <= T}
        x[i,j,t2] <= 1;

# Definition du makespan
subject to def_cmax {i in I, j in J, t in 1..T : t + np[i] - 1 <= T}:
    Cmax >= (t + np[i] - 1) * x[i,j,t];
