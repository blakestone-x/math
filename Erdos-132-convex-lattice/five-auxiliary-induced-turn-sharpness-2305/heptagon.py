"""All 91 unordered pairs in the double heptagon.
Positive rational intervals and outward integer roots; no numerical samples.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from math import isqrt

def const(x):
    return F(x),F(x)
def plus(x,y):
    return x[0]+y[0],x[1]+y[1]
def minus(x,y):
    return x[0]-y[1],x[1]-y[0]
def times(x,y):
    assert x[0]>0 and y[0]>0
    return x[0]*y[0],x[1]*y[1]
def sq(x):
    return times(x,x)
def inv(x):
    assert x[0]>0
    return 1/x[1],1/x[0]
def root(x):
    assert x[0]>0
    N=10**10
    def lower(t):return isqrt((t*N*N).__floor__())
    return F(lower(x[0]),N),F(lower(x[1])+1,N)

D=F('1.24697'),F('1.24699')
def cubic(x):return x**3+x**2-2*x-1
assert cubic(D[0])<0<cubic(D[1]) and D[0]>F(6,5)
one=const(1)
z=inv(root(plus(const(2),D)))
R=inv(root(minus(const(4),sq(D))))
l=times(sq(z),const(F(1,4)))
m=minus(root(minus(sq(D),l)),root(minus(one,l)))
t=minus(one,times(m,inv(R)))
def G(q):return root(plus(sq(m),times(t,sq(q))))
labels=[m,times(t,z),G(z),z,t,times(t,D),G(one),one,D]
bounds=[(254,256),(332,335),(499,502),(554,556),(600,603),(748,752),(815,818)]
for (a,b),(lo,hi) in zip(labels,bounds):
    assert F(lo,1000)<a<=b<F(hi,1000)
for x,y in zip(labels,labels[1:]):
    assert x[1]<y[0] and 2*x[0]>y[1]
# G(D)=1 is the exact radial projection identity proved in the text.
assert G(D)[0]<=1<=G(D)[1]
# Outer A_j = j, inner Z_j = j+7. Rank codes are zero-based.
def rank(a,b):
    assert a!=b
    u,i=divmod(a,7);v,j=divmod(b,7)
    k=min((i-j)%7,(j-i)%7)
    if u!=v:return [0,7,2,6][k]
    assert k
    return ([None,8,3,7] if u==0 else [None,5,1,4])[k]
S=range(14)
counts=Counter(rank(i,j) for i,j in combinations(S,2))
assert [counts[k] for k in range(9)]==[7,7,14,7,7,7,14,21,7]
B,P,K,F0,Q,O=(0,2,4,1,3,5)
letters=(B,P,K,F0,Q,O)
assert tuple(sorted(letters,key=lambda j:(-3*j)%7))==letters
assert all(rank(x,y)==8 for x,y in [(B,F0),(P,Q),(K,O),(P,F0)])
assert rank(B,Q)==7 and all(rank(x,y)<7 for x,y in [(B,P),(F0,Q),(P,K)])
X,Y,W=8,9,10
for v,T in [(X,{B,P}),(Y,{F0,Q}),(W,{P,K})]:
    assert all(rank(v,a)<=7 for a in letters)
    assert {a for a in letters if rank(v,a)==7}==T
assert all(rank(a,b)<7 for a,b in combinations((X,Y,W),2))
assert set(S)-set(letters)-{X,Y,W}=={6,7,11,12,13}
print("14 sites; counts at increasing actual labels:",[counts[k] for k in range(9)])
print("ratio list, all contacts, BQ=1, extra PF=D, five further sites: pass")
