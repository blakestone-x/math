"""Verify the proposed ladder counts by exact Q(sqrt(5)) comparisons."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
def add(x,y):return x[0]+y[0],x[1]+y[1]
def sub(x,y):return x[0]-y[0],x[1]-y[1]
def times(k,x):return k*x[0],k*x[1]
def sq(x):return x[0]**2+5*x[1]**2,2*x[0]*x[1]
def sign(x):
    a,b=x
    if min(a,b)>=0:return int(max(a,b)>0)
    if max(a,b)<=0:return -1
    return (1 if a>0 else -1)*(1 if a*a>5*b*b else -1)
one=(F(1),F(0))
s=(F(-1,4),F(1,4))
phi=(F(1,2),F(1,2))
T=add(one,phi)
w2=sub(one,sq(s))
phi2=sq(phi)
pairs=0
block=[((0,0),0),(s,1),(add(one,s),1),(phi,0)]
for k in range(1,41):
    arr=[(add(times(j,T),x),y) for j in range(k) for x,y in block]
    C=Counter()
    for (a,b),(c,d) in combinations(arr,2):
        D=add(sq(sub(a,c)),times((b-d)**2,w2))
        pairs+=1
        if D in (one,phi2):C[D]+=1
        else:assert sign(sub(D,phi2))>0
    assert C[one]==4*k-1 and C[phi2]==6*k-3
for p in range(2,45):
    events=0
    for gap in range(1,p):
        z=F(gap**2+3*(gap%2),4)
        if z==1:events+=p-gap
        else:assert sign(sub((z,0),phi2))>0
    assert events==2*p-3
for n in range(46,1200):
    for e in (0,1):
        k,j=divmod(n-e,5)
        assert min(6*k+2*j-4,6*k-3)>=F(6*n,5)-9>n
print('exact ladder pairs',pairs,'strip sizes',43,'population cases',2*(1200-46))
