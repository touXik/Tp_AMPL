# ============================================================
# PARTIE I – Modele a temps discret
# Critere   : Minimisation du nombre d'operations en retard
# Fichier   : I_2a_nb_retard.mod
# ============================================================

set I; set J;
param T; param dp;
param p {I}; param d {I};

param np {i in I} := ceil(p[i] / dp);
param td {i in I} := floor(d[i] / dp);

var x {i in I, j in J, t in 1..T : t + np[i] - 1 <= T} binary;
var U {I} binary;   # U[i] = 1 si operation i se termine apres deadline

minimize nb_retard: sum {i in I} U[i];

subject to assign {i in I}:
    sum {j in J, t in 1..T : t + np[i] - 1 <= T} x[i,j,t] = 1;

subject to no_overlap {j in J, t in 1..T}:
    sum {i in I, t2 in max(1, t - np[i] + 1)..t : t2 + np[i] - 1 <= T}
        x[i,j,t2] <= 1;

# Si U[i]=0 la fin doit etre avant la deadline (en periodes)
# Big-M = T
subject to retard_def {i in I}:
    sum {j in J, t in 1..T : t + np[i] - 1 <= T}
        (t + np[i] - 1) * x[i,j,t]
    <= td[i] + T * U[i];
