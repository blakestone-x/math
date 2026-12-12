#!/usr/bin/env python3
"""AP4 one contact, C0,N1: affine radial-line system."""
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from itertools import combinations,product
from collections import Counter
from functools import lru_cache

R,t=ring('t',ZZ)
T=(1+t*t)**3
lower=sp.Rational(0)
upper=sp.Rational(9,100)
def trig(k):
    q=abs(k)
    a,b=R.one,R.zero
    for _ in range(q):
        a,b=(1-t*t)*a-2*t*b,2*t*a+(1-t*t)*b
    D=(1+t*t)**(3-q)
    return a*D,b*D if k>=0 else -b*D
A=[trig(k) for k in (-3,-1,1,3)]
OLD=[4*trig(j)[1]**2 for j in (1,2,3)]+[T*T]
T2=T*T
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def scl(s,v):return s*v[0],s*v[1]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def mm(M,v):return dot(M[0],v),dot(M[1],v)
def tr(M):return (M[0][0],M[1][0]),(M[0][1],M[1][1])
def adj(M):return (M[1][1],-M[0][1]),(-M[1][0],M[0][0])
def mm2(M,N):return tr(tuple(mm(M,col) for col in tr(N)))
def eligible(i):return range(3) if i<2 else range(i-1,3)
slots=[(p,i,j,next(k for k in range(4) if k not in (p,i,j)))
       for p in range(4) for i,j in combinations(range(4),2) if p not in (i,j)]
def placements():
    for p,q in product(slots,repeat=2):
        if p[0]==3 and p[2]-p[1]!=q[2]-q[1]:
            yield p,q

def labels(p,q,a,b):
    p0,i,j,v=p;q0,k,l,w=q
    L=[None]*4;K=[None]*4
    for s,x in zip((p0,i,j,v),(7,3,4,5)):L[s]=x
    for s,x in zip((q0,k,l,w),(b,3,4,6)):K[s]=x
    return L,K

def graph(P,Q):
    edges=[0]*8
    for u,v in [(0,1),(1,2),*((x,7) for x in range(7)),*zip(P,P[1:]),*zip(Q,Q[1:])]:
        edges[u]|=1<<v
    for i in range(8):
        for j in range(8):
            if (edges[j]>>i)&1:edges[j]|=edges[i]
    return None if any((edges[i]>>i)&1 for i in range(8)) else edges

@lru_cache(None)
def linear(p,q):
    p0,i,j,v=p;q0,k,l,w=q
    M=(sub(A[p0],A[i]),sub(A[p0],A[j]))
    B=(sub(A[q0],A[k]),sub(A[q0],A[l]))
    D=cross(*B)
    N=mm2(adj(B),M)
    W=mm(adj(B),(1,1))
    assert D
    return D,N,W

@lru_cache(None)
def Crel(p,q,side,mode):
    # Each row is L·U = d0 + kP SoldP + kQ SoldQ + kR SoldR.
    p0,i,j,v=p;q0,k,l,w=q
    D,N,W=linear(p,q)
    NT=tr(N)
    if not side:
        if mode=='O':
            return A[p0],(T2,-R.one,R.zero,R.one)
        if mode=='X':
            e=sub(A[q0],A[w])
            z=dot(W,e)-D
            return sub(scl(D,A[p0]),mm(NT,e)),(D*T2,z,-z,R.zero)
        return A[mode],(T2,R.zero,R.zero,R.zero)
    if mode=='O':
        z=-dot(W,A[q0])
        return mm(NT,A[q0]),(D*T2,z,-z-D,D)
    if mode=='X':
        z=D-dot(W,A[q0])
        return sub(mm(NT,A[q0]),scl(D,sub(A[p0],A[v]))),(D*T2,z,-z,R.zero)
    z=-dot(W,A[mode])
    return mm(NT,A[mode]),(D*T2,z,-z,R.zero)

def mode(side,L,label):
    if label<3:return 'O'
    if label in L:return L.index(label)
    return 'X'
def rhs(row,a,b,c):
    C,k,l,m=row
    return C+k*OLD[a]+l*OLD[b]+(m*OLD[c] if c<3 else 0)

