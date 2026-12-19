"""A finite-radius bound around the certified two-probe optimum."""
from pathlib import Path
import sys
here=Path(__file__).resolve().parent
local=here.parent/'2026-12-19-local'
sys.path.insert(0,str(local))
from independent import (D, Box as B, ZERO, ONE, Jet, EDGES, read_data,
    model, crossings, seed, F, point_gain, endpoint, slope, edge_gains)
from itertools import product
if not __debug__:raise RuntimeError("Keep assertions enabled")
W,_=read_data(local if local.is_dir() else here)
W=[x+B('-1e-19','1e-19') for x in W]
K=[[B(x) for x in line.split()]for line in (here/'map.txt').read_text().splitlines()]
assert len(K)==5 and all(len(x)==5 for x in K)
def mag(v):
    return B(abs(v).h)
def norm(q):
    return sum(map(mag,q),ZERO)
def grad(a):
    return a.d[:5] if isinstance(a,Jet) else [ZERO]*5
def wide(x,r):
    return x+B(-r.h,r.h)
def setbox(r):
    global R,V,D0,D1,J0,J1,z,t
    R=r
    V=[wide(x,r*q) for x,q in zip(W,[ONE]*5+[norm(a) for a in K])]+W[10:]
    D0=model(W)
    D1=model(V)
    J0=model(seed(W,K))
    J1=model(seed(V,K))
    z,t=W[10:]
    assert V[9].l>0
def rg(x,late):
    if not late:
        return sum(slope(D1,n,x)*s for n,s in [(2,1),(3,1),(0,-1)])
    f=[F(a+b*x) for a,b,c,d in D1]
    A=[(1-h)*(-a+(B('.5')-b)*x).exp() for h,(a,b,c,d) in zip(f,D1)]
    Y=[g*(B('.5')-b+b*h) for g,h,(a,b,c,d) in zip(A,f,D1)]
    h,c,a,b=[r[2]+r[3]*x for r in D1]
    dh,dc,da,db=[r[3] for r in D1]
    p=[-b,h-a,a,b-h]
    q=[-db,dh-da,da,db-dh]
    return sum(u*v+s*r for u,v,s,r in zip(p,Y,q,A))
def mesh(a,b,step):
    a,b,step=map(D,(a,b,step))
    while a<b:
        x=B(a,min(b,a+step))
        yield x
        a=x.h
def scan():
    assert all(u[1].l>0 for u in D1)
    assert V[0].l>0 and V[9].l>0
    for n,(i,j) in enumerate(EDGES):
        a,b,c,d=D1[i]
        e,f,g,h=D1[j]
        s=(b-f)*(d-h)
        u,v=crossings(D1,n)
        if n in (2,3):
            assert s.h<0 and u.h<0 and v.h<0
        elif n==0:
            assert a is e and s.l>0 and v.l>D('20.3') and v.h<26
        else:
            assert s.l>0 and u.l>D('.24') and u.h<v.l and v.h<D('13.6')
    count=0
    for a,b,step,win in [('0','.13','.002',0),('.24','1','.002',1),
                           (1,'13.6','.01',1),('20.3','26','.01',0)]:
        for x in mesh(a,b,step):
            g=edge_gains(D1,x)
            score=[g[i].pos()+g[j].pos() for i,j in [(2,3),(0,5),(1,4)]]
            assert score[win].l>max(v.h for j,v in enumerate(score) if j!=win),(x,score)
            count+=1
    print("Dominance cells",count)
def unit(j):
    return [ONE if m==j else ZERO for m in range(5)]
def rank(k,u):
    return [[k*p*q for q in u] for p in u]
def add(A,C):
    for j in range(5):
        for k in range(5):
            A[j][k]+=C[j][k]
def empty():
    return rank(ZERO,unit(0))
def pair_term(l,h,step,late):
    a=-1 if not late else 1
    for side,x in [(-1,B(l)),(1,B(h))]:
        g=edge_gains(D1,x)
        assert (a*side*(g[2]+g[3]-g[0])).l>0
    m=B(min((a*rg(x,late)).l for x in mesh(l,h,step)))
    assert m.l>0
    x=t if late else z
    G=grad(sum(point_gain(J1,n,x)*s for n,s in [(2,1),(3,1),(0,-1)]))
    scale=(x/2).exp() if late else ONE
    dist=R*norm(G)*scale/m
    print('Pairing slope, maximum movement',m,dist)
    return rank(scale*((dist/2).exp() if late else ONE)/m,G)

def logistic(x):
    f=F(x)
    return f*(1-f)
def occ_bounds(m,l,p,d):
    x=wide(p,d)
    a,b,c,e=D1[m]
    u=a+b*x
    a,b,c,e=D1[l]
    v=a+b*x
    return mag(logistic(B(max(min(u.l,v.l),-max(u.h,v.h),D(0))))),mag(F(u)-F(v))
