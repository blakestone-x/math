"""Reproduce all fourteen-core classes up to nine distances and n>=17.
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
    phi={13:[(-1)**i for i in range(13)],
         14:[(-1)**(i//2) if i%2==0 else 0 for i in range(13)],
         15:[1,1,0,-1,-1,-1,0,1,1]}[N]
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
    if N==13:old.add(one)
    assert len(old)==7
    trials=match=0
    signs=set()
    for k in range(N):
        ang=sorted({cosine(2*j-k) for j in range(int(N==15),N)})
        assert len(ang)>=7
        for u,v in combinations(ang[:4],2):
            b=sub(v,u);b2=mul(b,b)
            once={mul(b2,h) for h in old}
            for r,s in permutations(old,2):
                trials+=1
                a=sub(r,s);a2=mul(a,a);ab=mul(a,b)
                if plus(a2,b2)!=plus(mul(u,ab),mul(b2,r)):continue
                match+=1
                dist={sub(plus(a2,b2),mul(t,ab)) for t in ang}
                if N==13:dist.add(a2)
                if len(dist-once)>2:continue
                assert a==b or a==tuple(-x for x in b),(N,k,a,b)
                signs.add((k+(0 if a==b else N))%(2*N))
    assert all(k%2==0 for k in signs)
    report('polygon',N,'assignment tests / matched / directions',trials,match,sorted(signs))
for n in (13,14,15):circle(n)



def g(a,b): return a*a+a*b+b*b
H={(i,j) for i in range(-2,3) for j in range(-2,3) if g(i,j) in (0,1,3)}
pars=[H|{(-2,0),(-2,2),(0,-2)}, H|{(-2,0),(0,2),(2,-2)},
      (H-{(-1,-1),(-2,1)})|{(2,0),(0,2),(-2,2),(2,1)}]
old={1,3,4,7,9,12,13}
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
    av={x for x in av if len(set(d for _,d in ds[x])-old)<=len(par)-14+2}
    report('pre',len(av))
    dd={x:{y:({ed(x,y)}-old) for y in av if y!=x} for x in av}
    for C in combinations(sorted(par),14):
        K=set(C)
        cores.add(canonical(C))
        assert {ed(a,b) for a,b in combinations(C,2)}==old
        E={x:set(d for y,d in ds[x] if y in K)-old for x in av-K}
        E={x:l for x,l in E.items() if len(l)<=2}
        counts[len(E)]+=1
        def rec(T,R,L):
            if len(T)>=3:yield T
            for i,x in enumerate(R):
                U=L|E[x]
                for y in T:U |=dd[x][y]
                if len(U)<=2:yield from rec(T+(x,),R[i+1:],U)
        for T in rec((),sorted(E),set()):
            assert all(a.denominator==b.denominator==1 for a,b in T)
            allsets.add(tuple(sorted(C+tuple((int(a),int(b)) for a,b in T))))
            ok[len(T)+14]+=1
    report('admissible sites / number of cores',sorted(counts.items()),
          'extensions by order',sorted(ok.items()))
for par in pars:candidates(par)
assert len(cores)==81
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
assert hist[21,9,5]==1
largest=max(classes,key=len)
for n in range(19,22):
    inside={canonical(S) for S in combinations(largest,n)}
    assert inside<=classes
    report('order / inside largest / outside',n,len(inside),
           sum(len(T)==n for T in classes-inside))
catalogue=''.join(lines)
report('catalogue sha256',hashlib.sha256(catalogue.encode('ascii')).hexdigest())
if sys.argv[1:]==['--catalogue']:
    sys.stdout.buffer.write(catalogue.encode('ascii'))
