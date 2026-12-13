"""Exact constrained limiting matrix for the twelve bounded faces.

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


def check(stars):
    # dual triangulation of star union
    centers = set(stars)
    ts = []
    for ctr in stars:
        ring = [add(ctr,z) for z in Z]
        centers.update(ring)
        ts.extend((ctr,ring[j-1],ring[j]) for j in range(6))
    cen = sorted(centers)
    n = len(cen)
    it = {c:i for i,c in enumerate(cen)}
    tri = [tuple(it[p] for p in t) for t in ts]
    vs = []
    adj = {}
    around = [[] for _ in cen]
    for t in tri:
        u,v,w = [cen[i] for i in t]
        idx = len(vs)
        vs.append(mul(F(1,3),add(add(u,v),w)))
        for k in range(3):
            i,j,h = t[k], t[(k+1)%3], t[(k+2)%3]
            assert (i,j) not in adj
            adj[i,j]=(idx,h)
            around[i].append(j)
    st, en = {}, {}
    edge = []
    for (i,j),(idx,h) in adj.items():
        if (j,i) in adj:
            if j>i:
                edge.append((adj[j,i][0],idx,i,j,0))
        else:
            oth = len(vs)
            vs.append(sub(add(cen[i],cen[j]),cen[h]))
            assert i not in en and j not in st
            st[j] = en[i] = oth
            edge.append((oth,idx,i,j,0))
    assert set(st)==set(en)
    for i in sorted(st):
        edge.append((st[i],en[i],i,-1,4-len(around[i])))
    assert len(vs)==2*n-2 and len(edge)==3*n-3
    d = 2*len(vs)+len(edge)
    H = [[F(0)]*d for _ in range(d)]
    area = [{} for _ in range(n)]
    def unw(v,g):
        a = 2*v
        return {a:g[0],a+1:3*g[1]}, {a:-g[1],a+1:g[0]}
    for idx,(u,v,i,j,k) in enumerate(edge):
        m = {2*len(vs)+idx:F(1)}
        area[i] = lin((1,area[i]),(1,m))
        if j>=0: area[j] = lin((1,area[j]),(-1,m))
        if j>=0:
            g = sub(cen[j],cen[i])
            assert dot(g,g)==1 and dot(g,sub(vs[v],vs[u]))==0
            assert dot(g,sub(vs[u],cen[i]))==F(1,2)
            length = cross(g,sub(vs[v],vs[u]))
            assert length in [F(1,3),F(2,3)]
            U,_ = unw(u,g)
            V,_ = unw(v,g)
            diff = lin((1,U),(-1,V))
            loss = lin((1,m),(-length/2,U),(-length/2,V))
            prod(H,1/length,diff,diff)
            prod(H,4/length**3,loss,loss)
        else:
            assert k in (0,2),k
            g,h = sub(vs[u],cen[i]),sub(vs[v],cen[i])
            assert dot(g,g)==dot(h,h)==1
            assert dot(g,h)==[1,F(1,2),F(-1,2),-1][k]
            assert cross(g,h)==(F(1,2) if k in (1,2) else 0)
            U,Utan = unw(u,g)
            V,Vtan = unw(v,h)
            prod(H,3,U,Utan)
            prod(H,-3,V,Vtan)
            s = lin((1,U),(1,V))
            if k==0:
                area.append(m)
                area.append(lin((1,U),(-1,V)))
            else:
                sign = -1
                prod(H,sign,U,U)
                prod(H,sign,V,V)
                prod(H,-4,U,V)
                t = F(1)
                loss = lin((1,m),(-t,s))
                prod(H,3/(2*t-k*LAMBDA/3),loss,loss)
    narea=len(area)
    assert (n,d,narea)==(12,77,16)
    # Restrict to the kernel by substitution of one pivot variable per row.
    active = set(range(d))
    for r,f in enumerate(area):
        assert f
        i = max(f)
        a = {j:-x/f[i] for j,x in f.items() if j!=i}
        active.remove(i)
        assert set(a)<=active
        for l in range(r+1,narea):
            coeff = area[l].pop(i,F(0))
            area[l] = lin((1,area[l]),(coeff,a))
        B = {j:H[i][j] for j in active if H[i][j]}
        prod(H,2,a,B)
        prod(H,H[i][i],a,a)
    assert len(active)==d-narea

    # Symmetric Schur elimination. Each pivot is exactly positive.
    piv = 0
    while True:
        assert all(H[i][i]>=0 for i in active), (len(stars),piv,"negative")
        candidates = [i for i in active if H[i][i]>0]
        if not candidates: break
        i = min(candidates)
        active.remove(i)
        B = {j:H[i][j] for j in active if H[i][j]}
        prod(H,-1/H[i][i],B,B)
        piv += 1
    assert piv==58 and len(active)==3 and all(H[i][j]==0 for i in active for j in active)
    print(f"n={n} stars={len(stars)}: data {d}, constraints {narea}, positive {piv}, null {len(active)}")

check([zero,add(Z[0],Z[1])])
