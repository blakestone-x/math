"""Direct labeled Pruefer enumeration, without pre-canonical filtering."""
from itertools import product,combinations
from collections import Counter
V=range(8)
def edge(i,j):return tuple(sorted((i,j)))
def encode(E):return ''.join(str(x)+str(y) for x,y in sorted(E))
def key(E):return min(encode([edge((i*h+k)%8,(j*h+k)%8) for i,j in E]) for k in V for h in (-1,1))
def decode(w):
    Z=set()
    live=set(V)
    for i,v in enumerate(w):
        u=min(live-set(w[i:]))
        Z.add(edge(u,v));live.remove(u)
    Z.add(edge(*live))
    return Z
quads=[]
for a,b,c,d in combinations(V,4):
    for e,f in [((a,b),(c,d)),((b,c),(a,d))]:
        quads.append((e,f,(a,c),(b,d)))

from math import isqrt
Q=1<<45
ONE=(Q,Q)
allpairs=set(combinations(V,2))
class Pruned(Exception): pass
def clip(x,y):
    z=(max(x[0],y[0]),min(x[1],y[1]))
    if z[0]>z[1]:raise Pruned
    return z
def plus(x,y):return x[0]+y[0],x[1]+y[1]
def minus(x,y):return x[0]-y[1],x[1]-y[0]
def times(x,y):
    p=x[0]*y[0],x[0]*y[1],x[1]*y[0],x[1]*y[1]
    return min(p)//Q,(max(p)+Q-1)//Q
def ratio(x,y):
    assert y[0]>0
    # Signed endpoints.
    a=y[1] if x[0]>0 else y[0]
    b=y[0] if x[1]>0 else y[1]
    return x[0]*Q//a,(x[1]*Q+b-1)//b
def sqrt(x):
    if x[1]<0:raise Pruned
    return isqrt(Q*max(x[0],0)),isqrt(Q*x[1])+1
