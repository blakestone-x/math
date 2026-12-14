from fractions import Fraction as F
from itertools import combinations
from math import isqrt
Q=10**9
def I(x):
 return x if isinstance(x,tuple) else (F(x),F(x))
def add(x,y):
 a,b=I(x); c,d=I(y); return a+c,b+d
def neg(x):
 a,b=I(x); return -b,-a
def sub(x,y):return add(x,neg(y))
def mul(x,y):
 a,b=I(x);c,d=I(y);t=(a*c,a*d,b*c,b*d);return min(t),max(t)
def sq(x):
 a,b=I(x);t=max(a*a,b*b);return (0 if a<=0<=b else min(a*a,b*b)),t
def sr(x):
 v=F(x)*Q*Q;k=isqrt(v.numerator//v.denominator)
 return F(k,Q),F(k+1,Q)
def pa(A,B):return tuple(add(x,y) for x,y in zip(A,B))
def ps(A,B):return tuple(sub(x,y) for x,y in zip(A,B))
def sc(A,q):return tuple(mul(x,q) for x in A)
def d2(A,B):
 x,y=ps(A,B);return add(sq(x),sq(y))
def cr(A,B,C):
 ax,ay=ps(B,A);bx,by=ps(C,A);return sub(mul(ax,by),mul(ay,bx))
def sign(x):
 a,b=I(x)
 assert a>0 or b<0
 return 1 if a>0 else -1
ex=mul(sub(2,mul(10,sr(7))),F(1,29));ey=mul(add(5,mul(4,sr(7))),F(1,29))
W=(-F(1,5),0);N=(F(1,5),0);R=(F(1,5),1);S=(-F(1,5),1)
X=(0,sub(1,mul(F(2,5),sr(6))))
V=pa(W,(ey,neg(ex)));Z=pa(W,sc((ex,ey),F(2,5)))
C=(-F(2,25),F(41,100));u=sc((1,-F(3,10)),sr(F(29,109)))
P=ps(C,u);T=pa(C,u)
assert 4*F(29,109)*(1+F(9,100))==F(29,25)
h=(W,N,T,V,R,S,P,Z)
a=(W,N,V,R,S,Z,X)
for t in combinations(h,3):assert sign(cr(*t))==1
maxval=max(d2(A,B)[1] for A in a for B in (P,T))
assert maxval<F(24,25)
for E,G in ((W,R),(N,S),(R,Z),(V,Z)):
 assert sign(cr(E,G,P))!=sign(cr(E,G,T))
 assert sign(cr(P,T,E))!=sign(cr(P,T,G))
print("Exact positive third-diameter insertion: 56 strict hull triples; 8 strict crossing witnesses; all 14 low contact squares < 24/25.")

# Coarse D/1/low coloration forbids a 3-transposition reflection on any six measured anchors.
labels='WRVXSZN'
def matchings(items):
    if not items:
        yield ()
        return
    first,*rest=items
    for b in rest:
        for tail in matchings([q for q in rest if q!=b]):
            yield ((first,b),)+tail

dd={frozenset(q) for q in ('WR','RZ','ZV','NS')}
for mode,chosen in enumerate((('WX','NX'),('RX','SX'))):
    un={frozenset(q) for q in ('WS','NR','WV')+chosen}
    def label(a,b):
        q=frozenset((a,b))
        return 2 if q in dd else 1 if q in un else 0
    passed=0;tested=0
    for omit in labels:
        anchors=[v for v in labels if v!=omit]
        for M in matchings(anchors):
            P0={a:b for x,y in M for a,b in ((x,y),(y,x))}
            tested+=1
            if all(label(a,b)==label(P0[a],P0[b]) for a,b in combinations(anchors,2)):passed+=1
    assert tested==105 and passed==0
    print("mode",mode,": 105 three-pair reflections, zero preserve the D/1/low coloration.")
