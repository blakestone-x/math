from itertools import combinations, product
from collections import Counter
from sympy import QQ, Dummy, cancel
from sympy.polys.rings import ring

F,q,a=ring('q,a',QQ)
D=1+q*q-a*q
H=4-a*a
b=2*D-H
c=a*D-q*H
cm=a*b-c
cp=a*c-b
cmm=a*cm-b
T={-2:cmm,-1:cm,0:b,1:c,2:cp}
C=[a*D,2*D,a*D,cm,b,c]
E=[-2*D,0,2*D,2*(a*q-D+2-a*a),2*(2*q-a),2*(q*q-1)]
O=[2*D-a*D,2*D-(a*a-2)*D]+[2*D-T[k] for k in range(-2,3)]
for i in range(6):
    assert 4*C[i]**2+H*E[i]**2==16*D**2
for i,j in combinations(range(6),2):
    col=O[j-i-1] if i//3==j//3 else 2*D-T[j-i-3]
    assert 4*(C[i]-C[j])**2+H*(E[i]-E[j])**2==16*D*col
for i in range(6):
    assert 4*D*C[5-i]==2*b*C[i]+H*E[4]*E[i]/2
    assert 2*D*E[5-i]==E[4]*C[i]-b*E[i]
a1,d1,m1,g1,n1,n2=[Dummy(c) for c in 'admgxy']
u=4-a1*a1
norm=(n1/g1)**2/4+(n2/g1)**2/u
check=2*g1*u*(m1-2*d1*g1)-d1*(u*n1*n1+4*n2*n2)
assert cancel(4*d1*u*g1*g1*(m1/(2*d1*g1)-1-norm)-check)==0

pivots=[(0,1,4),(0,2,5),(1,2,3)]
assert all(any(set(p)<=set(S) or {5-i for i in p}<=set(S) for p in pivots)
           for S in combinations(range(6),4))
def pin(I,V):
    i,j,k=I
    p0,p1,p2=[O[t] for t in V]
    cj,ck=C[j]-C[i],C[k]-C[i]
    ej,ek=E[j]-E[i],E[k]-E[i]
    G=cj*ek-ck*ej
    Nx=2*((p0-p1)*ek-(p0-p2)*ej)
    Ny=2*(cj*(p0-p2)-ck*(p0-p1))
    assert cj*Nx+ej*Ny==2*G*(p0-p1)
    assert ck*Nx+ek*Ny==2*G*(p0-p2)
    M=2*G*p0+C[i]*Nx+E[i]*Ny
    num=[M-C[t]*Nx-E[t]*Ny for t in range(6)]
    assert [num[t] for t in I]==[2*G*O[s] for s in V]
    N=2*G*H*(M-2*D*G)-D*(H*Nx*Nx+4*Ny*Ny)
    return G,Nx,Ny,M,N,num
print('coord/distance/reflection/normalization symbolic assertions passed',flush=True)
for I in pivots:
    G,*_=pin(I,(0,1,2))
    print('pivot',I,'det',G.factor_list(),flush=True)

bad=[D,H]+O+[r-s for r,s in combinations(O,2)]+[pin(I,(0,1,2))[0] for I in pivots]
def degree(p):return max((sum(e) for e in p),default=0)
def sig(p):return tuple(sorted(p.items()))
fac={}
good={}
def factors(g):
    if not g:raise AssertionError('cannot factor zero')
    g=g.monic();s=sig(g)
    if s not in fac:
        L=[]
        for f,e in g.factor_list()[1]:
            f=f.monic();k=sig(f)
            if k not in good:good[k]=all(w.rem(f) for w in bad)
            if good[k]:L.append(f)
        fac[s]=L
    return fac[s]
ints={}
curves={}
stats=Counter()
def intersect(f,g):
    h=g.rem(f)
    assert h
    if h.is_ground:return
    h=h.monic()
    ints.setdefault((sig(f),sig(h)),(f,h))
def alternatives(live,rest,num,old):
    if not live:return [g for j in rest for g in old[j]]
    if len(live)==1:
        j,k=[x for x in rest if x not in live]
        return old[j]+old[k]+[num[j]-num[k]]
    return None
for I in pivots:
    after=[i for i in range(6) if i not in I]
    for V in product(range(7),repeat=3):
        G,X,Y,M,N,num=pin(I,V)
        geom=[M-2*D*G,M-4*D*G]
        if not all(geom):
            stats['formal center or unit']+=1;continue
        old={j:[num[j]-2*G*r for r in O] for j in after}
        if N:
            fs=factors(N)
        else:
            stats['identical norm']+=1
            same=[j for j in after if not all(old[j])]
            branch=alternatives(same,after,num,old)
            assert branch is not None and all(branch),(I,V,branch)
            fs=list({sig(f):f for p in branch for f in factors(p)}.values())
        for f in fs:
            if any(not v.rem(f) for v in geom):continue
            same=[j for j in after if not all(g.rem(f) for g in old[j])]
            rest=alternatives(same,after,num,old)
            if rest is not None and all(g.rem(f) for g in rest):
                for g in rest:intersect(f,g)
                continue
            k=sig(f);N0=None
            others=[j for j in after if j not in same]
            if others:
                assert len(others)<=2
                if len(others)==2:
                    assert not (num[others[0]]-num[others[1]]).rem(f)
                N0=(num[others[0]],2*D*G)
                for j in others:
                    for g in old[j]:intersect(f,g)
            curves.setdefault(k,(f,[]))[1].append(((X,Y,G),N0,I,V))
            stats['curve records']+=1
    print('pivot',I,'indices',len(ints),'curves',len(curves),'counts',stats,flush=True)
