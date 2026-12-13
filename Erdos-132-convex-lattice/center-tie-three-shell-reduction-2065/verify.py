"""Rational, integer-angle min-plus guards for a capped annulus.
No floating point or third-party modules; keep asserts enabled.
Offsets and d are in 1e-5 length units, angles in 1e-4 radians.
"""
from math import factorial
from bisect import bisect_left,bisect_right
from itertools import product

S=10**12
A=10**4
B=10**5
TOP=26_000
M=48
Q=1805          # upper radius increment per bin: 48*1805=86640
C=M*Q
assert 4*C*C>3*B*B
assert 0<C<B
assert (1932**2-2*10**6)**2>3*10**12
assert 1932**2>2*10**6

def tables():
    # cos at j/A through degrees 16 and 18.
    denom=2*A**18*factorial(18)
    c=[(-1)**(k+1)*(factorial(18)//factorial(2*k))*A**(18-2*k)
       for k in range(1,10)]
    lower=[];upper=[]
    for j in range(TOP+1):
        u=j*j
        lo=0
        for a in reversed(c[:-1]):lo=(lo+a)*u
        hi=lo+u**9
        lower.append((lo*S)//denom)
        upper.append((hi*S+denom-1)//denom)
    assert all(x<=y for x,y in zip(lower,upper))
    assert all(x<y for x,y in zip(lower,lower[1:]))
    assert all(x<y for x,y in zip(upper,upper[1:]))
    return lower,upper

lo,hi=tables()

def upper(num,den):
    k=bisect_left(lo,(num*S+den-1)//den)
    assert 0<k<=TOP
    return k

def lower(num,den):
    k=bisect_right(hi,num*S//den)-1
    assert k>0
    return k

def low(x,y,t):
    return lower(t*t-(x-y)**2,4*x*y)

def high(x,y,t):
    return upper(t*t-(x-y)**2,4*x*y)

def transpose(x):return list(zip(*x))
def minplus(x,y):
    # The following zip and min deliberately use plain Python integers.
    yt=transpose(y)
    return [[min(a+b for a,b in zip(r,c)) for c in yt] for r in x]
def vmax(*xs):
    return [[max(v) for v in zip(*rows)] for rows in zip(*xs)]
def vmin(*xs):
    return [[min(v) for v in zip(*rows)] for rows in zip(*xs)]
def least(x):return min(map(min,x))
def biggest(x):return max(map(max,x))
def negate(x):return [[-a for a in row] for row in x]
def margin(x,y):return min(min(a-b for a,b in zip(r,t)) for r,t in zip(x,y))
def verify(l,h):
    def grid(f):
        return [[f(x,y) for y in range(0,C,Q)] for x in range(0,C,Q)]
    H=grid(lambda x,y:high(l+x,l+y,l+C))
    P=grid(lambda x,y:min(low(h+i,h+j,B) for i in (x,x+Q) for j in (y,y+Q)))
    U=grid(lambda x,y:upper(B*B-max(0,abs(x-y)-Q)**2,4*(l+x)*(l+y)))
    D=grid(lambda x,y:min(low(l+i,l+j,l) for i in (x,x+Q) for j in (y,y+Q)))
    L=[None,P]
    M2=vmax(P,minplus(P,P))
    L.append([[max(a,z) if a>b else a for a,b,z in zip(m,u,v)] for m,u,v in zip(M2,U,D)])
    for k in (3,4,5,6):
        tests=[D]
        for j in range(1,k//2+1):
            p=minplus(L[j],L[k-j])
            tests.extend([p,transpose(p)])
        L.append(vmax(*tests))
    # V[y,z] = max_x H[x,z] - P[x,y].
    V=negate(minplus(P,negate(H)))
    # W[u,z] = max_y min(H[y,z],V[y,z]) - P[y,u].
    W=negate(minplus(P,negate(vmin(H,V))))
    guards=(3*least(P)-biggest(U),margin(L[6],H),least(L[6])+least(P)-biggest(H),
            margin(L[4],vmin(V,transpose(V))),
            margin(L[3],vmin(W,transpose(V))))
    assert min(guards)>0,(l,h,guards)
    return guards

if __name__=='__main__':
    out=[verify(l,l+1090) for l in range(106000,193200,1090)]
    print('d intervals',len(out),'radial bins',M,'outer increment',C)
    print('minimum angular slack units across all boxes:',*map(min,zip(*out)))
