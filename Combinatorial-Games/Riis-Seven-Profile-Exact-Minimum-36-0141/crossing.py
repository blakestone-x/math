"""Certified scores and crossing order on the unpruned triangle intervals.
All rounding is downwards. Branches that propose root locations are heuristic.
Every accepted result uses only integer inequalities and analytically signed slopes.
"""
from pathlib import Path
from itertools import combinations,permutations
from functools import lru_cache
from collections import Counter, defaultdict
import sys
from profiles import alltypes
from links import components
if not __debug__:raise RuntimeError("Assertions required")
bits=216
M=1<<bits
G=1<<180
def sgn(x):return (x>0)-(x<0)
@lru_cache(32768)
def power(p,a,b):
    """Floor M * p^a q^b at p/G."""
    return (M*p**max(a,0)*(G-p)**max(b,0)*G**max(-a-b,0))//(p**max(-a,0)*(G-p)**max(-b,0)*G**max(a+b,0))
def upper(l,r,a,b):
    return 1+(M*(r if a>0 else l)**max(a,0)*(G-l if b>0 else G-r)**max(b,0)*G**max(-a-b,0))//(l**max(-a,0)*(G-r)**max(-b,0)*G**max(a+b,0))
def bound(X,Y,l,r):
    n,k=X[-1];m=Y[-1][1]
    return (n-1)*upper(l,r,m,n-m)+sum(max(upper(l,r,c-a,n-j-c+a) for c in {k,m}) for j,a in X[:-1])
def slope(X,Y,l,r):
    """Nonzero sign is the direction of F/H. Centre slope is a proposal only."""
    n=X[-1][0];assert 0<l<=r<=G//2
    t=max(bound(X,Y,l,r),bound(Y,X,l,r))
    assert t*2<M,('norm',t/M)
    # For h=p^-a q^(a-j), h'=(jp-a) p^(-a-1) q^(a-j-1).
    low=high=guess=0
    c=(l+r)//2
    for j,a in set(X)^set(Y):
        d=1 if (j,a) in Y else -1
        s=(j*l-a*G)*d;u=(j*r-a*G)*d
        A=(M*G**(j+2))//(r**(a+1)*(G-l)**(j-a+1))
        B=upper(l,r,-a-1,a-j-1)
        low+=min(A*s,B*s,A*u,B*u)
        high+=max(A*s,B*s,A*u,B*u)
        guess+=d*(j*c-a*G)*power(c,-a-1,a-j-1)
    err=(32*n*n*t*G*G+l-1)//l
    return (1 if low>err else -1 if high< -err else 0),guess//G
def inputs(X,Y,p):
    n,k=X[-1];m=Y[-1][1]
    terms=[(n-j,power(p,k-a,n-j-k+a),power(p,m-a,n-j-m+a)) for j,a in X[:-1]]
    return sum(power(p,-a,a-j) for j,a in X),terms,power(p,m,n-m)
def step(v,w,A):
    _,terms,R=A
    y=sum(w);a=[]
    for z in reversed(w):
        a.append(-y*R);y-=z
    for d,t,h in terms:
        for i in range(d):a[i]+=h*w[d-1-i]
        for i in range(d,len(v)):a[i]-=t*v[i-d]
    return [M+(x>>bits) for x in a]
@lru_cache(8192)
def value(X,Y,p):
    n=X[-1][0]
    A=inputs(X,Y,p);B=inputs(Y,X,p)
    assert max((n-1)*(r+1)+sum(max(t,h)+1 for _,t,h in ts) for _,ts,r in (A,B))*2<M
    v=w=[M]*(n-1)
    for _ in range(256):
        a,b=step(v,w,A),step(w,v,B)
        if max(abs(j-h) for j,h in zip(v+w,a+b))<=2:break
        v,w=a,b
    else:raise ArithmeticError('lag iteration')
    assert max(map(abs,v+w))<=2*M
    def L(data,v):
        return (data[0]-sum(v))*M-sum(t*sum(v[:n-d-1]) for d,t,h in data[1])
    return L(B,w)-L(A,v)
def sign(X,Y,p):
    n=X[-1][0];f=value(X,Y,p)
    assert abs(f)>M*(2*n+2*n*n*(8+8*n)),'insufficient precision'
    return sgn(f)
def read_rows(n,kind):
    for line in Path(f'{kind}{n}.txt').read_text().splitlines():
        a,b,c,l,r=map(int,line.split())
        assert 0<=a<b<c and 0<=l<r<=1<<143
        yield a,b,c,l<<36,r<<36
def order(X,Y,l,r):
    direction,s=slope(X,Y,l,r)
    if not direction:raise ArithmeticError('slope')
    assert direction==sgn(s)
    return (X,Y,s) if direction>0 else (Y,X,-s)
def point(edge,c):
    x,y,s=edge
    return c-value(x,y,c)*G//(M*s)
def mixed(W,v):
    a,b,c,l,r=v
    e=[order(W[i],W[j],l,r) for i,j in [(a,b),(b,c),(c,a)]]
    inc=[i for i,x in enumerate((a,b,c)) if e[i][0]==W[x]]
    dec=[i for i in range(3) if i not in inc]
    if not inc or not dec:raise ArithmeticError('common direction')
    # All e are oriented so as to change from losing to winning.
    # To preclude a target, find one losing increasing edge and one
    # winning increasing edge in the reverse direction at a common cut.
    t=[(l+r)//2]*3
    for attempt in range(6):
        t=[max(l,min(r,point(e[i],t[i]))) for i in range(3)]
        for left,right in ((inc,dec),(dec,inc)):
            i=max(left,key=t.__getitem__);j=min(right,key=t.__getitem__)
            h=(t[i]+t[j])//2
            if not ((h==l or sign(*e[i][:2],h)<0) and (h==r or sign(*e[j][:2],h)>0)):break
        else:return attempt
    raise ArithmeticError('cut')
def checkmixed(n,W):
    cnt=Counter();bad=[]
    for v in read_rows(n,'mixed'):
        assert len({W[x][-1][1] for x in v[:3]})>1
        try:cnt[mixed(W,v)]+=1
        except (AssertionError,ArithmeticError) as e:
            bad.append((v,str(e)))
            if len(bad)<4:print('exception',v,str(e))
    Path(f'remaining{n}.txt').write_text(''.join(' '.join(map(str,v))+' '+why+'\n' for v,why in bad))
    print(n,'mixed transitive',sum(cnt.values()),'iterations',cnt,'remaining',len(bad),flush=True)
    return len(bad)
if __name__=='__main__':
    n=int(sys.argv[1]);W=list(alltypes(n))
    if sys.argv[2]=='mixed':checkmixed(n,W)


