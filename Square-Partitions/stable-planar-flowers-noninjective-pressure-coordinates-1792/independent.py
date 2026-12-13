"""Independent 42-coordinate inertia check; no Fourier decomposition, no SymPy.
The artificial gamma=2 weakens the integral penalties.  Sample points only."""
from fractions import Fraction as F
from math import gcd
from functools import reduce

def inertia(mat):
    # Integer symmetric congruence elimination. If all diagonals vanish
    # but some pair has nonzero cross term, the 2-block supplies +-.
    p = m = 0
    while mat:
        n = len(mat)
        k = next((k for k in range(n) if mat[k][k]), None)
        if k is None:
            pair = next(((i,j) for i in range(n) for j in range(i) if mat[i][j]), None)
            if pair is None: break
            i,j = pair
            mat[i] = [a+b for a,b in zip(mat[i],mat[j])]
            for row in mat: row[i]+=row[j]
            k=i
        d = mat[k][k]; s = 1 if d > 0 else -1
        p += d>0; m += d<0
        r = [j for j in range(n) if j!=k]
        M = [[s*(d*mat[i][j]-mat[i][k]*mat[k][j]) for i in r] for j in r]
        g = reduce(gcd,(a for row in M for a in row),0) or 1
        mat = [[a//g for a in row] for row in M]
    return p,m,len(mat)

def at(x, fixed):
    n=35 if fixed else 42
    e = [[F(i==j) for j in range(n)] for i in range(n)]
    def add(*vs): return [sum(t) for t in zip(*vs)]
    def scale(a,v): return [a*t for t in v]
    def sub(v,w): return add(v,scale(-1,w))
    # radial A, transverse sqrt(3) B, corresponding a,b; m_s, m_i, m_o.
    A,B,a,b,ms=[e[j:j+6] for j in range(0,30,6)]
    mi=e[30:36]
    if fixed:
        mi += [scale(-1,add(*mi))]
        mo=[add(mi[j],sub(ms[j-1],ms[j])) for j in range(6)]
    else: mo=e[36:42]
    H=[[F(0) for j in range(n)] for i in range(n)]
    def sq(c,w):
        nz=[(i,u) for i,u in enumerate(w) if u]
        for i,z in nz:
            for j,t in nz:
                H[i][j]+=c*z*t
    for j in range(6):
        U=sub(A[j-1],B[j-1]); V=add(A[j],B[j])
        # scaled arc free-endpoint E, endpoint term and residual penalty
        sq(F(-3,2),add(U,V)); sq(F(3,4),U); sq(F(3,4),V)
        sq(F(3,2),A[j]); sq(F(-9,2),B[j])
        sq(F(1,2),sub(mo[j],scale(F(3,2),add(U,V))))
        U=add(a[j-1],b[j-1]); V=sub(a[j],b[j])
        sq(3/(4*x),sub(U,V))
        sq(4/x**3,sub(mi[j],scale(3*x/4,add(U,V))))
        D=1-x
        sq(3/D,sub(B[j],b[j]))
        sq(4/D**3,sub(ms[j],scale(3*D/2,add(B[j],b[j]))))
    lcm=1
    for row in H:
        for u in row:
            lcm=lcm*u.denominator//gcd(lcm,u.denominator)
    return inertia([[int(lcm*u) for u in row] for row in H])

if __name__=='__main__':
    count=0
    for x in [F(1,10**6), *(F(i,12) for i in range(1,12)),F(10**6-1,10**6)]:
        assert at(x,False)==(32,6,4)
        assert at(x,True)==(32,0,3)
        count+=1
    print(count, "real-space exact point checks; gamma=2; uncut inertia +32 −6 0x4, constrained +32 −0 0x3")
