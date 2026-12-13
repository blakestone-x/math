"""Independent radial/angle partition and the five exact guards, batch 2065."""
from math import factorial
from bisect import bisect_left,bisect_right
from itertools import product

A=10000
M=10**6
S=10**15
C=866400
width=15200
bins=list(range(0,C,width))
assert len(bins)==57 and bins[-1]+width==C
den=2*factorial(22)*A**22
co=[(-1)**(k+1)*(factorial(22)//factorial(2*k))*A**(22-2*k) for k in range(1,12)]
lm=[]
um=[]
for y in range(26001):
    v=y*y
    g=0
    for t in reversed(co[:-1]):g=(g+t)*v
    lm.append(S*g//den)
    um.append((S*(g+v**11)+den-1)//den)
assert all(x<=y for x,y in zip(lm,um))
assert all(x<y for x,y in zip(lm,lm[1:]))
assert all(x<y for x,y in zip(um,um[1:]))
def lower(x,y,k):
    n=k*k-(x-y)**2
    d=4*x*y
    i=bisect_right(um,S*n//d)-1
    assert i>0
    return i
def up(n,d):
    i=bisect_left(lm,(S*n+d-1)//d)
    assert 0<i<len(lm)
    return i
def upper(x,y,k):return up(k*k-(x-y)**2,4*x*y)
def transpose(a):return list(zip(*a))
def mplus(a,b):
    return [[min(x+y for x,y in zip(r,c)) for c in transpose(b)] for r in a]
def grid(f):return [[f(a,b) for b in bins] for a in bins]
def align(f,*matrices):
    return [[f(cells) for cells in zip(*rows)] for rows in zip(*matrices)]
def margin(a,b):return min(x-y for row,col in zip(a,b) for x,y in zip(row,col))
def minmat(a):return min(map(min,a))
def maxmat(a):return max(map(max,a))

minimum=None
for l in range(1060000,1932000,8720):
    h=l+8720
    # Bounds use the corner extremizers proved in the argument, but run
    # a finer grid, a different Taylor degree and independent min-plus code.
    def corner(d,k):
        return grid(lambda a,b:min(lower(d+x,d+y,k)
                                   for x,y in product((a,a+width),(b,b+width))))
    P=corner(h,M)
    D=corner(l,l)
    H=grid(lambda a,b:upper(l+a,l+b,l+C))
    U=grid(lambda a,b:up(M*M-max(0,abs(a-b)-width)**2,4*(l+a)*(l+b)))
    B2=align(max,P,mplus(P,P))
    L={1:P,2:align(lambda x:max(x[0],x[2]) if x[0]>x[1] else x[0],B2,U,D)}
    for k in range(3,7):
        L[k]=align(max,D,*(mplus(L[j],L[k-j]) for j in range(1,k)))
    V=[[max(e-f for e,f in zip(hi,pi))
        for hi in transpose(H)] for pi in P]
    mHV=align(min,H,V)
    W=[[max(e-f for e,f in zip(hi,pi))
        for hi in transpose(mHV)] for pi in P]
    margins=(3*minmat(P)-maxmat(U),margin(L[6],H),
             minmat(L[6])+minmat(P)-maxmat(H),
             margin(L[4],align(min,V,transpose(V))),
             margin(L[3],align(min,W,transpose(V))))
    assert min(margins)>0,(l,margins)
    minimum=margins if minimum is None else tuple(map(min,zip(minimum,margins)))
print('independent min-plus groups', 100, len(bins), 'slacks', *minimum)
