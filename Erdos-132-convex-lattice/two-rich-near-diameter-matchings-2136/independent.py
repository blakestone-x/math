"""Independent exact checks for 2136. One two-block Euclidean witness;
no numerical assumption in radical branch separation, no claim of optimal constants."""
from itertools import combinations, product
from fractions import Fraction as Q
from math import isqrt
from random import Random

def plus(a,b): return (a[0]+b[0],a[1]+b[1])
def minus(a,b): return (a[0]-b[0],a[1]-b[1])
def times(q,v): return (q*v[0],q*v[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def sq(v): return v[0]**2+v[1]**2
def rot(t): return ((1-t*t)/(1+t*t),2*t/(1+t*t))

# Deterministic block recipe and perfect matching, no genericity assumption.
RNG=Random(2136)
b=1+Q(1,10**12)
def step(j):
    return times(b if j%2 else 1,rot(Q(RNG.randint(-100000,100000),10**12)))
def block(i):
    h=Q(i,1000)
    loc=(Q(1732,1000)*h,-h)
    base=rot(h)
    def rigid(v):return plus(loc,mul(v,base))
    vectors=[step(j) for j in range(8)]
    def pt(J):
        p=(-3,0)
        for v in J:p=plus(p,vectors[v])
        return rigid(p)
    left=list(combinations(range(8),3)); right=list(combinations(range(8),4))
    L=list(map(pt,left)); U=list(map(pt,right))
    graph=[[j for j,Y in enumerate(right) if set(X)<=set(Y)] for X in left]
    take={}
    def aug(i,seen):
        for v in graph[i]:
            if v not in seen:
                seen.add(v)
                if v not in take or aug(take[v],seen):
                    take[v]=i
                    return True
        return False
    for x in range(56): assert aug(x,set())
    for y in range(70):
        if y not in take:
            take[y]=len(L)
            L.append(minus(U[y],mul(base,step(len(L)))))
    assert len(set(L+U))==140 and len(set(take.values()))==70
    lens=[sq(minus(a,z)) for a,z in product(L,U)]
    assert min(lens.count(1),lens.count(b*b))>=147
    assert all(sq(minus(L[k],U[y])) in (1,b*b) for y,k in take.items())
    assert all(sq(u)<Q(1,10000) for u in L)
    assert all(sq(minus(u,(1,0)))<Q(1,10000) for u in U)
    return L,U
L,U=block(0); M,V=block(1)
assert len(set(L+U+M+V))==280
s={sq(minus(a,z)) for a,z in product(L,V)}
assert len(s)==4900 and min(s)>b*b
print('two 140-pin rational blocks, perfect edges, all 4900 longer labels distinct')

# For each cross-block defining pair and assigned radii, compute exact
# radical and enclose x and y between consecutive multiples of 10^-38
# widened by one unit on the upper side; pins are all rational.
K=10**38
def slab(c,s,z):
    # c+z sqrt(s); c,s,z rational
    q=s*z*z
    r=isqrt((K*K*q.numerator)//q.denominator)
    k=c.numerator*K//c.denominator
    return k+r if z>=0 else k-r-1

def positions(p,q):
    if p[0]>q[0]: p,q=q,p
    u,v=minus(q,p)
    D=u*u+v*v
    assert u>0
    for a,c in product((1,b*b),repeat=2):
        t=(D+a-c)/(2*D)
        G=a/D-t*t
        assert G>0
        x=slab(p[0]+u*t,G,-v)
        y=slab(p[1]+v*t,G,u)
        assert 495*K//1000<=x<x+2<=505*K//1000
        assert 861*K//1000<=y<y+2<=871*K//1000
        yield x,y

sat=[x for p,q in product(L+U,M+V) for x in positions(p,q)]
sat.sort()
assert all(x+2<X for ((x,y),(X,Y)) in zip(sat,sat[1:]))
print('all',len(sat),'satellites in the third box; pairwise distinct by disjoint exact x intervals')
for n in range(280,78681):
    complete,rem=divmod(n-280,4)
    assert 2*147+4*complete>n and 32*4900>=n
print('all 78401 deletion counts 280 through 78680 retain strict richness even discarding all partial edge credits')

for m in range(14,10001):
    assert (Q(2*m-4)*28/29-1)**2>=1+32*m
for m in range(14):
    for x in range(m+1):
        if m==x: continue
        assert min(2*x*x-4*x-4+24*(m-x),x*279+12*(m-x)-282)<280
print('component ceilings through m=10000 and all small exceptional pairs pass')
