#!/usr/bin/env python3
from itertools import product,combinations
from collections import Counter,defaultdict
import sympy as S

class L:
    def __init__(self,d=0):
        self.d={k:v for k,v in (d.items() if isinstance(d,dict) else [((0,0),d)]) if v}
    def __add__(self,o):
        q=self.d.copy()
        for k,v in lc(o).d.items():q[k]=q.get(k,0)+v
        return L(q)
    __radd__=__add__
    def __neg__(self):return L({k:-v for k,v in self.d.items()})
    def __sub__(self,o):return self+(-lc(o))
    def __rsub__(self,o):return lc(o)+(-self)
    def __mul__(self,o):
        out={}
        for (n,i),x in self.d.items():
            for (m,j),y in lc(o).d.items():
                for k,t in ([(0,-1),(1,1)] if i+j==2 else [(i+j,1)]):
                    key=(m+n,k);out[key]=out.get(key,0)+x*y*t
        return L(out)
    __rmul__=__mul__
    def b(self):
        out={}
        for (n,i),x in self.d.items():
            for j,t in ([(0,1),(1,-1)] if i else [(0,1)]):
                k=(-n,j);out[k]=out.get(k,0)+t*x
        return L(out)
    def __eq__(self,o):return self.d==lc(o).d
    def __bool__(self):return bool(self.d)
    def __hash__(self):return hash(tuple(sorted(self.d.items())))
    def __repr__(self):return str(sorted(self.d.items()))
def lc(x):return x if isinstance(x,L) else L(x)
def mon(n,i=0):return L({(n,i):1})
Z=L(0);O=L(1); om=mon(0,1); om2=om*om
def add(A,B):return tuple(x+y for x,y in zip(A,B))
def sub(A,B):return tuple(x-y for x,y in zip(A,B))
def comp(L0,L1):
    a,b=L0;c,d=L1
    return (a*c+b*d.b(),a*d+b*c.b())
def trans(ref,target,dirs):
    out=set()
    for sw,s,t in product((0,1),(-1,1),(-1,1)):
        u,v=(dirs[j] for j in (ref[::-1] if sw else ref))
        u=s*u;v=t*v
        x,y=(dirs[j] for j in target)
        sg=(-1 if sw else 1)
        a=x*u.b();b=x*u
        if a*v==y:out.add((sg*a,Z))
        if b*v.b()==y:out.add((Z,sg*b))
    assert len(out)==4,(ref,target,out)
    return sorted(out,key=str)


def coord(ex):
    A=[O*0];B=[O];C=[O*0];D=[O];u=v=O
    for j,c in enumerate("LRLRLR"):
        s=mon(-2,1) if j in ex else mon(1)
        U=u*s;V=v*s.b()
        if c=="L":A.append(A[-1]+u-U);C.append(C[-1]+v-V)
        else:B.append(B[-1]+U-u);D.append(D[-1]+V-v)
        u=U;v=V
    return [(a+b,a-b) for a,b in zip(A+B,C+D)]
def dot(a,b):return a[0]*b[0]-a[1]*b[1]
def dist(a,b):
    d=sub(a,b);return dot(d,d)

from math import comb
from functools import lru_cache
m0=103
@lru_cache(None)
def ev(f):
    return sum(v*pow(2,k,m0)*pow(47,j,m0) for (k,j),v in f.d.items())%m0
def scale0(u,x):return tuple(x*v for v in u)
def gram(u,v,w,l0,l1,l2):
    p=dist(u,v);q=dist(u,w);r=dist(v,w)
    a,b,c,e,f,g=2*p,2*q,2*l0,p+q-r,p+l0-l1,q+l0-l2
    return a*b*c+2*e*f*g-a*g*g-b*f*f-c*e*e
def rr(Q,idx):
    u,v,w=(Q[i] for i in idx)
    a,b=(2*(u[0]-v[0]),-2*(u[1]-v[1]))
    c,d=(2*(u[0]-w[0]),-2*(u[1]-w[1]))
    det=a*d-b*c
    return (a,b,c,d,det,dot(u,u)-dot(v,v),dot(u,u)-dot(w,w))
