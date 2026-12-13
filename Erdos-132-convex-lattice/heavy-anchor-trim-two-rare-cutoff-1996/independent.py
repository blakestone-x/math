"""Two independent strictly convex classes. Check skew frame second moments
on genuinely nonnested anchor/pin lists, including translated triples.
Exact arithmetic on Gaussian integers with rational rotation denominators.
"""
from collections import defaultdict, Counter
from itertools import product
from fractions import Fraction as F

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[0],-a[1])
def sub(a,b):return add(a,neg(b))
def conj(a):return (a[0],-a[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
def norm(a):return a[0]*a[0]+a[1]*a[1]
def div(a,b):
    x,y=mul(a,conj(b))
    return (F(x,norm(b)),F(y,norm(b)))
def argstep(a,b,c):
    return mul(conj(sub(b,a)),sub(c,b))[1]

def audit(A,X):
    assert all(len(W)>=3 and all(argstep(a,b,c)>0 for a,b,c in zip(W,W[1:]+W[:1],W[2:]+W[:2])) for W in A)
    anchors=set(A[0]+A[1])
    pins=X[0]|X[1]
    assert anchors-pins and pins-anchors
    classes=defaultdict(list)
    for W in A:
        for a,b,c in zip(W,W[1:]+W[:1],W[2:]+W[:2]):
            types=tuple(norm(sub(q,p)) for p,q in [(a,b),(b,c),(c,a)])
            classes[types].append((a,sub(b,a)))
    total=same=distinct=double=observed=upper=tests=0
    for signs,triples in classes.items():
        t=len(triples)
        def image(i,x):
            a,d=triples[i]
            return mul(conj(d),sub(x,a))
        def preimage(i,y):
            a,d=triples[i]
            return add(a,div(y,conj(d)))
        sets=[{image(i,x) for x in pins} for i in range(t)]
        for i,k in product(range(t),repeat=2):
            total+=len(sets[i]&sets[k])
        for z,k in product(pins,range(t)):
            observed+=sum(image(i,z) in sets[k] for i in range(t))**2
        centers=Counter()
        for i,j in product(range(t),repeat=2):
            a,e=triples[i]
            b,f=triples[j]
            if e==f:
                same+=1
                if i!=j:double+=1
                upper+=t*len(pins)
                continue
            distinct+=1
            w=div(mul(conj(e),sub(b,a)),sub((1,0),div(conj(e),conj(f))))
            centers[w]+=1
            q=div(conj(e),conj(f))
            dest=[preimage(k,w) for k in range(t)]
            assert dest[i]==dest[j]
            di=max(Counter(dest).values())
            for cls in X:
                domains=[]
                for y in dest:
                    domains.append({z for z in pins if add(y,mul(q,sub(z,y))) in cls})
                W=sum(map(len,domains))
                upper+=W
                assert W*W<=len(pins)*(di*W+2*t*t)
                for k,l in product(range(t),repeat=2):
                    if dest[k]!=dest[l]:
                        assert len(domains[k]&domains[l])<=2
                        tests+=1
        assert max(Counter(e for a,e in triples).values())<=2
        for w,count in centers.items():
            cnt=Counter(preimage(k,w) for k in range(t))
            assert sum(v*(v-1) for v in cnt.values())==count
    assert total*total<=observed*len(anchors)*len(pins)
    assert observed<=upper
    return [total,same,distinct,double,observed,tests]


def turn(z):return (-z[1],z[0])
examples=[]
for base in [[(5,0),(4,3),(3,4)],[(5,0),(3,4)],[(5,0)]]:
    P=base[:]
    for _ in range(3):P.extend([turn(z) for z in P[-len(base):]])
    Q=[add(x,(17,-9)) for x in P]
    for i in range(len(P)):
        for j in [i,(i+1)%len(P)]:
            A=(P[:i]+P[i+1:],Q[:j]+Q[j+1:])
            X=(set(P)-{P[(i+1)%len(P)]},set(Q)-{Q[(j+2)%len(Q)]})
            examples.append(audit(A,X))
print('nonnested tests; profile overlaps, parallel pairs, skew pairs, proper translations, second moment, split checks:')
print(len(examples),*[sum(col) for col in zip(*examples)])

# Independent exact majorants at the lower cube/fourth-root limits.
u,v=F(405,1000),F(609,1000)
n=10**19
assert 56234**4<=n and 2154434**3<=n
loss=12*F(32,56234)*(1/u+1/v)+F(32,n)/(u*v)
assert loss<F(3,100)
eta=3*u*u*v*(1-F(4,100))**4/64
rad=F(200,99)*(F(32,56234)/u)**2+F(45,2*10**9)+2/(u*n)
assert (eta-F(43,56234)/v-F(6,10000))**2>rad
print('direct frame slack > 0.0006')
