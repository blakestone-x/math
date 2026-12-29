from itertools import combinations
from collections import Counter
# Z[w], w²=w−1. Coordinates need not be normalized.
ZERO=(0,0); ONE=(1,0); W=(0,1); WC=(1,-1)
def Q(x):return x if isinstance(x,tuple) else (x,0)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[0],-a[1]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    x,y=a;u,v=b
    return x*u-y*v,x*v+y*u+y*v
def V(*x):return tuple(map(Q,x))
def vadd(a,b):return tuple(add(x,y) for x,y in zip(a,b))
def vmul(a,b):return tuple(mul(x,b) for x in a)
def dot(a,b):
    s=ZERO
    for x,y in zip(a,b):s=add(s,mul(x,y))
    return s
def cross(a,b):return (sub(mul(a[1],b[2]),mul(a[2],b[1])),sub(mul(a[2],b[0]),mul(a[0],b[2])),sub(mul(a[0],b[1]),mul(a[1],b[0])))
def det(a,b,c):return dot(a,cross(b,c))
def iszero(a):return all(x==ZERO for x in a)
def p(x):return [V(0,1,x),V(1,1,x),V(1,x,x),V(1,x,0)]
R=[V(1,0,0),V(0,1,0),V(0,0,1),V(1,1,1)]
R=list(dict.fromkeys(R+[V(x,y,1) for x in range(-1,3) for y in range(-1,3)]+[V(1,1,0),V(1,-1,0)]))
assert len(R)==20
f=[R[i] for i in (0,4,6,15)]
assert f==[V(1,0,0),V(-1,-1,1),V(-1,1,1),V(2,0,1)]
a,b,c,d=f
u,v,w=dot(cross(b,c),d),dot(cross(c,a),d),dot(cross(a,b),d)
assert not iszero((u,v,w)) and all(x!=ZERO for x in (u,v,w))
def trans(P):
    return [vadd(vadd(vmul(a,mul(u,z[0])),vmul(b,mul(v,z[1]))),vmul(c,mul(w,z[2]))) for z in P]
A=R+p(W)+trans(p(W));B=R+p(W)+trans(p(WC))
def signature(P):
    for i,j in combinations(range(len(P)),2):assert not iszero(cross(P[i],P[j]))
    return {J for J in combinations(range(len(P)),3) if det(*(P[i] for i in J))==ZERO}
S0=signature(A);S1=signature(B)
assert S0==S1
print('points',len(A),'pairwise distinct in both, triples',len(list(combinations(range(len(A)),3))),'collinear triples',len(S0),'same')
L=[(0,1),(4,15),(21,24)]
def line(P,J):return cross(P[J[0]],P[J[1]])
def members(P,J):return tuple(i for i,x in enumerate(P) if dot(line(P,J),x)==ZERO)
for J in L:
    assert members(A,J)==members(B,J)
    print('line',J,'members',members(A,J))
assert len(set(members(A,J) for J in L))==3
D0=det(*(line(A,J) for J in L));D1=det(*(line(B,J) for J in L))
print('determinants (w,w)',D0,'(w,1−w)',D1)
assert D0!=ZERO and D1==ZERO
print('second frame coefficients',u,v,w,'PASS')
