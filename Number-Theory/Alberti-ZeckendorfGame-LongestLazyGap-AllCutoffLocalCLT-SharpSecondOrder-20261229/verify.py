"""Exact deterministic checks for the Zeckendorf gap proof; stdlib only."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from fractions import Fraction
from math import sqrt

def fibs(k):
    f=[0,1,2]
    while len(f)<=k: f.append(f[-1]+f[-2])
    return f
F=fibs(50)
def g(r): return r*r//4

def words(t):
    if t==1: yield (1,); return
    for w in words(t-1):
        yield w+(1,)
    if t==2: yield (0,1)
    else:
        for w in words(t-2): yield w+(0,1)

def blocks(w):
    eps=int(w[0]==0)
    parts=tuple(len(z)+1 for z in ''.join(map(str,w[eps:])).split('0'))
    return eps,parts

def gap(parts):
    for p,r in enumerate(parts):
        if r>=3:return g(r-1)+sum(map(g,parts[p+1:]))
    return 0

@lru_cache(None)
def reward_hist(m):
    if m==0:return Counter({0:1})
    ans=Counter()
    for r in range(2,m+1):
        for a,c in reward_hist(m-r).items():ans[a+g(r)]+=c
    return ans

def conditioned(w,k):
    """The exact conditional key and additive shift in the manuscript."""
    eps,b=blocks(w); j=len(w)
    if k==j:return ('whole',w),0,gap(b)
    p=next((p for p,r in enumerate(b) if r>=3),None)
    if p is None:return ('whole',w),0,0
    s=len(b); ns=0
    while ns<k+1:
        s-=1;ns+=b[s]
    if p>=s:return ('whole',w),0,gap(b)
    pre=b[:p+1]; suffix=b[s:]; mid=b[p+1:s]
    m=sum(mid); c=g(pre[-1]-1)+sum(map(g,suffix))
    assert c+sum(map(g,mid))==gap(b)
    return (eps,pre,suffix),m,c

lists={}; allw=[None]; count=0; paircount=0
for t in range(1,21):
    ws=sorted(words(t),key=lambda w:w[::-1])
    vals=[sum(v*F[i] for i,v in enumerate(w,1)) for w in ws]
    assert vals==list(range(F[t+1]-1,F[t+2]-1))
    assert len(ws)==F[t]
    lists[t]=ws;allw.extend(ws);count+=len(ws)
    for w in ws:
        eps,ps=blocks(w)
        assert sum(ps)==t+1-eps
        # Integer version of the deterministic block lower bound:
        W=sum(i*v for i,v in enumerate(w,1)); D=gap(ps)
        assert 2*(W-D)>=t*(t+1)//2-3*t-1
        assert W-D<=t*(t+1)//2
    for eps in (0,1):
        hist=Counter(sum(map(g,blocks(w)[1])) for w in ws if (w[0]==0)==bool(eps))
        assert hist==reward_hist(t+1-eps)
    # Every complete high-prefix cylinder, every resulting conditioning class.
    for k in range(t+1):
        classes=defaultdict(Counter)
        for w in ws:
            key,m,c=conditioned(w,k)
            classes[(w[t-k:],key,m,c)][gap(blocks(w)[1])-c]+=1
            paircount+=1
        for (_,key,m,c),hist in classes.items(): assert hist==reward_hist(m)
print('word/interval/reward exact checks:',count)
print('conditional-composition records checked:',paircount)

# Exact coefficients in Q[q]/(q²+q−1).
class A:
    def __init__(self,a,b=0):self.a=Fraction(a);self.b=Fraction(b)
    def __eq__(self,o):return isinstance(o,A) and (self.a,self.b)==(o.a,o.b)
    def __add__(self,o):
        if not isinstance(o,A):o=A(o)
        return A(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return A(-self.a,-self.b)
    def __sub__(self,o):return self+-o
    def __rsub__(self,o):return -self+o
    def __mul__(self,o):
        if not isinstance(o,A):o=A(o)
        return A(self.a*o.a+self.b*o.b,self.a*o.b+self.b*o.a-self.b*o.b)
    __rmul__=__mul__
    def __truediv__(self,o):
        if not isinstance(o,A):o=A(o)
        c=A(o.a-o.b,-o.b);n=(o*c).a
        return self*c*A(1/n)
    def __pow__(self,n):
        a=A(1)
        for _ in range(n):a=a*self
        return a
q=A(0,1);x=q*q
s1=x/(1-x)**2;s2=x*(1+x)/(1-x)**3
s3=x*(1+4*x+x**2)/(1-x)**4
s4=x*(1+11*x+11*x**2+x**3)/(1-x)**5
eg=(1+q)*s2+q*s1;er=2+q/(1-q)
eg2=(1+q)*s4+2*q*s3+q*s2
erg=(2+2*q)*s3+3*q*s2+q*s1
er2=er**2+q/(1-q)**2
mu=eg/er;sig=(eg2-2*mu*erg+mu**2*er2)/er
assert (er,eg,eg2,erg,er2)==(A(3,1),A(3,2),A(41,26),A(20,12),A(13,7))
assert mu==A(Fraction(4,5),Fraction(3,5))
assert sig==A(Fraction(79,25),Fraction(58,25))
print('exact Q[q] moments and variance: PASS')
