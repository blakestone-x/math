"""Reproduce all eleven-site six-distance core classes up to nine distances and n>=18.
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

def circle(N,add,S):
    # Cyclotomic polynomial for 2N-th primitive roots, increasing powers.
    phi={10:[1,0,-1,0,1,0,-1,0,1],11:[(-1)**i for i in range(11)],12:[1,0,0,0,-1,0,0,0,1],13:[(-1)**i for i in range(13)],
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
    def exp(j):return rem([0]*(j%(2*N))+[1])
    def inv(t):
        rows=[[F(x) for x in T] for T in zip(*(mul(t,exp(i)) for i in range(f)),one)]
        for i in range(f):
            b=next(a for a in range(i,f) if rows[a][i])
            rows[i],rows[b]=rows[b],rows[i]
            rows[i]=[x/rows[i][i] for x in rows[i]]
            for j in range(f):
                if j!=i and rows[j][i]:rows[j]=[x-rows[j][i]*y for x,y in zip(rows[j],rows[i])]
        result=tuple(row[-1] for row in rows)
        assert mul(result,t)==one
        return result
    old={sub(two,cosine(2*j)) for j in range(1,N//2+1)}
    if add:old.add(one)
    assert len(old)==(5 if (N,add)==(11,0) else 6)
    b=9-len(old)
    # encode points by ordinary/conjugate coordinates
    zero=rem([])
    def norm(z):return mul(z[0],z[1])
    def polar(x,k):return (mul(x,exp(k)),mul(x,exp(-k)))
    def d2(p,q):return norm((sub(p[0],q[0]),sub(p[1],q[1])))
    T={polar(one,2*j) for j in S}
    if add:T.add((zero,zero))
    assert len(T)==11 and {d2(p,q) for p,q in combinations(T,2)}==old
    R={(zero,zero)}
    for k in range(N):
        ang=sorted({cosine(2*j-k) for j in S})
        assert len(ang)>=b+2
        for u,v in combinations(ang[:b+2],2):
            bb=sub(v,u);b2=mul(bb,bb)
            once={mul(b2,h) for h in old}
            for r,s in permutations(old,2):
                a=sub(r,s);a2=mul(a,a);ab=mul(a,bb)
                if plus(a2,b2)!=plus(mul(u,ab),mul(b2,r)):continue
                dist={sub(plus(a2,b2),mul(t,ab)) for t in ang}
                if add:dist.add(a2)
                if len(dist-once)>b:continue
                R.add(polar(mul(a,inv(bb)),k))
    E={x:{d2(x,y) for y in T}-old for x in R-T}
    dd={x:{y:{d2(x,y)}-old for y in E if y!=x} for x in E}
    C=Counter()
    def rec(V,R,L):
        C[len(V)]+=1
        for i,x in enumerate(R):
            U=L|E[x]
            for y in V:U|=dd[x][y]
            if len(U)<=b:rec(V+(x,),R[i+1:],U)
    rec((),sorted(E),set())
    assert max(C)<=6
    report(N,add,sorted(set(range(N))-set(S)),len(old),len(E),sorted(C.items()),flush=True)
circ=Counter()
for N,add in ((10,1),(11,1),(11,0),(12,1),(12,0),(13,0)):
 for j in range(1,N//2+1) if N+add==13 else [None]:
    missing=({0,j} if j else ({0} if N+add==12 else set()))
    circ[5 if (N,add)==(11,0) else 6]+=1
    circle(N,add,sorted(set(range(N))-missing))
assert circ=={5:1,6:15}

def g(a,b): return a*a+a*b+b*b
H={(i,j) for i in range(-2,3) for j in range(-2,3) if g(i,j) in (0,1,3)}
pars=[H|{(-2,0),(-2,2),(0,-2)}, H|{(-2,0),(0,2),(2,-2)},
      (H-{(-1,-1),(-2,1)})|{(2,0),(0,2),(-2,2),(2,1)}]
def ed(P,Q):return g(P[0]-Q[0],P[1]-Q[1])
def canonical(points):
    def orbit(k):
        for _ in range(6):
            a=min(k)
            yield tuple(sorted((x-a[0],y-a[1]) for x,y in k))
            k=[(-y,x+y) for x,y in k]
    return min(*orbit(points),*orbit([(y,x) for x,y in points]))


Cs={canonical(T) for P in pars for T in combinations(sorted(P),11)
                  if len({ed(a,b) for a,b in combinations(T,2)})<=6}
bases=Counter(tuple(sorted({ed(a,b) for a,b in combinations(T,2)})) for T in Cs)
assert Counter(len({ed(a,b) for a,b in combinations(T,2)}) for T in Cs)=={5:3,6:49}
report("lattice cores",sorted(bases.items()))
from math import isqrt
def candidates(T):
    O={ed(a,b) for a,b in combinations(T,2)}
    R={}
    for a,b,c in combinations(T,3):
        x,y=a;u,v=b;w,z=c
        A=2*(u-x)+v-y;B=u-x+2*(v-y)
        C=2*(w-x)+z-y;D=w-x+2*(z-y)
        den=A*D-B*C
        if den==0:continue
        s=g(u,v)-g(x,y);r=g(w,z)-g(x,y)
        X=D*s-B*r;Y=A*r-C*s
        R[F(X,den),F(Y,den)]=0
    for a,b in combinations(T,2):
      u,v=b[0]-a[0],b[1]-a[1]
      L=g(u,v)
      for r,s in product(O,repeat=2):
        x=F(r-s+L,2*L)
        h2=F(r,L)-x*x
        if h2<0:continue
        Z=(a[0]+x*u,a[1]+x*v)
        h2=h2/3
        t=F(isqrt(h2.numerator),isqrt(h2.denominator))
        if t*t==h2:
             for e in (t,-t):
                R[Z[0]-e*(u+2*v),Z[1]+e*(2*u+v)]=0
        else:
             E={(ed(Z,p)+3*h2*L,(p[0]-a[0])*v-(p[1]-a[1])*u) for p in T}
             if len(E-{(x,0) for x in O})<=9-len(O):
                raise ValueError('irrational candidate not excluded')
    E={x:{ed(x,y) for y in T}-O for x in R.keys()-set(T)}
    return O,{x:l for x,l in E.items() if len(l)<=9-len(O)}
allsets=set()
bad=Counter()
singles=Counter()
counts=Counter()
def recbase(C):
    O,E=candidates(C)
    singles[len(E)]+=1
    V=sorted(E)
    I=range(len(V))
    dd={i:{j:{ed(V[i],V[j])}-O for j in I if j!=i} for i in I}
    E={i:E[V[i]] for i in I}
    add3={w for w in combinations(I,3) for x,y,z in [w]
          if len(E[x]|E[y]|E[z]|dd[x][y]|dd[x][z]|dd[y][z])<=7-len(O)}
    def rec(T,R,L):
        if len(T)>=7:
            counts[len(T)+11]+=1
            X=tuple(V[i] for i in T)
            assert all(a.denominator==b.denominator==1 for a,b in X)
            allsets.add(canonical(C+tuple((int(a),int(b)) for a,b in X)))
            if not any(w in add3 for w in combinations(T,3)):
                bad[len(T)+11]+=1
        for i,x in enumerate(R):
            U=L|E[x]
            if len(U)>9-len(O):continue
            for y in T:U |=dd[x][y]
            if len(U)<=9-len(O):rec(T+(x,),R[i+1:],U)
    rec((),list(I),set())
for C in sorted(Cs):recbase(C)
report('candidate frequencies',sorted(singles.items()))
report('marked placements and nonextendible markings',sorted(counts.items()),sorted(bad.items()))
classes=allsets


def independent(T):
    # Intrinsic stamp: enumerate ordered nearest pairs + both orientations.
    def stamp(a,b,t):
        def side(p):
            det=(b[0]-a[0])*(p[1]-a[1])-(b[1]-a[1])*(p[0]-a[0])
            return t*((det>0)-(det<0))
        return tuple(sorted((ed(p,a),ed(p,b),side(p)) for p in T))
    return min(stamp(a,b,t) for a,b in permutations(T,2)
               if ed(a,b)==1 for t in (1,-1))
assert len({independent(T) for T in Cs})==len(Cs)
assert len({independent(T) for T in classes})==len(classes)

hist=Counter()
rich=Counter()
palettes=Counter()
lines=[]
for T in sorted(classes,key=lambda t:(len(t),t)):
    n=len(T)
    c=Counter(ed(a,b) for a,b in combinations(T,2))
    assert min(c)==1 and len(c)<=9
    assert sum(c.values())==n*(n-1)//2 and len(set(T))==n
    hist[n,len(c),sum(v<=n for v in c.values())]+=1
    rich[n,tuple(sorted(u for u,v in c.items() if v>n))]+=1
    palettes[n,tuple(sorted(c))]+=1
    lines.append(json.dumps([n,T,sorted(c.items())],separators=(',',':'))+'\n')
report('lattice cores / classes',len(Cs),len(classes))
report('n,d,rare : types',sorted(hist.items()))
report('n,all labels : types',sorted(palettes.items()))
report('n,rich squared labels : types',sorted(rich.items()))
report('largest',lines[-1],end='')


# No shift of the marked core is presumed in this negative test.
def core14(T):
    for S in combinations(T,14):
        if len({ed(a,b) for a,b in combinations(S,2)})<=7:return True
    return False
report('14/7 core test',sorted(Counter((len(T),core14(T)) for T in classes).items()))
catalogue=''.join(lines)
report('lattice catalogue sha256',hashlib.sha256(catalogue.encode('ascii')).hexdigest())
if sys.argv[1:]==['--catalogue']:
    sys.stdout.buffer.write(catalogue.encode('ascii'))