def sq(x):
    a,b=x
    return (0 if a*b<=0 else min(a*a,b*b)//Q),(max(a*a,b*b)+Q-1)//Q
def four(x):return x[0]*4,x[1]*4
def quarter(x):return x[0]//4,(x[1]+3)//4
def rank(values):
    # Directly bound the running maximum possible value at each
    # of the seven ranks, assigning intervals in upper-end order.
    out=0;level=0
    for a,b in sorted(values,key=lambda ab:ab[1]):
        if a<=out:continue
        if out==0:
            out=b; level=1
        else:
            while out<a:
                level+=1
                if level>7:raise Pruned
                out=out<<2
            out=min(out,b)
    if out<<(2*(8-level))<Q:raise Pruned
def complete(t,x,y,u,v,op):
    dx=minus(x,y);du=minus(u,v)
    def h(a,b,c):
        if a[1]<=b[1]:return sqrt(minus(times(four(t),a),sq(plus(t,c))))
        return sqrt(minus(times(four(t),b),sq(minus(t,c))))
    z=op(h(x,y,dx),h(u,v,du))
    return ratio(plus(sq(minus(dx,du)),sq(z)),four(t))
def labels(db):
    return {tuple(map(int,db[k:k+2])) for k in range(0,len(db),2)}
def orientations(i,j,a,b):
    return plus if (a<i<b)!=(a<j<b) else minus
def build(D,M,G,H):
    known=D|M|G|H
    cost={e:1+9*(e in G)+30*(e in H)+5*(e in D) for e in known}
    def rules(aim):
        for i,j in sorted(aim):
            for a,b in known:
                if i in (a,b) or j in (a,b): continue
                sides=((a,b),edge(i,a),edge(i,b),edge(j,a),edge(j,b))
                if all(q in known for q in sides):
                    merit=(sum(cost[e] for e in sides)+2)*(1 if (a,b) in D|M else 5)
                    yield merit,(i,j),sides,orientations(i,j,a,b)
    routine=[];done=set()
    while len(known)<28:
        best=min(rules(allpairs-known),default=None)
        if best is None:break
        val,e,ins,op=best
        cost[e]=val
        known.add(e)
        done.add(frozenset(e+ins[0]))
        routine.append((e,ins,op))
    tests=[];additional=list(rules(known))
    for val,e,ins,op in sorted(additional,key=lambda x:x[0]+cost[x[1]]):
        fourset=frozenset(e+ins[0])
        if fourset in done:continue
        tests.append((e,ins,op))
        done.add(fourset)
        if len(tests)==8:break
    return routine,tests,len(known)
def charts():
    # First classify the 8^6 labeled trees before taking the quotient.
    seen=set()
    for w in product(V,repeat=6):
        E=decode(w)
        if any(e in E and f in E for e,f,x,y in quads):continue
        t=key(E)
        if t in seen:continue
        seen.add(t)
        D=labels(t)
        N=[set() for i in V]
        for i,j in D:
            N[i].add(j);N[j].add(i)
        def height(i,j):
            return max([0]+[1+height(k,i) for k in N[i] if k!=j])
        if max(height(i,None) for i in V)!=5:continue
        W=set(V)
        for i in V:W.difference_update(sorted(N[i],key=lambda j:(j-i)%8)[1:-1])
        assert len(W)==6
        C={edge(*q) for i in W if len(q:=N[i]&W)==2}
        assert len(C)==4
        cand=allpairs-D
        for e,f,x,y in quads:
            if x in D and y in D:continue
            if e in D:cand.discard(f)
            if f in D:cand.discard(e)
        assert len(cand)==5 and not C&cand
        for m in (4,5):
            for J in combinations(cand,m):
                M=set(J)
                if any(e in M and f in M and x not in D and y not in D for e,f,x,y in quads):continue
                for g in combinations(C,7-m):
                    G=set(g)
                    cal=any(edge(i,j) in D and len(N[i])==len(N[j])==2
                        and edge(*N[i]) in G and edge(*N[j]) in G
                        and edge(*((N[i]^N[j])-{i,j})) in M for i,j in D)
                    reflect=(t,encode(M),encode(G))==('03040515252637','1416273647','0756')
                    H=set()
                    if reflect:
                        assert not cal
                        H={(0,1)}
                    if cal:
                        cov=build(D,M,G,set())[2]
                        if cov<28:
                            for e in sorted(allpairs-(D|M|G)):
                                nw=build(D,M,G,{e})[2]
                                if nw>cov:H={e};cov=nw
                                if cov==28:break
                    yield D,M,G,H,cal,reflect,N
def run(D,M,G,H,cal,ref,N):
    core,tests,L=build(D,M,G,H)
    dbl=[]
    for u,v in G:
        (p,)=N[u]&N[v]
        dbl.extend((edge(i,u),edge(i,v),edge(i,p)) for i in V if i not in (u,v,p))
    def inside(p,z):
        U=plus(p,ONE);R=sqrt(U)
        S=ratio(times(p,R),plus(ONE,R))
        Z=S if cal else sq(z)
        f=sqrt(minus(U,quarter(Z)))
        m=ratio(p,plus(f,sqrt(minus(ONE,quarter(Z)))))
        low=(max(Q//16384,sq(m)[0]),Q)
        A={e:U for e in D}
        A.update({e:ONE for e in M})
        A.update({e:clip(Z,low) for e in G})
        if H:A[next(iter(H))]=clip(S if ref else sq(z),low)
        for paths in (core,tests):
            for e,ii,op in paths:
                d=complete(*(A[f] for f in ii),op)
                A[e]=clip(A.get(e,low),d)
            short=[clip(sq(m),low)]+[A[e] for e in A.keys()-D-M]
            rank(short)
        k=ratio(m,f)
        for u,v,t in dbl:
            if not all(e in A for e in (u,v,t)):continue
            a,b=plus(A[u],A[v]);mid=(a//2,(b+1)//2)
            term=times(k,minus(mid,plus(A[t],U)))
            short.append(clip(plus(plus(A[t],sq(m)),term),low))
        rank(short)
    hist=Counter()
    stack=[((Q//75,(44*Q+99)//100),(Q//128,Q),0)]
    while stack:
        x,z,n=stack.pop();hist[n]+=1
        try:inside(x,z)
        except Pruned:continue
        assert n<20, (D,M,G,x,z)
        def bisect(i):
            c=sum(i)//2
            return [(i[0],c),(c,i[1])]
        stack.extend((p,y,n+1) for p in bisect(x) for y in ([z] if cal and not H else bisect(z)))
    return sum(hist.values()),max(hist),L
K=Counter()
for C in charts():
    D,M,G,H,cal,ref,N=C
    boxes,depth,L=run(*C)
    K['boxes']+=boxes
    K['depth']=max(K['depth'],depth)
    K['charts']+=1
    K['partial']+=L<28
    K['calibrated']+=cal
    K['reflected']+=ref
    if K['charts']%26==0:print(K,flush=True)
assert K['charts']==156 and K['calibrated']==42 and K['reflected']==1
