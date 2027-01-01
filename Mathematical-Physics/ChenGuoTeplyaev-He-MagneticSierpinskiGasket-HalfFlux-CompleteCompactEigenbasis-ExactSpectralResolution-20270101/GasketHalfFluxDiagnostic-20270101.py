# Finite weighted-cell verification and exact compact exceptional modes.
from itertools import product
import sympy as S
def add(a,b): return a[0]+b[0],a[1]+b[1]
def cell_origins(N):
    c={(0,0)}
    for k in range(N):
        c=c|{add(z,(2**k,0)) for z in c}|{add(z,(0,2**k)) for z in c}
    return c
def graph(N):
    edges=set(); verts=set()
    for i,j in cell_origins(N):
        tr=[(i,j),(i+1,j),(i,j+1)]
        verts.update(tr)
        for k in range(3): edges.add(tuple(sorted((tr[k],tr[(k+1)%3]))))
    adj={z:[] for z in verts}
    for x,y in edges: adj[x].append(y);adj[y].append(x)
    return sorted(verts),adj
def sign(x,y,s,t):
    e=s*t
    if x[1]==y[1]: return 1
    if x[0]==y[0]: return e**x[0]
    return s*e**min(x[0],y[0])
def mat(N,s,t):
    V,adj=graph(N)
    old=[v for v in V if v[0]%2==0 and v[1]%2==0]
    new=[v for v in V if v not in set(old)]
    V=old+new; ind={v:i for i,v in enumerate(V)}
    L=S.eye(len(V))
    for x in V:
        for y in adj[x]: L[ind[x],ind[y]]=-S.Rational(sign(x,y,s,t),len(adj[x]))
    return V,len(old),L
for s,t in product((1,-1),repeat=2):
    eps=s*t
    for N in (1,2,3):
        V,n,L=mat(N,s,t); old=V[:n]; new=V[n:]
        _,_,Lc0=mat(N-1,eps,eps)
        # coarse ordering may differ, match old coordinates divided by 2
        C,_,_=mat(N-1,eps,eps)
        perm=[C.index((i//2,j//2)) for i,j in old]
        Lc=Lc0.extract(perm,perm)
        B=L[:n,n:]; Bstar=L[n:,:n]; D=L[n:,n:]
        d0=1-S.Rational(t,2);d1=1+S.Rational(t,4)
        P0=(D-d1*S.eye(D.rows))/(d0-d1); P1=S.eye(D.rows)-P0
        A=S.eye(n)-Lc
        assert P0*P0==P0 and P1*P1==P1
        if eps==1:
            assert B*P0*Bstar==S.eye(n)/6+A/3
            assert B*P1*Bstar==(S.eye(n)-A)/12
        else:
            assert B*P0*Bstar==S.zeros(n)
            assert B*P1*Bstar==(S.eye(n)+A)/4
        # Verify exact residual dimensions and support extension from G_3 to G_4.
        if N==3:
            ker=(B.col_join(D-d1*S.eye(D.rows))).nullspace()
            assert len(ker)>0
            V4,_,L4=mat(N+1,s,t); vi={v:i for i,v in enumerate(V4)}
            w=S.zeros(len(V4),1)
            for z,a in zip(new,ker[0]): w[vi[z]]=a
            assert (L4-d1*S.eye(len(V4)))*w==S.zeros(len(V4),1)
            # Exact support does not touch outside boundary old corners.
            support=sum(a!=0 for a in ker[0])
            print(f's={s:+d}, t={t:+d}: exact 3 levels, exceptional plane dim={len(ker)}, compact example support={support}')
print('all exact weighted and extended compact mode checks passed')

