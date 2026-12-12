from collections import defaultdict, Counter
from itertools import combinations, combinations_with_replacement, product
from sympy import QQ
from sympy.polys.rings import ring


from sympy import Dummy, cancel
def norm_guard_I(D,B,T,P,Q):
    return D*(P*P+Q*Q)-T*P*Q-2*(B-2*D)*(4*D*D-T*T)
def norm_guard_II(D,B,J,H,P):
    return P*P*J-2*(B-2*D)*H*H
d1,b1,t1,p1,q1,j1,h1=[Dummy(c) for c in 'dbtpqjh']
delta=(b1/d1-2)/2
norm1=((p1/d1)**2+(q1/d1)**2-(t1/d1)*(p1/d1)*(q1/d1))/(4*(4-(t1/d1)**2))
norm2=((p1/d1)/(2*(h1/d1)))**2*(j1/d1)
assert cancel(4*d1*(4*d1*d1-t1*t1)*(norm1-delta)-norm_guard_I(d1,b1,t1,p1,q1))==0
assert cancel(4*d1*h1*h1*(norm2-delta)-norm_guard_II(d1,b1,j1,h1,p1))==0

F,q,a=ring('q,a',QQ)
D=1+q*q-a*q
b=2*D+a*a-4
c=a*D+q*(a*a-4)
T={(0,1):a*D,(0,2):b,(1,2):c}
O=[4*D,2*D+a*D,2*D-a*D,2*D+b,2*D-b,2*D+c,2*D-c]
bad=[D]+[4*D*D-t*t for t in T.values()]+O+[p-r for p,r in combinations(O,2)]
def tr(i,j): return T[tuple(sorted((i,j)))]
def sig(p): return tuple(sorted(p.items()))
def degree(p): return max((sum(e) for e in p), default=0)
fac={}
good={}
def factors(g):
    assert g
    g=g.monic(); k=sig(g)
    if k not in fac:
        fac[k]=[]
        for f,e in g.factor_list()[1]:
            f=f.monic();j=sig(f)
            if j not in good: good[j]=all(p.rem(f) for p in bad)
            if good[j]: fac[k].append(f)
    return fac[k]
curves={}
ints={}
stats=Counter()
def intersect(f,g):
    assert g and g.rem(f)
    if g.is_ground:return
    g=g.monic()
    # A constant nonzero modulo f gives no intersection.
    h=g.rem(f)
    if h.is_ground:return
    h=h.monic()
    ints.setdefault((sig(f),sig(h)),(f,h))
def baseguards(base,B):
    nz=[p for p in base if p]
    assert nz, (base,B)
    p=min(nz,key=lambda g:(degree(g),len(g)))
    for f in factors(p):
        # A noncentral outside point needs B/(2D) != 1,2.
        if not (B-2*D).rem(f) or not (B-4*D).rem(f):continue
        g=next((g for g in nz if g.rem(f)),None)
        if g is None:yield f
        else:intersect(f,g)
def add(f,V,W,N,clause):
    # V are the three projection numerators, W their common denominator.
    assert W.rem(f)
    for g in clause:
        if g.rem(f):
            intersect(f,g)
            return
    k=sig(f)
    if k not in curves:curves[k]=f,[]
    curves[k][1].append((V[0],V[1],W,N))
    stats['curve records']+=1
pairs=[(i,j,O[i]+O[j],O[j]-O[i]) for i in range(7) for j in range(7) if O[i]+O[j]!=4*D]
for (i,j) in combinations(range(3),2):
    k=3-i-j
    t,r,s=tr(i,j),tr(i,k),tr(j,k)
    H=4*D*D-t*t
    A=(2*D*r-t*s);C=(2*D*s-t*r)
    for d,e,B,P in pairs:
        if d>e:continue # invert w
        for u,v,BB,Q in pairs:
            R=norm_guard_I(D,B,t,P,Q)
            N0=[None]*3
            N0[i],N0[j],N0[k]=H*P,H*Q,A*P+C*Q
            Z=N0[k]
            Fk=list(baseguards([B-BB,R],B))
            if not Fk:continue
            stats['live I pin']+=1
            for f in Fk:
                add(f,N0,D*H,(B,2*D),[Z])
                for l in range(7):
                    if not (B-2*O[l]).rem(f) and not Z.rem(f):
                        add(f,N0,D*H,None,[])
                        continue
                    for sign in (-1,1):
                        g=(B-2*O[l])*H+sign*Z
                        add(f,N0,D*H,(B-O[l],D),[g])
                        if g.rem(f):continue
                        for m in range(7):
                            add(f,N0,D*H,None,[B-O[l]-O[m]])
for i,j in combinations(range(3),2):
    k=3-i-j
    t,r,s=tr(i,j),tr(i,k),tr(j,k)
    for eps in (-1,1):
        H=r+eps*s
        A=2*D+eps*t
        for d,e,B,P in pairs:
            if d>=e:continue
            Q=A*P
            R=norm_guard_II(D,B,A,H,P)
            N0=[None]*3
            N0[i],N0[j],N0[k]=Q,eps*Q,H*P
            Fk=list(baseguards([R],B))
            if not Fk:continue
            stats['live II pin']+=1
            for f in Fk:
                for l in range(7):
                    for sign in (-1,1):
                        add(f,N0,D*H,(B-O[l],D),[(B-2*O[l])*H+sign*Q])
print('curves',len(curves),'ints',len(ints),'stats',stats,flush=True)
print('factor cache',len(fac),'physical factor candidates',sum(good.values()),flush=True)

def eq(f,p,q):
    x,y=p;u,v=q
    return not (x*v-u*y).rem(f)
def same(f,V,W):
    x,y,z=V
    X,Y,Z=W
    return any(not (x*Z-e*X*z).rem(f) and not (y*Z-e*Y*z).rem(f) for e in (-1,1))
counts=Counter()
heavy=[]
for f,rows in curves.values():
    for p,row in enumerate(rows):
        if not row[2].rem(f):raise AssertionError(f)
    classes=[]
    for x,y,z,n in rows:
        v=x,y,z
        for w,ns in classes:
            if same(f,v,w):
                if not any((n is m) or (n is not None and m is not None and eq(f,n,m)) for m in ns):
                    ns.append(n)
                break
        else:classes.append((v,[n]))
    Dn=[]
    unrestricted=0
    for i,(v,ns) in enumerate(classes):
        if None in ns:
            unrestricted+=1
            continue
        for n in ns:
            for m,I in Dn:
                if eq(f,n,m):
                    I.add(i);break
            else:Dn.append((n,{i}))
    for ((x,y),I),((u,v),J) in combinations(Dn,2):
        if I!=J:intersect(f,x*v-u*y)
    cap=unrestricted+max((len(I) for n,I in Dn),default=0)
    counts[len(classes),unrestricted,len(Dn),cap]+=1
    if cap>4:heavy.append((str(f),len(classes),unrestricted,len(Dn),cap))
for (f,_),(g,_) in combinations(curves.values(),2):intersect(f,g)
print('counts',sorted(counts.items()),'heavy',heavy, 'final intersection pairs',len(ints),flush=True)
print('total degrees',max((degree(f),degree(g)) for f,g in ints.values()), 'max product',max(degree(f)*degree(g) for f,g in ints.values()))

assert len(curves)==12 and len(ints)==3326
assert stats==Counter({'live II pin':108,'live I pin':102,'curve records':12})
assert counts==Counter({(1,0,1,1):12})
assert max(degree(f)*degree(g) for f,g in ints.values())==54
