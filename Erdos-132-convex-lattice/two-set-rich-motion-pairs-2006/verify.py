"""Integer diagnostics for paired quotients. No packages or trigonometric floats."""
from collections import Counter,defaultdict
from itertools import product
from math import gcd
from functools import cmp_to_key

def plus(p,q):return p[0]+q[0],p[1]+q[1]
def sub(p,q):return p[0]-q[0],p[1]-q[1]
def sq(p):return p[0]*p[0]+p[1]*p[1]
def dist(p,q):return sq(sub(p,q))
def turn(t,p):
    x,y=p
    return ((x,y),(-y,x),(-x,-y),(y,-x))[t%4]
def act(g,x):return plus(turn(g[0],x),g[1])
def inv(g):return -g[0]%4,turn(2-g[0],g[1])
def comp(g,h):return (g[0]+h[0])%4,act(g,h[1])
def ch(g,a):return tuple(act(g,p) for p in a)
def nearest(p,X,k):
    return sorted((z for z in X if p!=z),key=lambda z:(dist(z,p),z))[:k]
def length(a):return dist(*a)
def angle(a):
    x,y=sub(a[1],a[0])
    z=gcd(x,y)
    return x//z,y//z
def half(v):return v[1]<0 or (v[1]==0 and v[0]<0)
def cmp(a,b):
    p,q=angle(a),angle(b)
    if half(p)!=half(q):return 1 if half(p) else -1
    v=p[0]*q[1]-p[1]*q[0]
    return -v if v else (a>b)-(a<b)

def chordlist(X,k,M,rev):
    W=sorted(((x,y) for x in X for y in nearest(x,X,k)),
             key=cmp_to_key(cmp),reverse=rev)
    N=len(W)
    ranks={a:i for i,a in enumerate(W)}
    starts=defaultdict(set)
    for a in W:starts[angle(a)].add(a[0])
    C=set()
    for i,a in enumerate(W):
        for j in range(i+1,i+min(N,M+1)):C.add((a,W[j%N]))
        for p in nearest(a[0],starts[angle(a)],M):
            b=(p,plus(p,sub(a[1],a[0])))
            if b in ranks:C.add((a,b))
    assert len(C)<=2*N*M
    return ranks,C

def audit(X,Y,G,m,M):
    n=max(len(X),len(Y))
    k=min(n-1,(28*n+m-1)//m)
    A,F=chordlist(X,k,M,True)
    D,H=chordlist(Y,k,M,False)
    assert len(set(G))==len(G)
    N=Counter()
    L=defaultdict(list)
    for g in G:
        assert sum(act(g,p) in Y for p in X)>=m
        B=[(a,ch(g,a)) for a in A if ch(g,a) in D]
        assert 2*len(B)>=m
        for (a,_),(_,d) in product(B,repeat=2):L[a,d].append(g)
    Rocc=Counter()
    for g,h in product(G,repeat=2):
        if g==h:continue
        R,B=comp(h,inv(g)),comp(inv(h),g)
        assert comp(comp(g,B),inv(g))==inv(R)
        Rocc[R,B]+=1
    cap=max(Rocc.values())
    record=Counter();cc=defaultdict(set);dd=defaultdict(set)
    for (a,d),I in L.items():
        by=defaultdict(list)
        b={g:ch(g,a) for g in I}
        c={g:ch(inv(g),d) for g in I}
        for g in I:by[g[0]].append(g)
        sing=sorted(v[0] for v in by.values() if len(v)==1)
        if sing and len(sing)<len(I):N["mixed"]+=1
        def add(g,h):
            if (b[g],b[h]) not in H or (c[g],c[h]) not in F:return False
            R,B=comp(h,inv(g)),comp(inv(h),g)
            assert ch(R,b[g])==b[h] and ch(B,c[g])==c[h]
            cc[R].add((b[g],b[h]));dd[B].add((c[g],c[h]))
            record[g,h]+=1
            return True
        sr=0
        for g,h in zip(sing,sing[1:]):
            u=(D[b[h]]-D[b[g]])%len(D)
            v=(A[c[h]]-A[c[g]])%len(A)
            sr+=u+v
            if max(u,v)<=M:
                assert add(g,h)
                N["single"]+=1
        assert sr<=len(A)+len(D)
        miss=0
        for block in by.values():
            if len(block)<2:continue
            for g in block:
                h=min((r for r in block if r!=g),key=lambda r:(dist(b[r][0],b[g][0]),r))
                assert dist(c[g][0],c[h][0])==min(dist(c[g][0],c[r][0]) for r in block if r!=g)
                if add(g,h):N["equal"]+=1
                else:miss+=1
        assert miss*M<=7*(len(A)+len(D))
    w=sum(record.values())
    assert w==N["single"]+N["equal"]
    for (g,h),x in record.items():
        assert x<=len(cc[comp(h,inv(g))])*len(dd[comp(inv(h),g)])
    assert w<=cap*sum(map(len,cc.values()))*sum(map(len,dd.values()))
    assert sum(map(len,cc.values()))<=len(H)
    assert sum(map(len,dd.values()))<=len(F)
    assert 4*M*w>=M*len(G)*m*m-4*k*k*n*n*(M+16*k*n)
    assert min(N.values())>0 and N["mixed"]>0
    print("n, t, m, M:",n,len(G),m,M,"; joint maximum:",cap,
          "; mixed lists, singleton, equal:",N["mixed"],N["single"],N["equal"])

def disks():
    X=set(product(range(-2,3),repeat=2))
    c=0
    for code in range(512):
        W=[p for i,p in enumerate(sorted(product(range(-1,2),repeat=2))) if code>>i&1]
        if len(W)<2:continue
        r={w:min(dist(w,u) for u in W if u!=w) for w in W}
        assert max(sum(dist(w,z)<=r[w] for w in W) for z in X)<=7
        c+=1
    print("closed nearest-neighbor systems:",c)
disks()
X=set(product(range(-1,2),repeat=2))
G=[(j,v) for j in range(4) for v in [(0,0),(1,0),(0,-1)]]
for Y in (X,(X-{(1,1)})|{(2,-1)}):
    for M in (3,50):audit(X,Y,G,5,M)
