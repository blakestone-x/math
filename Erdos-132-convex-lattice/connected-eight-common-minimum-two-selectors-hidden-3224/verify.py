from dataclasses import dataclass
from math import isqrt
from itertools import combinations, product

S=1<<44
def ceildiv(a,b): return -((-a)//b)
@dataclass(frozen=True)
class I:
    a:int
    b:int
    def __add__(x,y):return I(x.a+y.a,x.b+y.b)
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-y
    def __mul__(x,y):
        z=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b]
        return I(min(z)//S,ceildiv(max(z),S))
    def __truediv__(x,y):
        if y.a<=0:raise ArithmeticError
        hit=[(z*S,w) for z in (x.a,x.b) for w in (y.a,y.b)]
        return I(min(v//w for v,w in hit),max(ceildiv(v,w) for v,w in hit))
    def sq(x):
        a=0 if x.a<=0<=x.b else min(abs(x.a),abs(x.b))
        b=max(abs(x.a),abs(x.b))
        return I(a*a//S,ceildiv(b*b,S))
    def rt(x):
        if x.b<0:raise ValueError
        return I(isqrt(max(0,x.a)*S),isqrt(x.b*S)+1)
def V(a,b=1):return I(a*S//b,ceildiv(a*S,b))
one,two,three,four=map(V,range(1,5))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def scale(a,s):return (a[0]*s,a[1]*s)
def cmul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def d2(a,b):
    x,y=sub(a,b);return x.sq()+y.sq()
def ints(a,b):
    h=sub(b,a);l=d2(a,b)
    if l.b<V(1,100).a:raise ValueError
    l=I(max(l.a,V(1,100).a),l.b)
    z=((one-l/four).rt()/l.rt())
    m=scale(add(a,b),V(1,2)); k=scale((-h[1],h[0]),z)
    return add(m,k),sub(m,k)

def distinct(ds):
    # Greedy maximum disjoint interval subset by smallest right endpoint.
    n=0; top=-1
    for u in sorted(ds,key=lambda x:x.b):
        if u.a>top:
            n+=1;top=u.b
    return n

def two_circle(a,b,rs,ss):
    l=d2(a,b); h=sub(b,a)
    if l.b<V(1,100).a:raise ValueError
    l=I(max(l.a,V(1,100).a),l.b)
    s=(rs-ss+l)/(two*l)
    t=(rs/l-s.sq()).rt()
    A=add(a,scale(h,s)); B=scale((-h[1],h[0]),t)
    return add(A,B),sub(A,B)


import sys
from collections import defaultdict
K=int(sys.argv[1])
assert K in (1,2,3)
W=[]
for i in range(7):W.append(0 if not i else W[-1] if i==K else 1-W[-1])
n=[0,0]
E=[tuple(n)]
for j in W:n[j]+=1; E.append(tuple(n))
A0,B0=(0,0),(1,0)
nodes=[(j,i) for j in (0,1) for i in range(n[j]+1)]
ids=list(E)
DE={frozenset([(0,a),(1,b)]) for a,b in E}
UE={frozenset([(0,0),(0,n[0])]),frozenset([(1,0),(1,n[1])])}
for i in range(6):
    if W[i]==W[i+1]:continue
    a,b=E[i]
    c,d=E[i+2]
    UE.add(frozenset([(0,a),(1,d)]) if W[i]==0 else frozenset([(0,c),(1,b)]))
assert len(DE)==8 and len(UE)==7 and not (DE&UE)
pivots=defaultdict(list)
for p,q in DE:
    pivots[p].append(q); pivots[q].append(p)
turn={p:(min(mates),max(mates)) for p,mates in pivots.items() if len(mates)>1}
assert len(turn)==6
pair=list(combinations(sorted(turn),2))
start=W[K]
core=[(start,E[K][start]),(1-start,E[K][1-start])]
for i in range(K,7):core.append((W[i],E[i+1][W[i]]))
assert len(core)==len(set(core))==9-K
known=set(core); place=[]
for k in range(K):
    steps=[]
    for p in nodes:
        if p in known:continue
        support=[(q,1 if frozenset([p,q]) in DE else 0) for q in sorted(known) if frozenset([p,q]) in DE|UE]
        if len(support)>=2:steps.append((p,*support[:2]))
    assert steps
    p,*row=steps[0];known.add(p);place.append((p,row))
assert set(nodes)==known
offs=[((0,n[0]),B0),((1,n[1]),A0)]

def allowed(a,b,p,q,D):
    d=d2(a,b); f=frozenset([p,q])
    if d.b<V(1,100).a:return False
    if f in DE:return d.a<=D.b and d.b>=D.a
    if f in UE:return d.a<=S and d.b>=S
    return d.a<=S
def ynear(pts,p,D):
    l,r=turn[p];u=pts[p]
    a,b=pts[l],pts[r]
    c=d2(a,b)/four
    rho=(D-c).rt();t=(one-c).rt()
    o=scale(add(a,b),V(1,2))
    return rho-t,add(o,scale(sub(u,o),t/rho))

COUNTS=[0,0,0]
def chk(c,y,live):
    mlo=V(1,10).a;mhi=V(2,13).b
    try:
        cs=c.sq();sn=(one-cs).rt()
        a=c*(four*cs-three)
        a=I(max(-S,a.a),min(S,a.b))
        if K==1:
            g=(four*cs-one)*sn
            y=three.rt()*g-a
            if y.b<=0:return []
            r=one/(two*g)
            R=y*r
        else:
            rad=one+y.sq()+two*y*a
            if rad.b<V(1,4).a:return []
            R=one/I(max(rad.a,V(1,4).a),rad.b).rt()
            r=R*y
        D=R.sq()+r.sq()+two*R*r*c
        if D.b<=S or D.a>=V(1143,1000).sq().b:return []
        G=[(one,V(0))]
        for k in range(len(core)-1):G.append(cmul(G[-1],(c,sn)))
        pts={p:scale(u,-r if i%2 else R)for i,(p,u) in enumerate(zip(core,G))}
        if any(not allowed(pts[p],pts[q],p,q,D)for p,q in combinations(core,2)):return []
    except ArithmeticError:return live
    except ValueError:return []
    rest=[]
    for signs in sorted({b[0] for b in live}):
        subgroup=[b for b in live if b[0]==signs]
        P=pts.copy();good=True
        try:
            for s,(p,[(u,a),(v,b)]) in zip(signs,place):
                Q=two_circle(P[u],P[v],D if a else one,D if b else one)[s]
                if any(not allowed(Q,z,p,q,D) for q,z in P.items()):
                    good=False;break
                P[p]=Q
            if not good:continue
            oo=[ints(P[a],P[b]) for a,b in offs]
        except ArithmeticError:
            rest.extend(subgroup);continue
        except ValueError:continue
        for idx in sorted({b[1] for b in subgroup}):
            sub2=[b for b in subgroup if b[1]==idx]
            a,b=pair[idx]
            try:ma,X=ynear(P,a,D);mb,Y=ynear(P,b,D)
            except ArithmeticError:
                rest.extend(sub2);continue
            except ValueError:continue
            l=max(ma.a,mb.a); h=min(ma.b,mb.b)
            if l>h or h<=mlo or l>=mhi:
                COUNTS[0]+=len(sub2);continue
            m=I(l,h).sq()
            for s,k,u,v in sub2:
                J=[P[q] for q in nodes]+[X,Y,oo[0][u],oo[1][v]]
                ds=[];bad=False
                for z,zz in combinations(range(len(J)),2):
                    d=d2(J[z],J[zz])
                    if zz>=len(nodes) and d.a>S or d.b<m.a or d.a>D.b or (d.a>S and d.b<D.a):
                        bad=True;break
                    ds.append(d)
                if bad:COUNTS[1]+=1
                elif distinct(ds)>=13:COUNTS[2]+=1
                else:rest.append((s,k,u,v))
    return rest

Cs=(V(866,1000).a,V(985,1000).b) if K==1 else (V(707,1000).a,V(962,1000).b)
C=I(*Cs);Y=I(V(1,10).a,V(10).b)
boards=list(product(product(range(2),repeat=K),range(len(pair)),range(2),range(2)))
stack=[(C,Y,0,boards)]
nvisit=depth=0
while stack:
    c,y,k,live=stack.pop();nvisit+=1;depth=max(depth,k)
    live=chk(c,y,live)
    if not live:continue
    if nvisit%1024==1:print("checkpoint",K,nvisit,k,len(live),len(stack),flush=True)
    if k>=44:
        print("OPEN",K,c,y,k,live,flush=True); break
    if K==1 or 20*(c.b-c.a)>=y.b-y.a:
        m=(c.a+c.b)//2
        stack.append((I(c.a,m),y,k+1,live))
        stack.append((I(m,c.b),y,k+1,live))
    else:
        m=(y.a+y.b)//2
        stack.append((c,I(y.a,m),k+1,live))
        stack.append((c,I(m,y.b),k+1,live))
else:print("CLOSED",K,nvisit,depth,COUNTS)
