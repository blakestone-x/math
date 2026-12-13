"""Exact profile checks: standard library, no random seeds or floating geometry."""
from fractions import Fraction as F
from math import lcm
from collections import Counter,defaultdict
from itertools import product,combinations

def runs(k):
    if not k:
        yield ()
    for L in range(2,k+1):
        for t in runs(k-L):
            yield (L,)+t

# Complex coordinates x+i sqrt(3)y, x,y rational.
def mul(a,b):return (a[0]*b[0]-3*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def add(a,b):return a[0]+b[0],a[1]+b[1]
def scale(x,a):return x*a[0],x*a[1]
def norm2(a):return a[0]*a[0]+3*a[1]*a[1]
dirs=[(F(1),F(0)),(F(1,2),F(1,2)),(F(-1,2),F(1,2)),(F(1,7),F(4,7))]
assert all(norm2(R)==1 for R in dirs)
assert all(norm2(add(R,S))>0 for R,S in combinations(dirs,2))

def profile_test(profiles):
    # m=sqrt(3)t and sqrt(1-m^2/4)=u. W=D exp(-i alpha/2).
    q=F(1,1000*(4+sum(map(sum,profiles))))
    t=4*q/(1+3*q*q);u=(1-3*q*q)/(1+3*q*q)
    m2=3*t*t;D2=1+3*t+m2
    W=(1+3*t/2,-t/2)
    A=scale(1/D2,mul((W[0],-W[1]),(W[0],-W[1])))
    B=(1-m2/2,t*u)
    assert norm2(W)==D2 and norm2(A)==norm2(B)==1
    assert D2*norm2(add(A,(-1,0)))==m2 and norm2(add(B,(-1,0)))==m2
    points=[]; targets={}
    for direction,profile in zip(dirs,profiles+[()]*(4-len(profiles))):
        center=scale(F(-1,2),mul(direction,W))
        pivot=len(points);points.append(center)
        if not profile:
            points.append(scale(-1,center));continue
        targets[pivot]=tuple(sorted(profile))
        def put(z): points.append(add(center,mul(direction,z)))
        start=(F(1),F(0))
        for j,L in enumerate(profile):
            if j:
                put(mul(last,B))
                start=mul(mul(last,B),B)
            rot=start
            for i in range(L):
                put(mul(rot,W))
                if i%2==0:put(rot);last=rot
                rot=mul(rot,A)
    # Clear denominators once. The complete distance comparison is integer.
    n=len(points)
    scale0=lcm(m2.denominator,D2.denominator,*(v.denominator for a in points for v in a))
    pts=[tuple(int(v*scale0) for v in a) for a in points]
    sizes=Counter();unit=scale0**2;diam=int(unit*D2);minimum=int(unit*m2)
    G=[set() for x in points];H=[set() for x in points];T=[set() for x in points]
    for i,j in combinations(range(n),2):
        x,y=pts[i];a,b=pts[j]
        length=(x-a)**2+3*(y-b)**2
        sizes[length]+=1
        table=G if length==diam else H if length==unit else T if length==minimum else None
        if table is not None:
            table[i].add(j);table[j].add(i)
    labels=sorted(sizes)
    assert labels[0]==minimum and labels[-1]==diam and labels[-2]==unit
    d2=labels[-3]
    assert (unit-d2+minimum)**2>3*minimum*unit
    assert (diam-unit-minimum)**2==3*minimum*unit
    active={i for i in range(n) if G[i]}
    singles=set(range(n))-active
    assert all(len(H[i])==1 for i in singles)
    assert all(len(G[i])==1 for i in active-set(targets))
    assert sizes[diam]==len(active)-4
    assert sizes[unit]==len(singles)
    assert all(not (T[x]&active) or len(G[x])==1 for x in active)
    groups=set();Rstar=0;charged=0
    for pivot,row in targets.items():
        leaves=set(G[pivot]);assert len(leaves)==sum(row)
        assert all(len(T[z]&singles)==1 and G[z]=={pivot} for z in leaves)
        left=set(leaves); orders=[]
        while left:
            queue=[left.pop()];size=0
            while queue:
                z=queue.pop();size+=1
                edges=T[z]&active
                assert edges<=leaves and 1<=len(edges)<=2
                for w in edges&left:left.remove(w);queue.append(w)
            orders.append(size)
        assert tuple(sorted(orders))==row
        g=sum(len(T[x]&active) for x in leaves)//2
        assert g==len(leaves)-len(row)
        M=sum(j//2 for j in orders)
        groups.update(leaves)
        if g>=2:groups.add(pivot)
        Rstar+=M-1-int(g>=2)
        charged+=2*len(row)-2
    holes=sum(not (T[x]&singles) for x in active-groups)
    assert holes==2*(4-len(targets))+sum(tuple(row)==(2,) for row in targets.values())
    assert sum(len(T[x]&singles) for x in singles)==2*charged
    assert sizes[minimum]==n-holes+Rstar
    return n*(n-1)//2

# Every ordered profile with 2 through 13 participating leaves.
profiles=[p for k in range(2,14) for p in runs(k)]
total=sum(profile_test([p]) for p in profiles)
print('one fan:',len(profiles),'profiles;',total,'unordered distances')
# Deliberately include multiple simultaneous fans with odd runs and with signed deficits.
multiple=[[(2,),(3,),(4,),(5,)],[(3,)*3,(3,),(2,3),(5,2,2)],[(18,),(19,)],[(2,)*9]]
for j in range(0,64):
    multiple.append([profiles[(j*7+81*i)%len(profiles)] for i in range(2+j%3)])
total=sum(profile_test(ps) for ps in multiple)
print('further profile lists:',len(multiple),'including',sum(len(a)>1 for a in multiple),
      'multi-fan cases;',total,'unordered distances')

# Relaxed binary exclusions from the two-consecutive-leaf test.
valid=0;tested=0
for length in range(1,18):
    best=0
    for bits in product((0,1),repeat=length):
        tested+=1
        one={i for i,v in enumerate(bits) if v}
        if any(i+1 in one and one.intersection({i-2,i-1,i+2,i+3}) for i in one): continue
        assert len(one)<=length//2+1
        valid+=1;best=max(best,len(one))
    assert best<=length//2+1
print('packing words:',tested,'tested;',valid,'passing the exclusions')

# Overlay slack tested from arbitrary cuts and monotone path labels,
# including paths that span multiple runs and empty witness lists.
def overlay(word,lengths):
    pairs=defaultdict(list);r=0;end=lengths[0]
    for i,v in enumerate(word):
        if i==end:r+=1;end+=lengths[r]
        if v:pairs[r,v].append(i)
    C=max(word)
    F1=sum(L//2 for L in lengths)
    F2=len(lengths)+C-1-len(pairs)
    F3=0
    for positions in pairs.values():
        L=positions[-1]-positions[0]+1
        if any(i+1 in positions and set(positions).intersection({i-2,i-1,i+2,i+3})
               for i in positions):return False
        F1-=L//2
        F3+=L//2+1-len(positions)
    assert min(F1,F2,F3)>=0
    assert F1+F2+F3==sum(L//2 for L in lengths)+len(lengths)+C-1-sum(x>0 for x in word)
    return True

def labels(k,prev=0):
    if not k:yield ();return
    for v in range(4):
        if v and v<prev:continue
        for t in labels(k-1,max(v,prev)):yield (v,)+t
count=0
for k in range(2,9):
    lists=list(runs(k))
    for word in labels(k):
        for lengths in lists:count+=overlay(word,lengths)
print('relaxed run-path ledgers with nonnegative slack:',count)
