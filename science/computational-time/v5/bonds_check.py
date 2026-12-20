"""Small exact overlap checks and finite-sample stress tests for bonds.md.

Python 3 + NumPy. The asymptotic theorem is analytic. Coarse longest-path
lengths on accessible sample sizes can give very poor estimates of its limit.
"""
import itertools
import math
from fractions import Fraction
import numpy as np
from collections import Counter

def fact(n):
    return math.factorial(n)

def overlap_moments(n, d, k, p):
    """First and second binomial moments on a unit d-orthant cube."""
    first=Fraction(math.perm(n,k),fact(k)**d)*p**(k-1)
    second=Fraction(0)
    seen=Counter()
    for m in range(k+1):
        total=2*k-m
        if total>n:continue
        for a in itertools.combinations(range(k),m):
            for b in itertools.combinations(range(k),m):
                # Number of common runs in the two ordered tuples.
                r=m-sum(a[i]==a[i-1]+1 and b[i]==b[i-1]+1 for i in range(1,m))
                seen[r]+=1
                ia=(-1,)+a+(k,)
                ib=(-1,)+b+(k,)
                # Interleave nonshared entries in each gap. All coordinates
                # must respect the same pair of path orders.
                exts=1
                for j in range(m+1):
                    x=ia[j+1]-ia[j]-1
                    y=ib[j+1]-ib[j]-1
                    exts*=math.comb(x+y,x)
                term=math.perm(n,total)*Fraction(exts,fact(total))**d
                second+=term*p**(2*(k-1)-(m-r))
    assert all(f<=k**(3*r) for r,f in seen.items())
    return first,second

def enumerated(n,d,k):
    """Fix the first coordinate ranking, enumerate all others and all bond masks."""
    pairs=list(itertools.combinations(range(n),2))
    path_candidates=list(itertools.combinations(range(n),k))
    signed=[]
    for coords in itertools.product(itertools.permutations(range(n)),repeat=d-1):
        legal=[(i,j) for i,j in pairs if all(x[i]<x[j] for x in coords)]
        supports=[]
        for path in path_candidates:
            edges=list(zip(path,path[1:]))
            if all(e in legal for e in edges):
                supports.append(sum(1<<legal.index(e) for e in edges))
        first=second=0
        for mask in range(1<<len(legal)):
            z=sum(mask&x==x for x in supports)
            first+=z;second+=z*z
        signed.append((Fraction(first,2**len(legal)),Fraction(second,2**len(legal))))
    return tuple(sum(x)/len(x) for x in zip(*signed))

for d in (2,3):
    for k in (1,2,3,4):
        expected=overlap_moments(4,d,k,Fraction(1,2))
        assert expected==enumerated(4,d,k)
        print('Exact binomial overlap d',d,'k',k,'E[Z]',expected[0],'E[Z^2]',expected[1])

# Verify the volume/amplitude formula, the axial value of U, and a
# continuous scaling equivalent to the threshold equation.
for d in range(2,8):
    V=math.pi**((d-1)/2)/math.gamma((d+1)/2)
    axial=math.e/d*(math.gamma(d)*V)**(1/d)
    A=math.e/d*(2**(d-1)*fact(d))**(1/d)
    assert abs(A-axial/(V/(2**(d-1)*d))**(1/d))<1e-12
    assert A<=math.e+1e-12
    print(f'd {d} sparse coefficient Lorentz {A:.7f} orthant {math.e:.7f}')
d=4
U=math.e*(3/4)**.25
for logn in (10,100,1000,10000,100000):
    heights=[]
    for frac in (1,.5):
        a=0;b=logn+10
        for i in range(100):
            h=(a+b)/2
            if d*h*math.log(h/(U*frac))<logn:a=h
            else:b=h
        heights.append((a+b)/2)
    a,b=heights
    D=lambda x:x*math.exp(-logn/(d*x))
    assert abs(D(b)/D(a)-.5)<1e-12
    print(f'Continuous roots only, log n {logn}, raw half/full {b/a:.6f}, corrected {D(b)/D(a):.6f}')

# Independent finite samples at p=1/n. Use Poisson splitting, where the
# chance of at least one draw of each unordered pair is exactly p.
rng=np.random.default_rng(170122)
def trial(n):
    t=.5*rng.random(n)**.25
    r=t*rng.random(n)**(1/3)
    xyz=rng.normal(size=(n,3))
    xyz*= (r/np.linalg.norm(xyz,axis=1))[:,None]
    t=np.where(rng.random(n)<.5,t,1-t)
    sub=t+r<.5
    nhits=rng.poisson(-math.log1p(-1/n)*n*n/2)
    u,v=rng.integers(n,size=(2,nhits))
    u,v=np.where(t[u]<t[v],u,v),np.where(t[u]<t[v],v,u)
    is_edge=(t[v]-t[u])**2>((xyz[u]-xyz[v])**2).sum(axis=1)
    u,v=u[is_edge],v[is_edge]
    height=np.ones(n,dtype=np.int32)
    for j in np.argsort(t[u]):
        a=u[j];b=v[j]
        height[b]=max(height[b],height[a]+1)
    # The subwindow is a past ideal. Its internal heights agree.
    full=height.max();part=height[sub].max(initial=0)
    assert 0<=part<=full<=n
    corrected=lambda h:h*math.exp(-math.log(n)/(4*h)) if h else 0
    return full,part,part/full,corrected(part)/corrected(full)
for n in (10000,100000):
    data=np.array([trial(n) for _ in range(24)])
    print('Finite p=1/n, n',n,'reps',len(data),
          'mean H and H_half, mean raw and corrected ratios',
          *(f'{x:.6f}' for x in data.mean(axis=0)))
print('Finite stress tests only. No asymptotic agreement was imposed on small graphs.')
