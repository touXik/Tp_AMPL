# ============================================================
# PARTIE II – Modele a temps continu – II_2b_retard_max
# CORRECTION : set ordered + ord() pour les paires
# ============================================================

set I ordered; set J;
param dp; param T;
param p {I}; param d {I};
param M := sum {i in I} p[i];

var s {I} >= 0;
var y {I, J} binary;
var z {i in I, k in I : ord(i) < ord(k)} binary;
var Tmax;
minimize retard_max: Tmax;
subject to assign {i in I}: sum {j in J} y[i,j] = 1;
subject to disj1 {i in I, k in I, j in J : ord(i) < ord(k)}:
    s[k] >= s[i]+p[i] - M*(1-z[i,k]) - M*(2-y[i,j]-y[k,j]);
subject to disj2 {i in I, k in I, j in J : ord(i) < ord(k)}:
    s[i] >= s[k]+p[k] - M*z[i,k] - M*(2-y[i,j]-y[k,j]);
subject to def_tmax {i in I}: Tmax >= s[i] + p[i] - d[i];
