"""Independent finite checks for the variable-length event formula. Standard library only."""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt
def d2(X,Y):
    return sum((x-y)**2 for x,y in zip(X,Y))
def sign_test(A,i,s):
    # Inward normals for a clockwise polygon; enclose both corners
    # in rational boxes and evaluate squared separation minus s^2.
    def corner(i):
        x,y=A[i]
        u,v=A[(i+1)%6]
        t=s*s/((x-u)**2+(y-v)**2)-F(1,4)
        h=10**18
        n=isqrt((t.numerator*h*h)//t.denominator)
        l,r=F(n,h),F(n+1,h)
        assert 0<l*l<=t<r*r
        def shift(m,z):
            return sorted((m+z*l,m+z*r))
        return shift((x+u)/2,v-y),shift((y+v)/2,x-u)
    low=high=-s*s
    for (x,y),(a,b) in zip(corner(i),corner(i+3)):
        low+=max(0,x-b,a-y)**2
        high+=max((x-b)**2,(y-a)**2)
    assert low<=high and (low>0 or high<0)
    return '+' if low>0 else '-'
x,y,z=F(15,34),F(4,17),F(1,200)
A=[(F(0),F(1,2)),(x+z,y),(x-z,-y),(F(0),F(-1,2)),(-x+z,-y),(-x-z,y)]
for i,j,k in combinations(range(6),3):
    a,b=A[i];u,v=A[j];r,t=A[k]
    assert (u-a)*(t-b)-(v-b)*(r-a)<0
L=2*x+2*z
assert all(a*a+b*b<L*L for a,b in A)
for i,j in combinations(range(6),2):
    s=d2(A[i],A[j])
    if j==i+3:assert s==1
    elif (i,j)==(1,5):assert s==L**2
    else:assert 0<s<L**2
assert all((-a,b)==A[-i] for i,(a,b) in enumerate(A))
for s,sig in [(L,'---'),(F(93,100),'---'),(F(94,100),'+-+'),(F(95,100),'+++')]:
    assert ''.join(sign_test(A,i,s) for i in range(3))==sig
    print('oriented corner signs',s,sig)
def score(f,T,q,c,e=0):
    return e+f+min(T+q,f+min(f//2,c))
scores=[score(4,6,*v) for v in [(0,0,1),(2,2,0),(3,1,0),(3,0,0)]]
assert scores==[9,10,9,8]
print('four-site gains at L, first event, second event, generic:',scores)
def compatible(e,f):
    a,b=e;c,d=f
    return len({a,b,c,d})<4 or a<c<b<d or c<a<d<b
def words(es,vertices,edges=()):
    if not vertices:yield edges
    for i,e in enumerate(es):
        yield from words([f for f in es[i+1:] if compatible(e,f)],vertices-set(e),edges+(e,))
for n in range(2,10):
    hist={}
    for edges in words(list(combinations(range(n),2)),set(range(n))):
        splits=[(i,j) for i,j in combinations(range(n),2)
                if all((i<u<=j)!=(i<v<=j) for u,v in edges)]
        assert len(splits)==n-len(edges)
        assert len({t for pair in splits for t in pair})==2*len(splits)
        for i,j in splits:
            assert tuple(sorted(((i+1)%n,(j+1)%n))) in edges
            assert (i,j) in edges
        hist[len(splits)]=hist.get(len(splits),0)+1
    print('abstract words by split count',n,dict(sorted(hist.items())))
def parts(t):
    if t==0:yield ()
    for k in range(1,t+1):
        for p in parts(t-k):yield (k,)+p
total=0
for g in range(9):
    for init in range(g+1):
        for groups in parts(g-init):
            for T in (max(2,2*g),2*g+3):
                for f in range(1,T+g+4):
                    q=init
                    retained=[score(f,T,g,0)]
                    skipped=[score(f,T,q,0)]
                    for c in groups:
                        q+=c
                        retained.append(score(f,T,q,c))
                        skipped.append(score(f,T,q,0))
                    assert q==g and max(retained)>=max(skipped)
                    total+=1
print('abstract schedules with order and corner count',total)