def single(n):
    m,l=EDGES[n]
    a,b,c,d=[x-y for x,y in zip(J0[m],J0[l])]
    x,y=crossings(D0,n)
    ru=grad(a+b*x)
    rp=grad(c+d*y)
    ub,pd=norm(grad(b)),norm(grad(d))
    bb,dd=abs(wide(b.x,R*ub)),abs(wide(d.x,R*pd))
    assert bb.l>0 and dd.l>0
    ux=mag(R*norm(ru)/bb)
    extra=2*R*R*norm(K[4]) if n==2 else ZERO
    uy=mag((R*norm(rp)+extra)/dd)
    g,_=occ_bounds(m,l,x,ux)
    cx=mag((mag(d.x*(x-y))+R*norm(grad(c+d*x))+extra+dd*ux/3)*g/bb)
    g,gap=occ_bounds(m,l,y,uy)
    dy=mag(b.x*(x-y))+R*norm(grad(a+b*y))+bb*uy/3
    cy=mag(B(min((dy*g).h,gap.h))/dd)
    print('Single',n,'movement',ux,uy,'charges',cx,cy)
    A=rank(cx,ru)
    if n==2:
        add(A,rank(B(21)*cy*(2*R*norm(K[4]))*(2*R*norm(K[4])),unit(0)))
        cy=cy*B('1.05')
    add(A,rank(cy,rp))
    return A

def fixed_band(n):
    if n==0:
        pairs=[(z,t)]
    else:
        c,h=crossings(D0,n)
        if n==5:
            assert c.h<h.l and z.h<c.l and h.h<t.l
            pairs=[(c,h)]
        else:
            assert h.h<c.l and c.h<0
            pairs=[('-',h),(c,z),(t,'+')]
    value=Jet(0)
    cells=[]
    for a,b in pairs:
        value+=endpoint(J0,n,b if b=='+' else Jet(b))-endpoint(J0,n,a if a=='-' else Jet(a))
        cells.append((-120 if a=='-' else a.l,120 if b=='+' else b.h))
    return [r[:5] for r in value.matrix()[:5]],cells
def add_variation(A,n,blocks,step):
    m,l=EDGES[n]
    pc,pd=[x-y for x,y in zip(J0[m][2:],J0[l][2:])]
    q=ZERO
    for a,b in blocks:
        for j in (m,l):
            u,v=D0[j][:2]
            i,k=(0,None) if j<2 else (1,2) if j==2 else (3,4)
            for x in mesh(a,b,step):
                delta=R*(ONE if k==None else ONE+mag(x))
                ar=abs(wide(u+v*x,delta))
                g=mag(logistic(B(ar.l)))
                g2=g*(1-2*F(B(ar.h)))
                g3=g*B(max(mag(1-6*g).h,mag(1-6*logistic(B(ar.h))).h))
                dq=norm([r+s*x for r,s in zip(grad(pc),grad(pd))])
                factor=mag(mag(pc.x+pd.x*x)*g3*delta/3+R*dq*g2)
                h=B(x.h)-B(x.l)
                A[i][i]+=factor*h
                if k is not None:
                    mid=(B(x.h)+B(x.l))/2
                    A[i][k]+=factor*h*mid
                    A[k][i]+=factor*h*mid
                    A[k][k]+=factor*h*(mid*mid+h*h/12)
                if m==0:
                    q+=4*h*g*delta
    add(A,rank(q/6,unit(0)))
    add(A,rank(q*B('1.5'),K[4]))

def bound(step):
    A=empty()
    for n in (0,2,3,5):
        T,blocks=fixed_band(n)
        add(A,T)
        add_variation(A,n,blocks,step)
        if n:
            add(A,single(n))
    add(A,pair_term('.13','.24','.002',False))
    add(A,pair_term('13.6','20.3','.025',True))
    return A
def pivots(A,penalty):
    out=[]
    for s in product((-1,1),repeat=4):
        signs=s+(1,)
        G=[[B(-A[i][j].h if signs[i]==signs[j] else -A[i][j].l) for j in range(5)] for i in range(5)]
        for i in range(5):
            G[i][i]-=penalty
        series=[]
        while G:
            v=G[0][0]
            assert v.l>0,(signs,v)
            series.append(v.l)
            G=[[x-row[0]*y/v for x,y in zip(row[1:],G[0][1:])] for row in G[1:]]
        out.append(series)
    print('Minimum pivots',*[f'{min(t):.6E}'for t in zip(*out)])

if __name__=='__main__':
    setbox(B('.006'))
    scan()
    A=bound('.1')
    pivots(A,B('.02')+B('1e-12'))
    print('Verified radius .006 and power penalty .010')
