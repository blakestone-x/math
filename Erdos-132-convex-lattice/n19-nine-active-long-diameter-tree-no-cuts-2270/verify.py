"""All mask choices and exact rational sextic checks. Run python3 verify.py."""
from itertools import combinations as comb
from collections import Counter
def allm(L):
    return [set(l) for k in range(len(L)+1) for l in comb(L,k)]
def edge(a,b):
    return tuple(sorted((a,b)))
def mask(r,split):
    u=int(split!=0);a=r+u;L=range(1,r+1)
    o=(r-1)|1;f=r&~1
    seq=[k for k in L if k%2]+[k for k in L if not k%2]
    if split:seq.insert(seq.index(split+1),0)
    D={(j,j+1) for j in range(1,r)}
    if split:D.add((0,split))
    hands=[edge(i-1 if split!=i else 0,i+2 if split!=i+1 else 0) for i in range(2,r-1)]
    legs=[(1,o),(2,f)]
    M=legs+hands
    seam=[(j-1,j+1) for j in range(2,r)]
    gaps=[(1,f),(2,o)]
    S=seam+gaps
    assert not (D&set(S) or set(M)&set(S) or D&set(M))
    assert len(set(M))==r-1 and len(set(S))==r
    forbid=[]
    for sel in comb(seq,6):
        for l in [sel,sel[::-1]]:
            for j in range(6):
                b,p,k,v,q,x=l[j:]+l[:j]
                if all(edge(*pair) in D for pair in [(b,v),(p,q),(k,x)]):
                    forbid.append(({edge(b,p),edge(v,q),edge(p,k)},{edge(b,q),edge(p,v)}))
    for S0 in allm(S):
        j=len(S0)
        occ={i for i in range(2,r) if (i-1,i+1) in S0}
        if j<2+u+1:continue
        ban=set()
        for req,bad in forbid:
            if req<=S0:ban.update(bad)
        for M0 in allm([e for e in M if e not in ban]):
            e=len(M0)
            for i in range(1,min(e+j-a-1,19-a-j)+1):
                yield i,occ,len(set(gaps)&S0),e,M0,S0
def words():
    for r,u in [(8,1),(9,0)]:
        for t in ([0] if not u else range(2,r)):
            for row in mask(r,t):yield (r,t,*row)

def guarded():
 for r,t,i,S,o,e,M,J in words():
    a=r+bool(t);b=19-a-i
    eps=int(t in (2,r-1))
    vmax=int(3<=t<=r-2)
    slots=int(3 in S)+int(r-2 in S)+vmax*(int(t-1 in S)+int(t+1 in S))
    alpha=max(0,a-b+o)
    slack=2*i+eps-1+(i>=3)
    if slack<alpha+1:continue
    if 2*len(S)>2*(slack+b-a)+slots:continue

    yield r,t,i,S,o,e,M,J

def typ(w):
    r,t,i,S,o,e,M,J=w
    return r,t,i
initial=Counter(map(typ,words()))
assert max(i for r,t,i in initial)==3
print("pre-incidence",sorted(initial.items()))
post=Counter(map(typ,guarded()))
assert post=={(8,2,1):2,(8,3,2):2,(8,6,2):2,(8,7,1):2,(9,0,2):4,(9,0,3):2}
for r,t,i,S,o,e,M,J in guarded():
    assert e==r-1 and o==1
    if t:
        if t>=6:t,S=9-t,{9-z for z in S}
        assert (t,S)==((2,{2,3,6}) if i==1 else (3,{2,3,4,6}))
print("post-incidence",sorted(post.items()))
# Sextic signs; monotone after division by (t-3/4)^2 on t>3/4.
from fractions import Fraction as Q
from math import comb as binom
poly=[1,-80,960,-4416,9728,-10240,4096]
assert [sum(poly[j]*binom(j,k)*Q(3,4)**(j-k) for j in range(k,7))
    for k in range(7)]==[-5,-44,96,1728,5888,8192,4096]
def P(t):return sum(c*t**k for k,c in enumerate(poly))
def A(t):return 1/(16*t*(2*t-1)**2)
def B(t):return 1/(4*t-1)**2
def p(t):return 1/(2*(2*t-1)*(4*t-1))
# Degree at most six; seven distinct exact checks suffice.
for t in map(Q,range(1,8)):
    assert P(t)==(A(t)+B(t)+p(t)-4*(1-t)*(1+p(t)))*16*t*(2*t-1)**2*(4*t-1)**2
l,h=Q(8997955,10**7),Q(8997956,10**7)
assert P(l)<0<P(h)
assert p(l)<Q(13,100)*(Q(13,100)+Q(1732,1000)) and Q(1732,1000)**2<3
class Box:
    def __init__(self,x,y=None):
        self.x,self.y=Q(x),Q(y if y is not None else x)
        assert self.x<=self.y
    def __mul__(self,t):
        if not isinstance(t,Box):t=Box(t)
        s=[p*q for p in (self.x,self.y) for q in (t.x,t.y)]
        return Box(min(s),max(s))
    __rmul__=__mul__
    def __add__(self,t):
        if not isinstance(t,Box):t=Box(t)
        return Box(self.x+t.x,self.y+t.y)
    __radd__=__add__
    def __sub__(self,t):return self+(-1)*t
T=Box(l,h)
U,V,W=[Box(fn(h),fn(l)) for fn in (A,B,p)]
def mixed(c):return (U+V+W*c)*Box(1/(4*(1-l)),1/(4*(1-h)))
k5=mixed((16*T-20)*T+5)
k7=mixed(((64*T-112)*T+56)*T-7)
chords=[U,V,k7,4*T*U,4*T*V,k5,(4*T-1)*(4*T-1)*U]
floors=[329,384,490,625,729,784,856]
for r,t in zip(floors,chords):
    assert Q(r,1000)**2<t.x<=t.y<Q(r+1,1000)**2
print("P9 active low lengths: strict thousandth bins",floors)
