"""Exact rational verification of the three-dimensional counterexample."""
from fractions import Fraction as F

C = [[F(1), F(1,100), F(3,5)],
     [F(1,100), F(1), F(4,5)],
     [F(3,5), F(4,5), F(1)]]
x = [F(1,3)] * 3
w = [F(-7), F(-10), F(17)]

def mv(M, v):
    return [sum(a*b for a,b in zip(row,v)) for row in M]

def det3(M):
    return sum(M[0][j]*(M[1][(j+1)%3]*M[2][(j+2)%3]
                      -M[1][(j+2)%3]*M[2][(j+1)%3]) for j in range(3))

assert C[0][0] == 1
assert C[0][0]*C[1][1]-C[0][1]*C[1][0] == F(9999,10000)
assert det3(C) == F(19,2000)
assert all(0 < a <= 1 for row in C for a in row)
assert sum(x) == 1 and sum(w) == 0
y,z = mv(C,x),mv(C,w)
assert y == [F(161,300), F(181,300), F(4,5)]
assert z == [F(31,10), F(353,100), F(24,5)]
q = sum(2*w[i]*z[i]/y[i] - x[i]*(z[i]/y[i])**2 for i in range(3))
assert q == F(-24133463415,849197881) < 0
print("All rational certificates pass; tangent curvature =", q)
