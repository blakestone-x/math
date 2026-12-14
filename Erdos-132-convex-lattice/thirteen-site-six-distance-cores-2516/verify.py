"""Reproduce all thirteen-site six-distance core classes up to nine distances and n>=17.
python3 -IB verify.py [--catalogue]
"""
import hashlib, json, sys

def report(*a,**kw):
    if sys.argv[1:]!=["--catalogue"]:
        print(*a,**kw)
from itertools import combinations, permutations, product
from fractions import Fraction as F
from collections import Counter
from functools import lru_cache

def circle(N):
    # Cyclotomic polynomial for 2N-th primitive roots, increasing powers.
    phi={12:[1,0,0,0,-1,0,0,0,1],13:[(-1)**i for i in range(13)],
         }[N]
    f=len(phi)-1
    def rem(a):
        a=list(a)+[0]*f
        for i in range(len(a)-1,f-1,-1):
            for j in range(f):
                a[i-f+j]-=a[i]*phi[j]
        return tuple(a[:f])
    def plus(a,b):return tuple(u+v for u,v in zip(a,b))
    def sub(a,b):return tuple(u-v for u,v in zip(a,b))
    @lru_cache(None)
    def mul(a,b):
        y=[0]*(2*f-1)
        for i,x in enumerate(a):
            if x:
                for j,z in enumerate(b):
                    y[i+j]+=x*z
        return rem(y)
    def cosine(j):
        return plus(rem([0]*(j%(2*N))+[1]),rem([0]*((-j)%(2*N))+[1]))
    one=rem([1]);two=rem([2])
    old={sub(two,cosine(2*j)) for j in range(1,N//2+1)}
    if N==12:old.add(one)
    assert len(old)==6
    trials=match=0
    signs=set()
    shifted=0
    for k in range(N):
        ang=sorted({cosine(2*j-k) for j in range(N)})
        assert len(ang)>=6
        for u,v in combinations(ang[:5],2):
            b=sub(v,u);b2=mul(b,b)
            once={mul(b2,h) for h in old}
            for r,s in permutations(old,2):
                trials+=1
                a=sub(r,s);a2=mul(a,a);ab=mul(a,b)
                if plus(a2,b2)!=plus(mul(u,ab),mul(b2,r)):continue
                match+=1
                dist={sub(plus(a2,b2),mul(t,ab)) for t in ang}
                if N==12:dist.add(a2)
                if len(dist-once)>3:continue
                if a==b or a==tuple(-x for x in b):
                    signs.add((k+(0 if a==b else N))%(2*N))
                else:
                    assert N==12 and k%2==1
                    assert a2 in {mul(b2,mul(cosine(j),cosine(j))) for j in (1,3,5)}
                    shifted+=1
    assert all(k%2==0 for k in signs)
    report('polygon',N,'assignments / matched / vertex directions / shifted tests',
           trials,match,len(signs),shifted)
    if N!=12:return
    def radical(u,v):  # u + v sqrt(3)
        return plus(rem([u]),mul(rem([v]),cosine(2)))
    oldcounts=Counter(sub(two,cosine(2*(i-j))) for i,j in combinations(range(12),2))
    oldcounts[one]+=12
    q24={radical(i,j):(i,j) for i in range(10) for j in range(-3,4)}
    treatments=[]
    for z in (1,3,5):
        radius=cosine(z)
        r2=mul(radius,radius)
        single=Counter(sub(plus(one,r2),mul(radius,cosine(2*i-1))) for i in range(12))
        single[r2]+=1
        extra=set(single)-old
        assert len(extra)==3 and all(E!=extra for E in treatments)
        treatments.append(extra)
        def chord(t):return mul(r2,sub(two,cosine(2*t)))
        allowed=[t for t in range(1,7) if chord(t) in old|extra]
        report('ring',z,'new / allowed',sorted(q24[a] for a in extra),allowed)
        good=lambda A:all(chord(b-a) in old|extra for a,b in combinations(A,2))
        assert not any(good(A) for A in combinations(range(12),5))
        good4=[A for A in combinations(range(12),4) if good(A)]
        assert len(good4)==(0 if z==3 else 12)
        if not good4:continue
        W=good4[0]
        assert set(good4)=={tuple(sorted((i+j)%12 for i in W)) for j in range(12)}
        C=oldcounts.copy()
        for _ in W:C.update(single)
        C.update(chord(b-a) for a,b in combinations(W,2))
        assert sum(C.values())==136 and len(C)==9 and sum(u<=17 for u in C.values())==6
        report('indices',W,'squared labels and counts',sorted((q24[a],v) for a,v in C.items()))
for n in (12,13):circle(n)

def g(a,b): return a*a+a*b+b*b
H={(i,j) for i in range(-2,3) for j in range(-2,3) if g(i,j) in (0,1,3)}
pars=[H]
old={1,3,4,7,9,12}
def trial(a,b,c):
    x,y=a;u,v=b;w,z=c
    A=2*(u-x)+v-y;B=u-x+2*(v-y)
    C=2*(w-x)+z-y;D=w-x+2*(z-y)
    den=A*D-B*C
    if den==0:return
    t=g(x,y)
    s=g(u,v)-t;r=g(w,z)-t
    for p,q,k in [(0,0,0),*product(old,repeat=3)]:
        X=D*(s+p-q)-B*(r+p-k);Y=A*(r+p-k)-C*(s+p-q)
        if not p or g(X-den*x,Y-den*y)==p*den**2:
            yield F(X,den),F(Y,den)
def ed(P,Q):return g(P[0]-Q[0],P[1]-Q[1])
def canonical(points):
    def orbit(k):
        for _ in range(6):
            a=min(k)
            yield tuple(sorted((x-a[0],y-a[1]) for x,y in k))
            k=[(-y,x+y) for x,y in k]
    return min(*orbit(points),*orbit([(y,x) for x,y in points]))
cores=set()
allsets=set()
def candidates(par):
    av={x for a,b,c in combinations(sorted(par),3) for x in trial(a,b,c)}
    report('generated',len(av))
    ds={x: [(p,ed(x,p)) for p in par] for x in av}
    counts=Counter(); ok=Counter()
    av={x for x in av if len(set(d for _,d in ds[x])-old)<=len(par)-13+3}
    report('pre',len(av))
    dd={x:{y:({ed(x,y)}-old) for y in av if y!=x} for x in av}
    for C in combinations(sorted(par),13):
        K=set(C)
        cores.add(canonical(C))
        assert {ed(a,b) for a,b in combinations(C,2)}==old
        E={x:set(d for y,d in ds[x] if y in K)-old for x in av-K}
        E={x:l for x,l in E.items() if len(l)<=3}
        counts[len(E)]+=1
        assert len(E)==24 and all(a.denominator==b.denominator==1 for a,b in E)
        assert all(g(*x) in (4,7,9) for x in E)
        report('squared norm / new labels',sorted(Counter((int(g(*x)),tuple(map(int,sorted(y)))) for x,y in E.items()).items()))
        def rec(T,R,L):
            if len(T)>=4:yield T
            for i,x in enumerate(R):
                U=L|E[x]
                for y in T:U |=dd[x][y]
                if len(U)<=3:yield from rec(T+(x,),R[i+1:],U)
        for T in rec((),sorted(E),set()):
            assert len(T)==4 or any(len(E[x])==1 for x in T)
            allsets.add(tuple(sorted(C+tuple((int(a),int(b)) for a,b in T))))
            ok[len(T)+13]+=1
    report('admissible sites / number of cores',sorted(counts.items()),
          'extensions by order',sorted(ok.items()))
for par in pars:candidates(par)
assert len(cores)==1
classes={canonical(T) for T in allsets}

def independent(T):
    # Intrinsic stamp: enumerate ordered nearest pairs + both orientations.
    def stamp(a,b,t):
        def side(p):
            det=(b[0]-a[0])*(p[1]-a[1])-(b[1]-a[1])*(p[0]-a[0])
            return t*((det>0)-(det<0))
        return tuple(sorted((ed(p,a),ed(p,b),side(p)) for p in T))
    return min(stamp(a,b,t) for a,b in permutations(T,2)
               if ed(a,b)==1 for t in (1,-1))
assert len({independent(T) for T in cores})==len(cores)
assert len({independent(T) for T in classes})==len(classes)

hist=Counter()
rich=Counter()
palettes=Counter()
lines=[]
for T in sorted(classes,key=lambda t:(len(t),t)):
    n=len(T)
    c=Counter(ed(a,b) for a,b in combinations(T,2))
    assert min(c)==1 and old<=c.keys() and len(c)<=9
    assert sum(c.values())==n*(n-1)//2 and len(set(T))==n
    hist[n,len(c),sum(v<=n for v in c.values())]+=1
    rich[n,tuple(sorted(u for u,v in c.items() if v>n))]+=1
    palettes[n,tuple(sorted(c.keys()-old))]+=1
    lines.append(json.dumps([n,T,sorted(c.items())],separators=(',',':'))+'\n')
report('cores / embedded sets / classes',len(cores),len(allsets),len(classes))
report('n,d,rare : types',sorted(hist.items()))
report('n,extra labels : types',sorted(palettes.items()))
report('n,rich squared labels : types',sorted(rich.items()))
report('largest',lines[-1],end='')


# No shift of the marked core is presumed in this negative test.
def core14(T):
    for S in combinations(T,14):
        if len({ed(a,b) for a,b in combinations(S,2)})<=7:return True
    return False
exceptions=[T for T in sorted(classes) if len(T)==17 and not core14(T)]
report('no 14-core, lattice',exceptions)
catalogue=''.join(lines)
report('lattice catalogue sha256',hashlib.sha256(catalogue.encode('ascii')).hexdigest())
if sys.argv[1:]==['--catalogue']:
    sys.stdout.buffer.write(catalogue.encode('ascii'))
