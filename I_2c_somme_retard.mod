# ============================================================
# PARTIE I – Modele a temps discret
# Critere   : Minimisation de la somme des retards
# Fichier   : I_2c_somme_retard.mod
# ============================================================

set I; set J;
param T; param dp;
param p {I}; param d {I};

param np {i in I} := ceil(p[i] / dp);
param td {i in I} := floor(d[i] / dp);

var x {i in I, j in J, t in 1..T : t + np[i] - 1 <= T} binary;
var tard {I} >= 0;   # tard[i] = max(0, fin[i] - deadline[i]) en periodes

minimize somme_retards: sum {i in I} tard[i];

subject to assign {i in I}:
    sum {j in J, t in 1..T : t + np[i] - 1 <= T} x[i,j,t] = 1;

subject to no_overlap {j in J, t in 1..T}:
    sum {i in I, t2 in max(1, t - np[i] + 1)..t : t2 + np[i] - 1 <= T}
        x[i,j,t2] <= 1;

subject to def_tard {i in I}:
    tard[i] >= sum {j in J, t in 1..T : t + np[i] - 1 <= T}
                   (t + np[i] - 1) * x[i,j,t]
               - td[i];
