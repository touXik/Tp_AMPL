# ============================================================
# PARTIE I – Modele a temps discret
# Critere   : Minimisation du retard maximal
# Fichier   : I_2b_retard_max.mod
# ============================================================

set I; set J;
param T; param dp;
param p {I}; param d {I};

param np {i in I} := ceil(p[i] / dp);
param td {i in I} := floor(d[i] / dp);

var x {i in I, j in J, t in 1..T : t + np[i] - 1 <= T} binary;
var Tmax;   # retard maximal (en periodes, peut etre negatif = avance)

minimize retard_max: Tmax;

subject to assign {i in I}:
    sum {j in J, t in 1..T : t + np[i] - 1 <= T} x[i,j,t] = 1;

subject to no_overlap {j in J, t in 1..T}:
    sum {i in I, t2 in max(1, t - np[i] + 1)..t : t2 + np[i] - 1 <= T}
        x[i,j,t2] <= 1;

subject to def_tmax {i in I}:
    Tmax >= sum {j in J, t in 1..T : t + np[i] - 1 <= T}
                (t + np[i] - 1) * x[i,j,t]
            - td[i];
