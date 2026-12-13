"""Exact constrained second variations at the five reference patches.

Python 3, standard library. Vectors (x,y) represent physical (x,sqrt(3)y).
The scalar on each edge is its normal integral divided by sqrt(3).
We work with sqrt(3) times the index form, using lambda=9/5 < pi/sqrt(3)
to obtain a rational LOWER bound. The deformed pressures are not sampled.
"""
from fractions import Fraction as F

LAMBDA = F(9,5)
Z = [(F(i,2),F(j,2)) for i,j in [(2,0),(1,1),(-1,1),(-2,0),(-1,-1),(1,-1)]]
zero = (F(0), F(0))
def add(p,q): return (p[0]+q[0], p[1]+q[1])
def sub(p,q): return (p[0]-q[0], p[1]-q[1])
def mul(c,p): return (c*p[0],c*p[1])
def dot(p,q): return p[0]*q[0]+3*p[1]*q[1]
def cross(p,q): return p[0]*q[1]-p[1]*q[0]

# Linear forms are dictionaries from variable numbers to rational coefficients.
def lin(*pairs):
    f = {}
    for c,L in pairs:
        for i,x in L.items():
            f[i] = f.get(i,0) + c*x
    return {i:x for i,x in f.items() if x}
def prod(M,c,A,B):
    # Add c A B to the quadratic form represented by the symmetric matrix M.
    for i,x in A.items():
        for j,y in B.items():
            val = F(c,2)*x*y
            M[i][j] += val
            M[j][i] += val

def check(S):
    cen = {**dict(enumerate(Z)),6:zero}
    edge = []
    def nxt(j): return (j+1)%6
    X = [add(Z[j],Z[nxt(j)]) for j in range(6)]
    I = [mul(F(1,3),x) for x in X]
    T = [mul(F(2,3),X[j]) if j in S else X[j] for j in range(6)]
    L = [mul(2,Z[j]) if j in S else X[j] for j in range(6)]
    R = [mul(2,Z[nxt(j)]) if j in S else X[j] for j in range(6)]
    # Edges (start,end,left,right,k) with k=turn in units pi/3, -1 = exterior.
    for j in range(6):
        edge += [(I[j-1],I[j],6,j,0), (T[j],I[j],j,nxt(j),0),
                 (R[j-1],L[j],j,-1,2-(j in S)-((j-1)%6 in S))]
        if j in S:
            a = len(cen)
            cen[a] = X[j]
            edge += [(L[j],T[j],j,a,0), (T[j],R[j],nxt(j),a,0),
                     (L[j],R[j],a,-1,3)]

    n = len(cen)
    vs = sorted(set(v for e in edge for v in e[:2]))
    assert len(vs)==2*n-2 and len(edge)==3*n-3
    d = 2*len(vs)+len(edge)
    H = [[F(0)]*d for _ in range(d)]
    area = [{} for _ in range(n)]
    def unw(v,g):
        # Normal and tangential/√3 values of the velocity at vertex v.
        a = 2*vs.index(v)
        return {a:g[0],a+1:3*g[1]}, {a:-g[1],a+1:g[0]}
    for idx,(u,v,i,j,k) in enumerate(edge):
        m = {2*len(vs)+idx:F(1)}
        area[i] = lin((1,area[i]),(1,m))
        if j>=0: area[j] = lin((1,area[j]),(-1,m))
        if k==0:
            assert j>=0
            g = sub(cen[j],cen[i])
            assert dot(g,g)==1 and dot(g,sub(v,u))==0
            assert dot(g,sub(u,cen[i]))==F(1,2)
            length = cross(g,sub(v,u))   # physical length / sqrt(3)
            assert length in [F(1,3),F(2,3)]
            U,_ = unw(u,g)
            V,_ = unw(v,g)
            diff = lin((1,U),(-1,V))
            loss = lin((1,m),(-length/2,U),(-length/2,V))
            prod(H,1/length,diff,diff)
            prod(H,4/length**3,loss,loss)
        else:
            assert j==-1 and k in (1,2,3)
            g,h = sub(u,cen[i]),sub(v,cen[i])
            assert dot(g,g)==dot(h,h)==1
            assert dot(g,h)==[None,F(1,2),F(-1,2),-1][k]
            assert cross(g,h)==(F(1,2) if k<3 else 0)
            U,Utan = unw(u,g)
            V,Vtan = unw(v,h)
            prod(H,3,U,Utan)
            prod(H,-3,V,Vtan)
            s = lin((1,U),(1,V))
            if k==3:
                prod(H,3*LAMBDA/4,s,s)
                prod(H,-3,m,s)
            else:
                sign = 1 if k==1 else -1
                prod(H,sign,U,U)
                prod(H,sign,V,V)
                prod(H,-4,U,V)
                t = F(1,3) if k==1 else F(1)
                loss = lin((1,m),(-t,s))
                prod(H,3/(2*t-k*LAMBDA/3),loss,loss)

    # Eliminate an area variable using each constraint. The substitutes may
    # involve only surviving variables, by the previous elimination steps.
    active = set(range(d))
    for r,f in enumerate(area):
        assert f
        i = max(f)
        a = {j:-x/f[i] for j,x in f.items() if j!=i}
        active.remove(i)
        assert set(a)<=active
        for l in range(r+1,n):
            coeff = area[l].pop(i,F(0))
            area[l] = lin((1,area[l]),(coeff,a))
        B = {j:H[i][j] for j in active if H[i][j]}
        prod(H,2,a,B)
        prod(H,H[i][i],a,a)
    assert len(active)==d-n

    # Symmetric Schur elimination. Each pivot is exactly positive.
    piv = 0
    while True:
        assert all(H[i][i]>=0 for i in active), (S,piv,"negative")
        candidates = [i for i in active if H[i][i]>0]
        if not candidates: break
        i = min(candidates)
        active.remove(i)
        B = {j:H[i][j] for j in active if H[i][j]}
        prod(H,-1/H[i][i],B,B)
        piv += 1
    assert len(active)==3 and all(H[i][j]==0 for i in active for j in active)
    print(f"n={n} ears={tuple(sorted(S))}: data {d}, constraints {n}, positive {piv}, null {len(active)}")
for subset in (set(),{0},{0,2},{0,3},{0,2,4}):
    check(subset)
