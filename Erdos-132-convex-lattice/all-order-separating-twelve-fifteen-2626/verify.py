#!/usr/bin/env python3
"""Local exact gates for maximum within-part size 12--15."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import isqrt

import hashlib
import json
import sys
import types
from functools import cmp_to_key
from pathlib import Path

def primary_twelve_replay():
    if len(sys.argv)==1:
        return
    assert len(sys.argv)==4
    raw=[Path(s).read_bytes() for s in sys.argv[1:]]
    def blob(b):return hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()
    assert [blob(b) for b in raw]==[
        "b49a49d183e5d6a8187af99674c472ea651765d8",
        "1846a0723a220a7f1db69ff42a62055ca57402cb",
        "0beea0805d687670e8ecae5c9e04b10ac6771131"]
    pats=json.loads(raw[0])["patterns"]
    sols=json.loads(raw[1])
    assert len(pats)==len(sols)==228
    fd=types.ModuleType("approved_primary_fewdist")
    sys.modules[fd.__name__]=fd
    exec(compile(raw[2],"fewdist.py","exec"),fd.__dict__)
    fields={};number=0;seen=set();shapes=set()
    for pattern,rows in zip(pats,sols):
        for data in rows:
            sol=fd.LengthSolution.from_json(pattern,data,fields)
            roots=sol.embeddings
            number+=len(roots)
            K=fd.place(sol.pattern,sol.lengths)
            candidates, sets=fd.grow(K,6-len(K.distances()))
            for I in sets:
                if len(I)!=2:continue
                X=K.with_points(candidates[j] for j in I)
                if len(X.distances())!=6:continue
                for root in roots:
                    field=sol.field
                    sg=(lambda a:field.sign(a,root)) if field else (lambda a:(a>0)-(a<0))
                    A=sorted(X.distances(),key=cmp_to_key(lambda a,b:sg(a-b)))
                    Pairs=[X.d2(a,b) for a,b in combinations(X.points,2)]
                    N=tuple(a/A[0] for a in A)
                    rank={v:j for j,v in enumerate(A)}
                    shapes.add((tuple(fd.real_number_id(v,root) for v in N),
                                fd.canonical(tuple(rank[v] for v in Pairs),named=True)))
                    if Pairs.count(A[-1])>5:continue
                    if N==(1,3,4,7,9,12):seen.add(0)
                    elif N==(1,3,4,7,9,13):seen.add(1)
                    else:
                        T=N[1]
                        assert sg(T-2)>0 and T*T-4*T+1==0
                        assert N==(1,T,2*T,3*T,4*T-1,4*T)
                        seen.add(2)
    assert number==282 and len(shapes)==14 and seen=={0,1,2}
    print("primary exact upstream: 282 boards, all fourteen twelve-site six-distance shapes, three surplus palettes",file=sys.stderr)

primary_twelve_replay()

def Q(d):
    def q(a=0,b=0):return (F(a),F(b))
    def add(a,b):return (a[0]+b[0],a[1]+b[1])
    def sub(a,b):return (a[0]-b[0],a[1]-b[1])
    def mul(a,b):return (a[0]*b[0]+d*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
    def sq(a):return mul(a,a)
    def div(a,b):
        D=b[0]**2-d*b[1]**2
        return mul(a,(b[0]/D,-b[1]/D))
    def sg(a):
        u,v=a
        if not v or not d:return (u>0)-(u<0)
        if u>=0 and v>0:return 1
        if u<=0 and v<0:return -1
        return ((u*u>d*v*v)-(u*u<d*v*v))*((u>0)-(u<0))
    return q,add,sub,mul,sq,div,sg

def gram3(L,R,d=0):
    q,a,s,p,r,v,sg=Q(d)
    T=a(R,R)
    C=[s(T,u) for u in L if sg(s(a(T,T),u))>=0]
    zero=q()
    ct=0
    t3=p(T,r(T))
    for x,y,z in product(C,repeat=3):
        g=s(a(t3,p(q(2),p(x,p(y,z)))),p(T,a(r(x),a(r(y),r(z)))))
        ct+=g==zero
    return len(C)**3,ct

def squarefree(d):
    r=1
    for a in range(2,isqrt(d)+1):
        while d%(a*a)==0:
            d//=a*a;r*=a
    return d,r

P=(1,3,4,7,9)
def unknown_extra():
    rows=set()
    def take(a,d,b):
        if d==1:
            a+=b;d,b=0,F(0)
        if not b:
            if a in P:return
            d=0
        sg=Q(d)[-1]
        if sg((a,b))>0 and sg((a-16,b))<=0:rows.add((d,F(a),F(b)))
    C=[8-x for x in P]
    for x,y in product(C,repeat=2):
        d,b=squarefree((64-x*x)*(64-y*y))
        for sign in (-1,1):
            take(8-F(x*y,8),d,F(sign*b,8))
    for c in C:
        d,b=squarefree(8+c)
        for sign in (-1,1):
            take(8,d,sign*2*b)
    take(12,0,0)
    classified=[];exceptions=[]
    for d,a,b in sorted(rows):
        q,ad,sub,p,sq,div,sg=Q(d)
        t=a,b;L=[*(q(x) for x in P),t]
        G=[R for R in L if any(sg(sub(S,R))>0 for S in L) and gram3(L,R,d)[1]==0]
        if not G:exceptions.append((d,a,b))
        else:classified.append((d,a,b))
    assert len(rows)==34 and len(classified)==33 and exceptions==[(3,F(8),F(-4))]
    print("twelfth-size missing-label gate: 34 exact candidates, 33 three-ray exclusions and one atlas")

unknown_extra()

def atlas(L,d,cap,col):
    q,a,s,p,r,v,sg=Q(d)
    O,U=q(),q(1)
    levels=Counter();multiplicity=[0]*(cap+1)
    for ijk in combinations_with_replacement(range(len(L)),3):
        A,C,E=map(L.__getitem__,ijk)
        B=v(s(a(A,C),E),q(2));DD=s(p(A,C),r(B))
        if sg(DD)<=0:continue
        def nrm(x):
            return a(a(p(A,r(x[0])),p(q(2),p(B,p(x[0],x[1])))),p(C,r(x[1])))
        def dis(x,y):return nrm((s(x[0],y[0]),s(x[1],y[1])))
        P=[(O,O),(U,O),(O,U)]
        for i,j,k in product(range(len(L)),repeat=3):
            g,b,c=map(L.__getitem__,(i,j,k))
            G,H=v(s(a(A,g),b),q(2)),v(s(a(C,g),c),q(2))
            Z=(v(s(p(C,G),p(B,H)),DD),v(s(p(A,H),p(B,G)),DD))
            if nrm(Z)==g:P.append(Z)
        E={}
        for i,j in combinations(range(len(P)),2):
            D=dis(P[i],P[j])
            if D in L:E[i,j]=L.index(D)
        def dfs(K,j0,m):
            n=len(K)
            levels[n]+=1;multiplicity[n]=max(multiplicity[n],m)
            if n==cap:return
            for j in range(j0,len(P)):
                D=[E.get((i,j)) for i in K]
                if None not in D:dfs(K+[j],j+1,m+D.count(col))
        dfs([0,1,2],3,ijk.count(col))
    return [levels[k] for k in range(3,cap+1)],multiplicity[3:]

q=Q(3)[0]
ex,m=atlas((q(1),q(8,-4),q(3),q(4),q(7),q(9)),3,12,1)
assert ex==[46,245,1210,3569,6331,7093,5068,2247,567,63]
assert m==[3,4,0,0,0,0,0,0,0,0]
print("twelfth-size exceptional clique atlas boards:",*ex)
print("exceptional t-pair maxima by size 3–12:",*m)

norm=lambda a,b:a*a+a*b+b*b
H={(a,b) for a in range(-2,3) for b in range(-2,3) if norm(a,b) in (0,1,3)}
assert len(H)==13
pal=sorted({norm(a-b,c-d) for (a,c),(b,d) in combinations(H,2)})
assert pal==[1,3,4,7,9,12]
for P,R in (([1,3,4,7,9],4),([1,3,4,7,9,12],9),([1,3,4,7,9,13],9),([1,3,4,7,9,12,13],9)):
    N,ct=gram3([q(x) for x in P],q(R))
    assert ct==0
    print("rational palette",*P,"at squared radius",R,": zero Gram cancellations in",N,"triples")
N,ct=gram3([q(2,-1),q(1),q(2),q(3),q(2,1),q(4)],q(2),3)
assert (N,ct)==(216,0)
print("R12+center or rim-deletion palette: zero Gram cancellations in 216 triples")

def cyc(N,center=False):
    mod={13:(1,)*13,14:(1,-1,1,-1,1,-1,1),15:(1,-1,0,1,-1,1,0,-1,1)}[N]
    m=len(mod)-1
    def q(a):return (a,)+(0,)*(m-1)
    def a(x,y):return tuple(b+c for b,c in zip(x,y))
    def s(x,y):return tuple(b-c for b,c in zip(x,y))
    def p(x,y):
        B=[0]*(2*m-1)
        for i,b in enumerate(x):
            for j,c in enumerate(y):B[i+j]+=b*c
        for k in range(len(B)-1,m-1,-1):
            for i in range(m):B[k-m+i]-=B[k]*mod[i]
        return tuple(B[:m])
    z=(0,1)+(0,)*(m-2)
    Z=[q(1)]
    for _ in range(N):Z.append(p(Z[-1],z))
    assert Z[N]==q(1)
    L=[s(s(q(2),Z[k]),Z[N-k]) for k in range(1,N//2+1)]
    if center:L.append(q(1))
    R=L[0];Y=a(R,R);Y3=p(Y,p(Y,Y));C=[s(Y,t) for t in L]
    for x,y,z in product(C,repeat=3):
        g=s(a(Y3,p(q(2),p(x,p(y,z)))),p(Y,a(p(x,x),a(p(y,y),p(z,z)))))
        assert g!=q(0)
    print(f"R{N} {'+ center ' if center else ''}chord palette: zero Gram cancellations in {len(C)**3} triples")

for N,center in ((13,True),(14,False),(15,False)):
    cyc(N,center)
