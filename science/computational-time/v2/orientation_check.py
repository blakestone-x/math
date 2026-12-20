"""Deterministic finite checks of the argument in orientations.md. Python 3.10+."""
from math import sin, cos, pi
from itertools import product
import numpy as np

def tensor(factors):
    p = np.ones((1, 1))
    for f in factors:
        p = np.kron(p, f)
    return p

# Local coefficient order I, X, Y, Z. Unit input +x and fixed axis z.
def matrices():
    A = np.zeros((4, 4), dtype=int)
    A[2, 1], A[1, 2] = 1, -1
    B = np.zeros_like(A)
    B[0, 3] = B[3, 0] = 1
    return A, B

def apply_quarter(x, a, good):
    # Orthogonal sectors let us exponentiate a wrong-sign generator exactly:
    # identity on even A sectors, generator on odd A sectors.
    out = np.zeros_like(x)
    A, B = matrices()
    r = len(a)
    for mask in range(1<<r):
        k = mask.bit_count()
        seq = [A if (mask>>j)&1 else B for j in range(r)]
        if k%2:
            sign = (-1)**((k-1)//2)
            if k==r and not good: sign = -sign
            v = tensor(f@w[:,None] for f,w in zip(seq,a)).ravel()
        else:
            sign = 1
            v = tensor((f.T@f@w)[:,None] for f,w in zip(seq,a)).ravel()
        out += sign*v
    return out

def signs(r):
    theta = [-pi/(2*r)]*r if r%4==3 else [pi/4]+[-3*pi/(4*(r-1))]*(r-1)
    vals = [np.array([1.,1.,0.,0.]) for _ in theta]
    test = tensor(np.array([[1.,0.,sin(t),cos(t)]]) for t in theta).ravel()
    e = np.zeros_like(test)
    p = float(test @ apply_quarter(e, vals, True))
    q = float(test @ apply_quarter(e, vals, False))
    assert abs(p)<1e-12 and q < -1e-10
    print(f'Order {r}, scaled probability, correct {p:.5g}, reversed {q:.8g}')

def product_frames(r):
    # Compare the expanded coefficients with left/right matrix multiplication.
    A, B = matrices()
    count = 0
    for ss in product((1,-1), repeat=r):
        x = np.zeros((4**r,4**r))
        for t in product((0,1),repeat=r):
            if sum(t)%2==0: continue
            coeff = (-1)**((sum(t)-1)//2)
            x += coeff*tensor(s*A if b else B for s,b in zip(ss,t))
        left = tensor(B+1j*s*A for s in ss)
        right = tensor(B-1j*s*A for s in ss)
        assert np.array_equal(x,(left-right)/(2j))
        count += 1
    return count

if __name__=='__main__':
    if not __debug__: raise SystemExit('Enable Python assertions.')
    print('Coefficient cases:',sum(product_frames(r) for r in range(1,5)))
    for r in (3,5,7): signs(r)
