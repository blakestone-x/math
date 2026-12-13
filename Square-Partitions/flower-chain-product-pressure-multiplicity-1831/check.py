"""Exact constrained second variations at the individual star modules.

Python 3, standard library. Vectors (x,y) represent physical (sqrt(3)x,y).
The scalar on each edge is its normal integral divided by sqrt(3).
We work with sqrt(3) times the index form, using lambda=9/5 < pi/sqrt(3)
to obtain a rational LOWER bound. The deformed pressures are not sampled.
"""
from fractions import Fraction as F

LAMBDA = F(9,5)
Z = [(F(i,2),F(j,2)) for i,j in [(1,-1),(1,1),(0,2),(-1,1),(-1,-1),(0,-2)]]
zero = (F(0), F(0))
def add(p,q): return (p[0]+q[0], p[1]+q[1])
def sub(p,q): return (p[0]-q[0], p[1]-q[1])
def mul(c,p): return (c*p[0],c*p[1])
def dot(p,q): return 3*p[0]*q[0]+p[1]*q[1]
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



def check(cuts):
    X = [add(Z[i],Z[(i+1)%6]) for i in range(6)]
    I = [mul(F(1,3),x) for x in X]
    for i in cuts:
        X[i] = mul(F(1,2),X[i])
    V = I+X
    # Six central vertices then six spoke endpoints. Horizontal velocities
    # at cut midpoints will not occur in the form.
    d = 36
    H = [[F(0)]*d for _ in range(d)]
    def var(i): return {i:F(1)}
    def a(i): return var(3*i)
    def b(i): return var(3*i+1)
    def q(i): return var(3*i+2)
    def mu(i,j): return lin((1,q(j)),(-1,q(i)))
    def unw(i,g):
        return lin((3*g[0],a(i)),(g[1],b(i))),lin((-g[1],a(i)),(g[0],b(i)))
    def segment(i,j,g):
        assert dot(g,g)==1 and dot(g,sub(V[j],V[i]))==0
        length = cross(g,sub(V[j],V[i]))
        assert length in (F(1,6),F(1,3),F(2,3))
        U,_ = unw(i,g)
        W,_ = unw(j,g)
        diff = lin((1,U),(-1,W))
        loss = lin((1,mu(i,j)),(-length/2,U),(-length/2,W))
        prod(H,1/length,diff,diff)
        prod(H,4/length**3,loss,loss)
    def arc(i,j,g):
        g1,g2 = sub(V[i],g),sub(V[j],g)
        assert dot(g1,g1)==dot(g2,g2)==1
        assert dot(g1,g2)==F(-1,2) and cross(g1,g2)==F(1,2)
        U,S = unw(i,g1)
        W,T = unw(j,g2)
        prod(H,3,U,S)
        prod(H,-3,W,T)
        prod(H,-1,U,U)
        prod(H,-1,W,W)
        prod(H,-4,U,W)
        loss = lin((1,mu(i,j)),(-1,U),(-1,W))
        prod(H,3/(2-2*LAMBDA/3),loss,loss)
    for j in range(6):
        k = (j-1)%6
        segment(k,j,Z[j])
        segment(6+j,j,sub(Z[(j+1)%6],Z[j]))
        if j not in cuts and k not in cuts:
            arc(6+k,6+j,Z[j])
    active = set(range(d))
    for j in cuts:
        active.remove(3*(6+j))
        if j==0:
            T,C,B,sgn = 7,6,11,F(1)
        else:
            T,C,B,sgn = 8,9,10,F(-1)
        prod(H,3*sgn,b(T),a(T))
        prod(H,-3*sgn,b(B),a(B))
        prod(H,-2*sgn,lin((1,q(T)),(-1,q(B))),lin((1,b(T)),(-1,b(B))))
        prod(H,F(-4,3)*sgn,lin((1,q(T)),(1,q(B)),(-2,q(C))),
                   lin((1,b(T)),(1,b(B)),(-2,b(C))))
    n=len(active)
    # Rigid traces and the additive gauge. At a cut midpoint the
    # horizontal velocity is not a datum. w is angular rate / sqrt(3).
    for k in range(4):
        aa,bb,w,d0 = [F(int(i==k)) for i in range(4)]
        R = []
        for x,y in V:
            R.extend([aa-w*y,bb+3*w*x,d0+aa*y-bb*x-w*(3*x*x+y*y)/2])
        assert all(sum(H[i][j]*R[j] for j in active)==0 for i in active)
    piv=0
    while True:
        assert all(H[i][i]>=0 for i in active), (cuts,piv,"negative")
        candidates = [i for i in active if H[i][i]>0]
        if not candidates: break
        i = min(candidates)
        active.remove(i)
        h = {j:H[i][j] for j in active if H[i][j]}
        prod(H,-1/H[i][i],h,h)
        piv += 1
    assert len(active)==4 and all(H[i][j]==0 for i in active for j in active)
    print(f"cut {tuple(sorted(cuts))}: data {n}, positive {piv}, null {len(active)}")
for cuts in [set(),{0},{3},{0,3}]:
    check(cuts)