def pt(row,l0,l1,l2):
    a,b,c,d,det,U,V=row
    e=l1-l0+U;g=l2-l0+V
    return d*e-b*g,a*g-c*e
def atoms(Q,row,num):
    de=row[4];return [dot(v,v) for v in (sub(num,scale0(q,de)) for q in Q)]
def digits(f):return (min(k for k,j in f.d),max(k for k,j in f.d))

def recipes(ex,want_meta=False):
    Q=coord(ex)
    L={dist(a,b) for a,b in combinations(Q,2)}
    assert len(L)==7 and L0(4) in L and Z not in L
    assert min(digits(f)[0] for f in L)==-2 and max(digits(f)[1] for f in L)==2
    obs={ev(q):q for q in L if q!=4}; assert len(obs)==6 and 0 not in obs and 4 not in obs
    R=[tuple(ev(a) for a in r) for r in Q]
    assert len(set(R))==8
    first=[];other=[];desc1=[];desc2=[];units=[];anchors=0; face=[]
    for i,j,h in combinations(range(5),3):
        idx=(i,j,h);row=rr(Q,idx);de=row[4];face.append(de*de)
        a,b,c,d,D,U,V=(ev(r) for r in row)
        assert D and D==(a*d-b*c)%m0
        iv=pow(D,-1,m0)
        u,v,w=(Q[k] for k in idx)
        for r,s,t in (*product(sorted(obs),repeat=3),(0,0,0)):
            eq=s-r+U;rr0=t-r+V
            cand=((d*eq-b*rr0)*iv%m0,(a*rr0-c*eq)*iv%m0)
            radii=[((z0-cand[0])**2-(z1-cand[1])**2)%m0 for z0,z1 in R]
            rad=[obs[x] for x in (r,s,t)] if r else [Z]*3
            if r and radii[i]!=r:
                f=gram(u,v,w,*rad)
                assert f and ev(f) and digits(f)[0]>=-6 and digits(f)[1]<=6
                first.append((f,));desc1.append((idx,tuple(rad),bool(r)))
                continue
            if cand in R:
                anchors+=1;continue
            pairs=[(a,b) for a,b in combinations(range(8),2)
                   if radii[a]!=radii[b] and radii[a] not in obs and radii[b] not in obs]
            if pairs:
                ja,jb=pairs[0]
                A,B=[p for k,p in enumerate(atoms(Q,row,pt(row,*rad))) if k in (ja,jb)]
                e=de*de
                G=[A-B]+[p-e*v for p,v in product((A,B),obs.values())]
                assert len(G)==13 and all(g and ev(g) for g in G)
                other.append(tuple(G));desc2.append((idx,tuple(rad),bool(r)))
                continue
            Y=pt(row,*rad)
            assert tuple(ev(x)*iv%m0 for x in Y)==cand
            dN=atoms(Q,row,Y)
            assert [j for j,d0 in enumerate(dN) if d0==4*de*de]==[0,7]
            units.append((Y,de))
    assert (len(first),len(other),anchors,len(units))==((2118,32,16,4) if ex==(0,3) else (2117,33,16,4))
    for a,b in units:
        d,e=units[0]
        assert scale0(a,e)==scale0(d,b)
    face += [a-b for a,b in combinations(tuple(sorted(L|{Z},key=str)),2)]
    assert len(face)==38
    return (first,other,face,desc1+desc2) if want_meta else (first,other,face)

def L0(x):return L(x)

t=S.Symbol('t')
@lru_cache(None)
def powers(d,k):
    a=[0]*(2*d+1);b=a.copy()
    for i in range(d+k+1):
        for j in range(d-k+1):
            n=i+j;v=comb(d+k,i)*comb(d-k,j)*(-1 if j%2 else 1)
            if n%4==0:a[n]+=v
            if n%4==1:b[n]+=v
            if n%4==2:a[n]-=v
            if n%4==3:b[n]-=v
    return a,b