def configs():
    for p,q in placements():
        for b in eligible(q[0]):
            a=3
            L,K=labels(p,q,a,b)
            order=graph(L,K)
            if order is None:continue
            for r,s in product(range(7),repeat=2):
                # The smaller-gap endpoint P must have larger radius.
                if r==s:continue
                largerP=p[2]-p[1]<q[2]-q[1]
                if ((order[r]>>s)&1) if largerP else ((order[s]>>r)&1):continue
                m,n=mode(0,L,r),mode(1,K,s)
                rowP,formP=Crel(p,q,0,m)
                rowQ,formQ=Crel(p,q,1,n)
                y,z=rhs(formP,a,b,r),rhs(formQ,a,b,s)
                yield (p,q,a,b,r,s),(rowP,rowQ,y,z)

@lru_cache(None)
def Dclean(D):
    return tuple(q for q,m in D.factor_list()[1])
@lru_cache(maxsize=40000)
def clean(p,fs=()):
    if not p:return p
    for z in (t,1-t,1+t,1+t*t,*fs):
        while p and not p.rem(z):p=p.exquo(z)
    return p.primitive()[1]

def Cramer(p,q,a,b,rows):
    x,y,c,d=rows
    E=cross(x,y)
    U=(c*y[1]-d*x[1],x[0]*d-y[0]*c)
    D,N,W=linear(p,q)
    V=add(mm(N,U),scl((OLD[a]-OLD[b])*E,W))
    ED=E*D
    f=dot(U,U)-4*E*(dot(U,A[p[0]])+E*(OLD[a]-T2))
    g=dot(V,V)-4*ED*(dot(V,A[q[0]])+ED*(OLD[b]-T2))
    sep=(D*U[0]-V[0],D*U[1]+V[1])
    h=dot(sep,sep)-4*ED*ED*T2
    return E,U,V,(f,g,h)


PR=65521
assert all(PR%p for p in range(2,256))
def maybe_gcd(G):
    seq=[]
    for f in G:
        if not f:continue
        if f.degree()==0:return False
        a=[0]*(f.degree()+1)
        for (j,),c in f.items():a[j]=int(c)%PR
        if not a[-1]:return True
        seq.append(a)
    if not seq:return True
    d=seq.pop()
    for a in seq:
        while a:
            u=pow(a[-1],-1,PR)
            while len(d)>=len(a):
                k=len(d)-len(a)
                x=d[-1]*u%PR
                for i,c in enumerate(a):
                    d[i+k]=(d[i+k]-x*c)%PR
                while d and not d[-1]:d.pop()
            d,a=a,d
        if len(d)<=1:return False
    return True

def necessary(tags,rows,use_mod):
    p,q,a,b,r,s=tags
    E,U,V,G=Cramer(p,q,a,b,rows)
    assert E
    D,_,_=linear(p,q)
    fs=Dclean(D)
    W=[clean(g,fs) for g in G]
    if use_mod and not maybe_gcd(W):return None
    f=W[0].gcd(W[1]).gcd(W[2])
    assert f
    if f.degree()<=0:return None
    f=f.exquo(f.gcd(f.diff(t)))
    sing=f.gcd(E).primitive()[1]
    regular=f.exquo(sing)
    return (E,U,V,regular,sing)

@lru_cache(maxsize=30000)
def isolate(f):
    if f.degree()<=0:return ()
    return tuple((lo,hi) for (lo,hi),_ in
      sp.Poly(f.as_expr()).intervals(eps=sp.Rational(1,10**45),inf=lower,sup=upper)
      if hi>lower and lo<upper)

def ledger(use_mod=True):
    summary=Counter()
    for j,(tags,rows) in enumerate(configs()):
        e=necessary(tags,rows,use_mod)
        summary['assignments']+=1
        if e is None:continue
        E,U,V,r,s=e
        summary['nonconstant gcd']+=1
        a,b=isolate(r),isolate(s)
        if a or b:
            print('phase rows',j,tags,(r.degree(),s.degree()),(len(a),len(b)),flush=True)
            summary['regular phase rows']+=len(a)
            summary['singular phase rows']+=len(b)
    assert len(list(placements()))==20 and summary['assignments']==1200 and summary['nonconstant gcd']==12
    assert not summary.get('regular phase rows',0) and not summary.get('singular phase rows',0)
    print('placements',len(list(placements())))
    print('ledger',sorted(summary.items()),flush=True)

if __name__=='__main__':
    import sys
    ledger('--no-modular' not in sys.argv[1:])
