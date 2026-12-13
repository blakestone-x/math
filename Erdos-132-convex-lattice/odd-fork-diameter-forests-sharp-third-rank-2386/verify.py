"""Integer diagnostics for the odd forks, standard library.

The theorem, including equalities, is analytic. Intersecting intervals
alone would not prove exact equality. Each checked offset represents k
unordered pairs; there are k offsets between two distinct orbits, and
(k-1)/2 offsets for a single orbit.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product

assert __debug__


def scalar_guards():
    b, c, s, w = map(Q, ('.315', '.95', '.89', '.93'))
    assert Q(22, 70) < b and 1-b*b/2 > c and b/c < Q(1,3)
    assert 1-(b*Q(5,2))**2/6 > s and 1-(2*b)**2/6 > w
    g,h = Q('.19'), Q('.20')
    assert 1-5*g-2*g/9 > 0 and h*h+5*h-2 < 0
    assert -5+(3*h*h+10*h)/9 < 0
    assert 4*g/(1+(h/3)**2) > Q('.75')
    assert 4*h/c < Q('.85') and Q('.6')/c < Q(2,3)
    assert Q('.125')/c < Q('.14')
    assert 1-(Q('.85')*b)**2/4 > Q('.98')**2
    assert Q('.85')**2/2 < Q('.37')
    assert Q('.75')**2*Q('.98')/8 > Q('.14')**2
    assert Q('.14')/Q('.48') < Q('.30')
    assert s*s/2 > Q('.37') and s*s*Q('2.35')*Q('.35') > Q('.37')
    assert 4*s*s > Q('.87')
    assert Q('1.5')*s > Q('.85')
    assert Q(5,3)/c < 4*Q('.48')*w
    # Identity of bidegree at most (2,3).
    for T,u in product(range(3),range(4)):
        lhs=(T*(1+u*u)-4*u)*(1-u*T)-u*(1-u*u)*(1+T*T)
        assert lhs == T-5*u+5*T*u*u-2*T*T*u+u**3


M=10**24


class I:
    """Closed interval in units 1/M, rounded outwards."""
    def __init__(self,l,h=None):
        self.l=l
        self.h=l if h is None else h
        assert self.l<=self.h

    def __neg__(self):
        return I(-self.h,-self.l)

    def __add__(self,b):
        return I(self.l+b.l,self.h+b.h)

    def __sub__(self,b):
        return self+(-b)

    def __mul__(self,b):
        vals=(self.l*b.l,self.l*b.h,self.h*b.l,self.h*b.h)
        return I(min(vals)//M,-((-max(vals))//M))

    def __truediv__(self,b):
        assert b.l>0
        return self*I(M*M//b.h,-((-M*M)//b.l))

    def meets(self,b):
        return max(self.l,b.l)<=min(self.h,b.h)


def bracket(f,lo,hi):
    assert f(lo)>0>f(hi)
    while hi-lo>1:
        m=(lo+hi)//2
        v=f(m)
        if v>0:
            lo=m
        elif v<0:
            hi=m
        else:
            return I(m)
    return I(lo,hi)


def parameters(k):
    # T is the only root of Re(1+iT)^k in [1/k,2/k]: the
    # next candidate has angle 3*pi/(2*k)>2/k.
    def re(t):
        x,y=1,0
        for _ in range(k):
            x,y=M*x-t*y,t*x+M*y
        return x
    T=bracket(re,(M+k-1)//k,2*M//k)
    def loc(t):
        def polynomial(z):
            return M**5-5*z*M**4+t*t*z*(z*z+5*z*M-2*M*M)
        return bracket(polynomial,19*M//100,M//5)
    # The cubic is decreasing in T and in z on the isolating box.
    return T,I(loc(T.h).l,loc(T.l).h)


def rotate(q,b):
    a,c=q
    x,y=b
    return a*x-c*y,c*x+a*y


def positions(k):
    one,two,half=I(M),I(2*M),I(M//2)
    T,z=parameters(k)
    u=T*z
    F=(one-u*u)/(one+u*u)
    x=two*two*u/(one+u*u)
    m=(T-x)*half
    fac=two*(T-x)/(one+T*T)
    B=(-half,T*half)
    A=(half,T*half-x)
    C=(A[0]-fac*T,A[1]-fac)
    J=(F-half,m)
    K=(half-F,m)
    rot2=((one-T*T)/(one+T*T),two*T/(one+T*T))
    rot4=rotate(rot2,rot2)
    orbits={}
    for name,pt in zip('ABCJK',(A,B,C,J,K)):
        row=[pt]
        for _ in range(k-1):
            row.append(rotate(rot4,row[-1]))
        chk=rotate(rot4,row[-1])
        assert all(v.meets(w) for v,w in zip(chk,pt))
        orbits[name]=row
    d=two*F-one
    return orbits,(one+x*x,one,d*d)


def trial(k):
    data,top=positions(k)
    assert top[0].l>top[1].h and top[1].l>top[2].h
    close=[Counter() for _ in top]
    lengths=[]
    for u,v in combinations_with_replacement('ABCJK',2):
        a,b=data[u][0]
        for i in range(k) if u!=v else range(1,(k+1)//2):
            x,y=data[v][i]
            f,g=x-a,y-b
            r=f*f+g*g
            assert r.l>0 and r.h-r.l < M//10**12
            lengths.append(r)
            if r.h<top[-1].l:
                continue
            h,=[j for j,w in enumerate(top) if r.meets(w)]
            close[h][u+v]+=k
    assert close==[Counter({p:k for p in pairs.split()}) for pairs in
                   ('AB BC','BB AC BJ BK AK CJ','CK AJ JK')]
    assert len(lengths)*k==5*k*(5*k-1)//2
    # Count a disjoint subfamily of actual squared-length intervals.
    last=distinct=0
    for a in sorted(lengths,key=lambda w:w.h):
        if a.l>last:
            distinct+=1
            last=a.h
    assert distinct>=3*((k-1)//2)+5
    return len(lengths),len(lengths)*k,distinct


scalar_guards()
ks=range(5,102,2)
runs=[trial(k) for k in ks]
print('scalar and cubic guards: PASS')
print('odd k=5..101:',len(runs),'families')
print('offsets',sum(t[0] for t in runs),'pairs represented',sum(t[1] for t in runs))
print('smallest disjoint length count',min(t[2] for t in runs))
print('top three interval contact lists: PASS (equalities use the proof)')
