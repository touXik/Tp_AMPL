# ============================================================
# PARTIE II – Modele a temps continu
# Critere   : Minimisation du makespan
# Fichier   : II_1_makespan.mod
# CORRECTION : set ordinal pour les paires (i,k)
# ============================================================

set I ordered;   # "ordered" permet d'utiliser ord() pour l'ordre
set J;
param dp; param T;
param p {I};
param d {I};

param M := sum {i in I} p[i];

var s  {I} >= 0;
var y  {I, J} binary;
# Paires (i,k) avec i avant k dans l'ordre du set
var z  {i in I, k in I : ord(i) < ord(k)} binary;
var Cmax >= 0;

minimize makespan: Cmax;

subject to assign {i in I}:
    sum {j in J} y[i,j] = 1;

subject to disj1 {i in I, k in I, j in J : ord(i) < ord(k)}:
    s[k] >= s[i] + p[i]
            - M * (1 - z[i,k])
            - M * (2 - y[i,j] - y[k,j]);

subject to disj2 {i in I, k in I, j in J : ord(i) < ord(k)}:
    s[i] >= s[k] + p[k]
            - M * z[i,k]
            - M * (2 - y[i,j] - y[k,j]);

subject to def_cmax {i in I}:
    Cmax >= s[i] + p[i];
