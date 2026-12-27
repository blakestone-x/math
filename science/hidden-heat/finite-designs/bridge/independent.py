"""Reintegrate the four rounded fields exactly in local monomial coordinates."""
from fractions import Fraction as F
from math import comb, lcm
import numpy as np

from verify import generate
from certificate import check

if not __debug__:
    raise RuntimeError("Enable Python assertions.")

p, scale = 6, 10**10
idx = range(p + 1)
# Columns are the power expansions of the Bernstein basis functions.
T = np.array([[(-1)**(i-j)*comb(p,j)*comb(p-j,i-j) if j <= i else 0
               for j in idx] for i in idx], dtype=object)
D = np.array([[j if j == i+1 else 0 for j in idx] for i in idx], dtype=object)
# Integral of t**(i+j) on [0,1], multiplied by a common denominator.
den = lcm(*range(1, 2*p+2))
H = np.array([[den//(1+i+j) for j in idx] for i in idx], dtype=object)

def square(A):
    return F(((H @ A @ H)*A).sum(), (den*scale)**2)

def edge_square(v):
    return F(v @ H @ v, den*scale**2)

def audit(x, y, U, W, after, h):
    mass = primal = dual = F(0)
    assert (x[0],x[-1],y[0],y[-1]) == (0,32,0,16)
    assert {3,4} <= set(x) and {1,10,13,14} <= set(y)
    assert all(z == 0 for z in W[-1])
    assert all(row[0] == row[-1] == 0 for row in W)
    if h is None:
        assert all(z == 0 for z in U[0])

    for i, (left, right) in enumerate(zip(x, x[1:])):
        for j, (bottom, top) in enumerate(zip(y, y[1:])):
            dx, dy = right-left, top-bottom
            assert dx > 0 and dy > 0
            X, Y = (left+right)/2, (bottom+top)/2
            k = 1
            if X < 3 and Y < 14:
                k = 200
            elif X > 4:
                k = 6 if Y < 1 else 200
            elif after and 3 < X < 4 and 10 < Y < 13:
                k = 200

            def powers(field):
                rows = field[p*j:p*j+p+1]
                C = np.array([r[p*i:p*i+p+1] for r in rows], dtype=object)
                return T @ C @ T.T

            A, B = powers(U), powers(W)
            mass += F(H[0] @ A @ H[0], den**2*scale)*dx*dy
            primal += k*(square(D @ A)*dx/dy + square(A @ D.T)*dy/dx)
            # Full polynomial for -dx*q_y, including its affine part.
            V = B @ D.T
            V[0,0] += dx*(16-bottom)*scale
            V[1,0] -= dx*dy*scale
            dual += (square(D @ B)*dx/dy + square(V)*dy/dx)/k
            if h is not None and j == 0:
                primal += h*dx*edge_square(A[0])
                dual += edge_square(V[0])/(h*dx)
    area = (x[-1]-x[0])*(y[-1]-y[0])
    return primal-2*mass+dual, (2*mass-primal)/area, dual/area

if __name__ == "__main__":
    for h in (None, 10):
        for after in (False, True):
            fields = generate(after,h)
            recomputed = audit(*fields,after,h)
            baseline = check(*fields,after,h)
            assert recomputed == baseline
            print("Monomial check passed. Gap and both mean bounds agree exactly.")
