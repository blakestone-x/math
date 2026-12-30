"""Independent finite regression checks of kernel equivalence and extreme families."""
from itertools import product
from random import Random
from fractions import Fraction

def proper(n,E,w):
    c=[0]*n
    for (u,v),q in zip(E,w):c[u]+=q;c[v]+=q
    return all(c[u]!=c[v] for u,v in E)
def brute(n,E,W):
    return any(proper(n,E,w) for w in product(W,repeat=len(E)))
def kernel(n,E,k,W):
    I=set(range(k,n));U=set();low=set()
    N=[set() for _ in range(n)]
    for u,v in E:N[u].add(v);N[v].add(u)
    R=2*k+1 if min(W)>=0 or max(W)<=0 else 3*k+1
    while True:
        v=next((v for v in range(k) if v not in low and len(N[v]&(I-U))<R),None)
        if v is None:break
        low.add(v);U|=N[v]&I
    core=sorted(set(range(k))|U);pos={v:i for i,v in enumerate(core)}
    F=[(pos[u],pos[v]) for u,v in E if u in pos and v in pos]
    m=len(core)
    for v in range(k):
        if v not in low:
            F.extend((v,m+j) for j in range(R));m+=R
    assert m<=2*k*R
    return m,F,len(I-U),k-len(low)
rng=Random(20261230)
checks=reductions=high=0
Ws=[(0,1),(1,2),(-2,-1),(-2,1),(-1,0,2),(0,2,5),(-5,-1,0)]
for _ in range(420):
    k=rng.choice((1,2));n=k+rng.randrange(0,11);W=rng.choice(Ws)
    E=[(u,v) for u in range(k) for v in range(u+1,n) if rng.randrange(4)!=0]
    m,F,drop,h=kernel(n,E,k,W)
    if max(len(E),len(F))>14 or (len(W)==3 and max(len(E),len(F))>10):continue
    a=brute(n,E,W);b=brute(m,F,W)
    assert a==b,(n,E,k,W,m,F,a,b)
    checks+=1;reductions+=drop>0;high+=h>0
# Test exact rational extremes, including mixed-sign highly asymmetric values.
for i in range(20000):
    k=rng.randrange(1,31);a,b=sorted((Fraction(rng.randint(-1000,1000),rng.randint(1,100)),Fraction(rng.randint(-1000,1000),rng.randint(1,100))))
    if a==b:b+=1
    delta=b-a
    if a>=0:base=Fraction(rng.randint(0,1000),rng.randint(1,100))
    elif b<=0:base=-Fraction(rng.randint(0,1000),rng.randint(1,100))
    else:base=Fraction(rng.randint(-1000,1000),rng.randint(1,100))
    m=(2*k+1 if a>=0 or b<=0 else 3*k+1)+rng.randrange(10)
    L=k*min(0,a);U=k*max(0,b)
    fams=[[base+m*a+j*delta for j in range(k+1)],[base+m*b-j*delta for j in range(k+1)]]
    good=[f for f in fams if all(x<L or x>U for x in f)]
    assert good and all(len(set(f))==k+1 for f in good)
# Construct a proper weighting when the retained alphabet exceeds individual degree,
# via the independent last-variable-of-linear-factor argument.
grid=0
for _ in range(350):
    n=rng.randrange(2,10)
    E=[(u,v) for u in range(n) for v in range(u+1,n) if rng.randrange(3)==0]
    D=[sum(v in e for e in E) for v in range(n)]
    if any(D[u]==D[v]==1 for u,v in E) or not E:continue
    factors=[]
    for u,v in E:
        terms={i:(int(u in e)-int(v in e)) for i,e in enumerate(E)}
        factors.append({i:a for i,a in terms.items() if a})
    maxdeg=2*max(D)-2; W=list(range(-maxdeg//2,maxdeg-maxdeg//2+1));w=[]
    for i in range(len(E)):
        forb=set()
        for f in factors:
            if max(f)==i:forb.add(-sum(a*w[j] for j,a in f.items() if j<i)//f[i])
        w.append(next(a for a in W if a not in forb))
    assert proper(n,E,w)
    grid+=1
print(f'Brute-force small graph kernel equivalence: {checks} cases, {reductions} with deleted residual vertices, {high} with high replacement')
print('Exact rational candidate-family inequalities: 20000 checks')
print(f'Constructive large-alphabet grid cases: {grid}')
print('PASS')