def eq(f,p,q):
    x,y=p;u,v=q
    return not (x*v-u*y).rem(f)
def same_coord(f,V,W):
    x,y,z=V
    X,Y,Z=W
    return eq(f,(x,z),(X,Z)) and eq(f,(y,z),(Y,Z))
def reflect(V):
    X,Y,G=V
    return (b*X+E[4]*Y,H*E[4]*X/4-b*Y,2*D*G)
Cs=Counter()
heavy=[]
for f,rows in curves.values():
    classes=[]
    for V,n,I,J in rows:
        for W,ns in classes:
            if same_coord(f,V,W) or same_coord(f,V,reflect(W)):
                if not any((n is m) or (n is not None and m is not None and eq(f,n,m)) for m in ns):ns.append(n)
                break
        else:classes.append((V,[n]))
    Dn=[]
    unrestricted=0
    for i,(v,ns) in enumerate(classes):
        if None in ns:
            unrestricted+=1;continue
        for n in ns:
            for m,B in Dn:
                if eq(f,n,m):B.add(i);break
            else:Dn.append((n,{i}))
    for ((x,y),A),((u,v),B) in combinations(Dn,2):
        if A!=B:intersect(f,x*v-u*y)
    cap=unrestricted+max((len(B) for n,B in Dn),default=0)
    Cs[len(classes),unrestricted,len(Dn),cap]+=1
    if cap>4:heavy.append((str(f),len(classes),unrestricted,len(Dn),cap))
for (f,_),(g,_) in combinations(curves.values(),2):intersect(f,g)
print('generic orbit stats',sorted(Cs.items()),'heavy',heavy,flush=True)
print('complete ledger',len(ints),'max joint bound',max(degree(f)*degree(g) for f,g in ints.values()),flush=True)

def squared(V,W):
    x,y,z=V;X,Y,Z=W
    P=x*Z-X*z;Q=y*Z-Y*z
    return (H*P*P+4*Q*Q,4*H*z*z*Z*Z)
one=(F.one,F.one)
center=(F.zero,F.zero,F.one)
C1=Counter()
before_graph=len(ints)
for f,rows in curves.values():
    P=[]
    for V,n,I,J in rows:
        for W in (V,reflect(V)):
            for X,L in P:
                if same_coord(f,X,W):
                    if not any((n is m) or (n is not None and m is not None and eq(f,n,m)) for m in L):
                        L.append(n)
                    break
            else:P.append((W,[n]))
    old=[(o,D) for o in O]
    center_old=any(eq(f,one,u) for u in old)
    if not center_old:
        for o in O:intersect(f,D-o)
    P.append((center,[None] if center_old else [one]))
    W=[i for i,(V,opts) in enumerate(P) if None in opts]
    Ns=[]
    for n in [one]+[n for V,L in P for n in L if n is not None]+[squared(P[i][0],P[j][0]) for i,j in combinations(W,2)]:
        if not any(eq(f,n,m) for m in Ns):Ns.append(n)
    cap=0
    for n in Ns:
        live=[]
        for i,(V,L) in enumerate(P):
            if None in L or any(eq(f,n,m) for m in L):
                live.append(i)
            else:
                for x,y in L:
                    u,v=n
                    intersect(f,x*v-u*y)
        edges=set()
        for i,j in combinations(live,2):
            r=squared(P[i][0],P[j][0])
            if any(eq(f,r,m) for m in old+[n]):
                edges.add((i,j))
            else:
                u,v=r
                for x,y in old+[n]:intersect(f,u*y-x*v)
        for k in range(cap+1,len(live)+1):
            if any(all(e in edges for e in combinations(Q,2)) for Q in combinations(live,k)):
                cap=k
    C1[len(P),cap]+=1
print('generic exact shared-N clique histogram',sorted(C1.items()), 'initial pairs',before_graph,'final pairs',len(ints),
      'max product',max(degree(f)*degree(g) for f,g in ints.values()),flush=True)
assert len(curves)==112 and stats==Counter({'curve records':124,'formal center or unit':11})
assert Cs==Counter({(1,0,1,1):105,(2,0,2,1):4,(3,0,3,1):2,(3,1,2,2):1})
assert C1==Counter({(2,1):105,(3,1):4,(4,1):2,(4,2):1})
assert before_graph==23921 and len(ints)==24674
assert max(degree(f)*degree(g) for f,g in ints.values())==81
