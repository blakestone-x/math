"""Independent odd-row checks with integer root brackets and outward boxes."""
from math import isqrt
from itertools import combinations
N=10**48
class B:
    def __init__(s,x,y=None):
        if isinstance(x,B):s.l,s.h=x.l,x.h
        elif y is None:s.l=s.h=x*N
        else:s.l,s.h=x,y
    def __neg__(s):return B(-s.h,-s.l)
    def __add__(s,y):
        y=B(y)
        return B(s.l+y.l,s.h+y.h)
    __radd__=__add__
    def __sub__(s,y):return s+-B(y)
    def __rsub__(s,y):return -s+y
    def __mul__(s,y):
        y=B(y);w=[a*b for a in (s.l,s.h) for b in (y.l,y.h)]
        return B(min(w)//N,-(-max(w)//N))
    __rmul__=__mul__
    def __truediv__(s,y):
        y=B(y);assert y.l>0
        return s*B(N*N//y.h,-(-N*N//y.l))
    def __rtruediv__(s,y):return B(y)/s
    def root(s):
        assert s.l>=0
        return B(isqrt(s.l*N),isqrt(s.h*N)+1)
    def __lt__(s,y):return s.h<B(y).l
    def __gt__(s,y):return s.l>B(y).h
    def overlaps(s,y):
        return not(s<y or s>y)
def sq(x):return x*x
def d2(X,Y):return sum(sq(x-y) for x,y in zip(X,Y))
# Integer sign of the unit cross-leg test multiplied by 4 sin^2 A sin^2 B.
Q=10**26
def sign(k,t):
    w,v=Q*Q-t*t,2*Q*t
    r=Q*Q+t*t
    a,b=1,0
    for i in range(1,k+1):
        a,b=a*w-b*v,b*w+a*v
        if i==k-1:h=b
        if i==3:c=a
    return ((b*b+h*h*r*r)*r**(2*k-2)+2*b*h*c*r**(2*k-4)-4*b*b*h*h)
def check(k):
    lo,hi=7*Q//(10*(k+1)),4*Q//(5*k)
    assert sign(k,lo)>0>sign(k,hi)
    while lo+1<hi:
        z=(lo+hi)//2
        if sign(k,z)>0:lo=z
        else:hi=z
    t=B(lo*N//Q,hi*N//Q)
    z=(1-t*t)/(1+t*t),2*t/(1+t*t)
    C,S=[B(1)],[B(0)]
    for i in range(k+1):
        a,b=C[-1],S[-1]
        C.append(a*z[0]-b*z[1]);S.append(a*z[1]+b*z[0])
    # x=2 atan(t); (k+1)x<2(k+1)/k<pi, so signs choose the proper range.
    assert t>0 and k*t<1 and C[k]>0>C[k+1]
    r=1/(2*S[k]);R=1/(2*S[k-1])
    b=r*C[k]+R*C[k-1];c=(R*C[k-1]-r*C[k])/2
    D=(1+b*b).root();h=(1-b*b/4).root()
    w=(D*D-B(1)/4).root()-B(3).root()/2
    H=2*h-1
    P=[]
    for i in range(2*k+1):
        radius=r if i%2==0 else -R
        j=k-i
        P.append((radius*S[abs(j)]*(1 if j>0 else -1),radius*C[abs(j)]))
    J,K=(-H/2,-c),(H/2,-c)
    for i,j in combinations(range(2*k+1),2):
        x=d2(P[i],P[j])
        if j-i==1:assert x.overlaps(D*D)
        elif j-i==3 or (i,j) in [(0,2*k),(1,2*k-1)]:assert x.overlaps(1)
        else:assert w*w<x<H*H
    corners=[J,K]
    for i in range(1,2*k):
        l=d2(P[i-1],P[i+1])/4
        f=(D*D-l).root()-(1-l).root()
        assert 0<f<w
        q=r if i%2==0 else R
        corners.append(tuple(x*(1-f/q) for x in P[i]))
    for i,X in enumerate(corners):
        ties=0
        for Y in P:
            a=d2(X,Y)
            if i<2:assert a>w*w
            if a.overlaps(1):ties+=1
            else:assert a<1
        assert ties==2
    n=0
    for i,j in combinations(range(len(corners)),2):
        if j>1:
            assert d2(corners[i],corners[j])<H*H
            n+=1
    assert d2(J,P[2])>d2(J,P[2*k-3])
    assert d2(K,P[2*k-2])>d2(K,P[3])
    assert r*(1-r)>R*(1-R)
    return n
total=sum(check(k) for k in range(3,32))
print("k=3..31: bracketed odd rows; non-JK corner comparisons",total)

from itertools import product, groupby
nwords=ncand=0
for length in range(4,14):
    for word in product((0,1),repeat=length):
        runs=[s for s,t in groupby(word)]
        if len(runs)<4:continue
        I=1+word.count(0);J=1+word.count(1)
        a,b=0,I
        edges={(a,b)}
        marked={(0,I-1),(I,I+J-1)}
        for i,s in enumerate(word):
            c,d=a,b
            a+=int(not s);b+=s
            edges.add((a,b))
            if i and word[i-1]!=s:marked.add((a-1,b) if s else (a,b-1))
        candidates=set()
        for u,v in combinations(range(I+J),2):
            if (u,v) in edges:continue
            ok=True
            for a,b in edges:
                if len({a,b,u,v})!=4:continue
                if (u<a<v)!=(u<b<v):continue
                j,k,l,m=sorted([a,b,u,v])
                if (j,l) not in edges or (k,m) not in edges:
                    ok=False;break
            if ok:candidates.add((u,v))
        assert candidates<=marked and len(marked)==len(runs)+1
        nwords+=1;ncand+=len(candidates)
print("diameter paths with fan repetitions:",nwords,"admissible candidates:",ncand)
