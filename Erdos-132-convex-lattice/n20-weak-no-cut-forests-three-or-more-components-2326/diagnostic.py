"""Independent n=20 weak no-cut component count for 2326.
Generate untruncated path lengths by composition, then sum-limited
selection and omission vectors separately. No author code is imported.
"""
from collections import Counter,defaultdict
from functools import lru_cache
from math import comb
from fractions import Fraction as Q
from itertools import combinations,product

assert 9*21+3>comb(20,2)
assert (Q(1325)-1568*Q(7,10))**2<159*327
assert Q(28,25)**2-1<Q(255,1000)
assert (1-Q(106,1000))**2<Q(4,5)
for measured,need in [(7,12),(8,11),(9,6)]:
    assert 20-measured>=need
# At the two outside ends in the triple, count additional
# retained mates and distribute all omitted leaves arbitrarily.
for l,r,u in product(range(2),range(2),range(4)):
    assert 20-9-l-r-u>=6

def lengths(h,credit):
    # t+1 vertices plus one units-budget charge if t>=2.
    if not h:
        yield (),credit
        return
    for t in range(1,credit):
        cost=t+1+(t>=2)
        if credit-cost<2*(h-1):break
        for ts,rem in lengths(h-1,credit-cost):
            yield (t,)+ts,rem

@lru_cache(None)
def vectors(h,total):
    if not h:return ((),) if not total else ()
    return tuple((j,)+w for j in range(3) if 0<=total-j<=2*(h-1)
                 for w in vectors(h-1,total-j))

byh=Counter();lifts=defaultdict(list);orig=Counter()
for h in range(3,10):
    for ts,room in lengths(h,19):
        T=tuple(min(t,4) for t in ts)
        if T[0]!=max(T) or T[0]<3:continue
        for u in range(room//2+1):
            # Number of ways to distribute u intermediate leaves
            # over all actual pivot runs. Tree labels not counted.
            p=sum(t-1 for t in ts)
            leaves=comb(u+p-1,p-1)
            lifts[T,u].append((ts,leaves))
            orig[h]+=leaves
for T,u in lifts:byh[len(T)]+=1
assert [byh[h] for h in range(3,10)]==[84,126,99,40,9,1,0]
print('starts by h=3..9', [byh[h] for h in range(3,10)])
print('untruncated path vectors and u',sum(map(len,lifts.values())))
print('including run placements, by h',sorted(orig.items()))

# Label j_r = selected sides, z_r = present crossed marks.
# All decisions below see a complete circular word.
def check(ts,u,J,Z,minimum):
    h=len(ts)
    tax=0
    last=False
    for r,t in enumerate(ts):
        a,b=J[r-1],J[r]
        c,d=Z[r-1],Z[r]
        if t>1:
            if (a,c)==(2,2) or (b,d)==(2,2):return 0
            ends=((a,c)==(1,2))+((b,d)==(1,2))
            if t>2:tax+=min(t-2,ends)
            continue
        for x,y,p,q in [(a,b,c,d),(b,a,d,c)]:
            if x==2 and p:
                if y and u<=3:return 0       # measured triple
                if p==2 and q:return 0      # FH
                if p==1 and q==2:return 0   # HF
        if c==d==2:
            if a and b:return 0              # TWO
            if h>=5 and max(a,b):return 0   # FF
        nxt=(r+1)%h
        if (h>=5 and ts[nxt]==1 and b and d<2 and
            (a,c)==(1,2) and (J[nxt],Z[nxt])==(1,2)):last=True
    # The minimal number of missing internal changes is
    # max(0,tax-u), using every omitted leaf as credit.
    if sum(J)+sum(Z)-2*h<minimum+max(0,tax-u):return 0
    return 1 if last else 2

passed=[];last=Counter();raw=Counter()
for (T,u),expansions in sorted(lifts.items()):
    h=len(T); beta=sum(t>1 for t in T)
    minimum=beta+u+1
    cap=20-sum(T)-h-u
    assert minimum<=cap
    for j in range(minimum,min(cap,2*h)+1):
        for J in vectors(h,j):
            for b in range(j-minimum+1):
                for Z in vectors(h,2*h-b):
                    raw[h]+=1
                    tag=check(T,u,J,Z,minimum)
                    if tag==1:last[h]+=1
                    if tag==2:passed.append((T,u,J,Z,expansions))
print('complete states before local tests by h',sorted(raw.items()))
print('LAST-only obstructions',sorted(last.items()))
assert len(passed)==1
T,u,J,Z,expansions=passed[0]
assert T==(3,1,1,1,1,1) and u==0 and expansions==[(T,1)]
assert J==(1,)*6 and Z==(1,2,1,1,2,1)
print('survivor',T,'omitted',u,'selected',J,'present marks',Z)
a=sum(T)+len(T); e=sum(t-2 for t in T if t>=2)+sum(Z)
assert (a,e,20-a,sum(T))==(14,9,6,8)
assert sum(J)==20-a and e+2*sum(J)==21
assert all(t in (1,3) for t in T) and len(T)>=4
print('actual cover: one P4, five edges, six isolates; 2157 applies')