@lru_cache(None)
def proj(f):
    assert f and f.b()==f,(f,f.b())
    d=max(abs(k) for k,j in f.d)
    A,B,C,D=([0]*(2*d+1) for _ in range(4))
    for (k,j),v in f.d.items():
        a,b=powers(d,k)
        for i,(u,w) in enumerate(zip(a,b)):
            A[i]+=(2-j)*v*u;B[i]+=(2-j)*v*w
            if j:C[i]-=v*w;D[i]+=v*u
    assert not any(B) and not any(D)
    X=S.Poly(list(reversed(A)),t,domain=S.ZZ)
    Y=S.Poly(list(reversed(C)),t,domain=S.ZZ)
    P=(X*X-3*Y*Y).primitive()[1]
    assert P
    return P
hi=S.Rational(268,1000)
base_face=S.Poly(t*(t*t+1),t)
G=sum(comb(6,i)*(-1)**(i//2)*t**i for i in range(0,7,2))
bad={base_face.as_expr(),G,2*G-(1+t*t)**3}
ban=S.Poly(base_face.as_expr()*G*(2*G-(1+t*t)**3),t)
@lru_cache(None)
def withroot(q):return q.count_roots(0,hi)>0
@lru_cache(None)
def factors(P):
    out=set()
    for q,m in P.factor_list()[1]:
        if q.degree()<1:continue
        q=q.monic()
        if not withroot(q):continue
        if ban.rem(q).is_zero:continue
        out.add(q)
    return frozenset(out)


def phase_data(ex,want_meta=False):
    first,other,face,meta=recipes(ex,True)
    assert all(digits(g)[0]>=-6 and digits(g)[1]<=6 for G in other for g in G)
    bad=set().union(*(factors(proj(f)) for f in face))
    stat=Counter(); recipes_by_factor=defaultdict(set)
    for num,G in enumerate(first+other):
        fac=set().union(*(factors(proj(g)) for g in G))-bad
        stat.update(fac)
        for q in fac:recipes_by_factor[q].add(num)
    hi0=sorted([q for q,v in stat.items() if v>=6],key=lambda q:(q.degree(),str(q.as_expr())))
    out=first,other,bad,stat,hi0,recipes_by_factor
    return (*out,meta) if want_meta else out

def bracket(q):
    return [a for a,m in q.intervals(inf=0,sup=hi,eps=S.Rational(1,10**14))]
def printbox(a):
    u,v=a
    return [int(S.floor(u*10**12)),int(S.ceiling(v*10**12))]
def tally(ex):
    first,other,bad,stat,hi0,skip=phase_data(ex)
    print("chart / first / other guards / anchor / unit:",ex,len(first),len(other),16,4)
    print("metric, first guard, other factors max Laurent widths:",
          4,max(digits(g)[1]-digits(g)[0] for G in first for g in G),
          max(digits(g)[1]-digits(g)[0] for G in other for g in G))
    print("factor-incidence histogram:",sorted(Counter(stat.values()).items()))
    bad0={S.Poly(t**4-22*t*t/25+S.Rational(1,25),t),
          S.Poly(t**4-6*t*t+S.Rational(1,9),t)}
    assert bad==bad0
    print("face factors:",sorted(str(q.as_expr()) for q in bad))
    for q in (*hi0,*sorted(bad,key=str)):
        assert len(bracket(q))>=1
        print("face" if q in bad else "regular",q.degree(),stat[q],
              *(printbox(x) for x in bracket(q)))
    counts=(len(hi0),sum(len(bracket(q)) for q in hi0),sum(len(bracket(q)) for q in bad))
    assert counts==((18,18,2) if ex==(0,3) else (30,31,2))
    print("regular factors / regular boxes / face boxes:",*counts)
    return counts
if __name__=="__main__":
    assert S.isprime(m0) and (47*47-47+1)%m0==0
    assert 3>S.Rational(1732,1000)**2
    a=tally((0,3));b=tally((1,4))
    assert a[1]+a[2]+b[1]+b[2]==53
    print("periodic phase boxes, counted over the two charts:",53)
