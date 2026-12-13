from itertools import combinations as comb,combinations_with_replacement as combrep,product
from collections import Counter
def allm(L):
 return [set(l) for k in range(len(L)+1) for l in comb(L,k)]
def edge(a,b):
 return tuple(sorted((a,b)))
def mask(ts):
 r=7;a=r+len(ts);L=range(1,8)
 seq=[1,3,5,7,2,4,6]
 D={(j,j+1) for j in range(1,r)}
 fans={j:[j-1] for j in range(2,7)}
 for k,t in enumerate(ts):
    seq.insert(seq.index(t+1),-k)
    D.add(edge(-k,t));fans[t].append(-k)
 for j in range(2,7):fans[j].append(j+1)
 hands=[edge(fans[i][-2],fans[i+1][1]) for i in range(2,6)]
 M=[(1,7),(2,6)]+hands
 gaps=[(1,6),(2,7)]
 S=[(j-1,j+1) for j in range(2,r)]+gaps
 assert not (D&set(S) or set(M)&set(S) or D&set(M))
 assert len(set(M))==r-1 and len(set(S))==r
 forbid=[]
 for sel in comb(seq,6):
    for l in [sel,sel[::-1]]:
        for j in range(6):
            b,p,k,v,q,x=l[j:]+l[:j]
            if all(edge(*pair) in D for pair in [(b,v),(p,q),(k,x)]):
                forbid.append(({edge(b,p),edge(v,q),edge(p,k)},{edge(b,q),edge(p,v)}))
 for S0 in allm(S):
    j=len(S0)
    occ={i for i in range(2,r) if (i-1,i+1) in S0}
    ban=set()
    for req,bad in forbid:
        if req<=S0:ban.update(bad)
    for M0 in allm([e for e in M if e not in ban]):
        e=len(M0)
        for i in range(0,min(e+j-a-1,19-a-j)+1):
            yield i,occ,len(set(gaps)&S0),e,M0,S0
def words():
 for u in (1,2):
    for ts in combrep(range(2,7),u):
        for row in mask(ts):yield len(ts),ts,*row
def guarded():
 for u,ts,i,S,o,e,M,J in words():
    a=7+u;b=19-a-i
    v=set(ts)&{3,4,5}
    eps=u-len(v)
    slots=int(3 in S)+int(5 in S)+sum(int(j-1 in S)+int(j+1 in S) for j in v)
    alpha=max(0,a-b+o)
    slack=2*i+eps-1
    if slack<alpha+1:continue
    if 2*len(S)>2*(slack+b-a)+slots:continue
    yield u,ts,i,S,o,e,M,J
def zig(ts,i,S,o,e,M,J):
    t,=ts
    ns=set(range(1,8))
    D={edge(j,j+1) for j in range(1,7)}|{(0,t)}
    ds=5 if t==4 else 6
    us=4 if t==4 else 5
    P={}
    def rec(n):
        if n<0:return P.copy()
        for j in range(1,11):
            if j in P.values():continue
            if any(abs(j-p)<(ds if edge(n,k) in D else us if edge(n,k) in M else 2 if n in S and k in S else 1) for k,p in P.items()):continue
            P[n]=j
            x=rec(n-1)
            if x:return x
            del P[n]
    return rec(7)

from fractions import Fraction as F
def clb(x):return 1-x*x/2+x**4/24-x**6/720
def angles(d,t,a):
 D=F(d,1000);t=F(t,1000);a=F(a,1000)
 assert clb(t)>(1+1/D)/2 and clb(a)>1/D
 return D,t,a
PI=F(22,7)
r6=F(24494,10000);r2=F(14142,10000)
assert r6**2<6 and r2**2<2
D,t,a=angles(1200,411,585)
assert 2*r6*t+2*a>PI
D,t,a=angles(1174,387,551)
assert (D-1)/D+2*r6*t+2*a>PI
assert F(85,100)*D<1 and 3*110**2>128**2*D**4
D,t,a=angles(1144,356,507)
assert 6*t+2*a>PI
assert (D*D-1-(D/7)**2)**2<3*(D/7)**2 and D/7<F(1,6)
D,t,a=angles(1160,373,531)
assert 4*r2*t+2*a>PI
assert (D*D-1-(D/6)**2)**2<3*(D/6)**2 and D/6<F(1,5)
print('angle and scale guards passed')
raw=list(words())
print('first',sorted(Counter((u,i) for u,ts,i,*_ in raw).items()))
for u,ts,i,*_ in raw:
 assert i<=2
 b=12-u-i
 eps=u-len(set(ts)&{3,4,5})
 assert b+3*i+i*(i-1)//2+eps+2+u<20
tot=Counter()
for u,ts,i,S,o,e,M,J in guarded():
 if u==2:
    assert e==6 and o==1 and len(S)==3+i and {3,5}<=S
    if set(ts)&{3,4,5}:
        assert set(range(2,6))<=S or set(range(3,7))<=S
        tot['two:four-run']+=1
    else:tot['two:terminal']+=1
 elif i==2:
    t,=ts
    assert t in (3,5) and e==6 and {t-1,t,t+1}<=S
    tot['one:bisected']+=1
 else:
    assert i==1
    t,=ts
    if t in (3,4,5):
       assert zig(ts,i,S,o,e,M,J) is None
       tot['one:zigzag']+=1
    else:
       if t==6:
          M={edge(8-a if a else 0,8-b if b else 0) for a,b in M}
          S={8-j for j in S}
       assert {(1,7),(2,6),(0,4)}<=M and 2 in S
       if e==6:
          if {4,6}&S:tot['one:subturn']+=1
          else:
             assert S=={2,3,5}
             tot['11010']+=1
       else:
          assert e==5
          if S=={2,3,4,6}:
             assert (2,5) not in M
             tot['11101']+=1
          else:
             assert S=={2,3,5,6} and (4,7) not in M
             tot['11011']+=1
print('second',sorted(tot.items()))
from math import isqrt
N=1<<40
class R:
 def __init__(self,x,y=None):
    self.a=x; self.b=x if y is None else y
    assert self.a<=self.b
 def __add__(x,y):return R(x.a+y.a,x.b+y.b)
 def __sub__(x,y):return R(x.a-y.b,x.b-y.a)
 def __mul__(x,y):
    L=(x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b)
    return R(min(L)//N,-(-max(L)//N))
 def root(x):return R(isqrt(max(0,x.a)*N),isqrt(x.b*N)+1)
one=R(N);eight=R(8*N)
def cs(t):
 a,b=t
 def low(x):return ((N*N-x*x)*N//(N*N+x*x),2*x*N*N//(N*N+x*x))
 c,s=low(a);C,S=low(b)
 return R(C,c+1),R(s,S+1)
def mul(v,w):
 x,y=v;c,s=w
 return x*c-y*s,x*s+y*c
def add(v,w):return v[0]+w[0],v[1]+w[1]
def sub(v,w):return v[0]-w[0],v[1]-w[1]
def ds(v,w):
 x,y=sub(v,w)
 return x*x+y*y

def test(t,u,word):
 if t[1]<u[0]:return 'order'
 a,b=cs(t),cs(u)
 h=eight*a[1]*b[1]*mul(a,b)[0]
 L=one-h
 if 1000000*L.b<850**2*N or 110*h.b<N:return 'scale'
 m=a[0]-(a[0]*a[0]-h).root()
 P=[(R(0),R(0)),(one,R(0))];S=[]
 v=P[1]
 for j in word:
    z=a if j=='1' else b
    u=mul(v,z)
    if j=='1':S.append(sub(P[-1],(m*u[0],m*u[1])))
    v=mul(u,z)
    P.append(sub(P[-1],v))
    v=R(0)-v[0],R(0)-v[1]
 for j in (0,1):
    k=ds(P[j],P[6-j])-L
    if k.a>0 or k.b<0:return 'legs'
 # Disjoint closed intervals; all labels low.
 score=0; last=0
 for hi,lo in sorted((k.b,k.a) for k in (ds(A,B) for A,B in comb(P+S,2)) if k.b<L.a):
    if lo>last:
        last=hi;score+=1
        if score==8:return 'palette'

def cover(word):
 start=(0,9*N//32)
 stack=[(start,start,0)]
 leaves=Counter();depth=0
 while stack:
    x,y,j=stack.pop()
    v=test(x,y,word)
    if v:
        leaves[v]+=1;depth=max(depth,j);continue
    assert j<60,(x,y,word,j)
    a,b=(x if j%2==0 else y);k=(a+b)//2
    for u in ((a,k),(k,b)):
        stack.append((u,y,j+1) if j%2==0 else (x,u,j+1))
 print(word,dict(sorted(leaves.items())),depth)

for t in ('11010','11101','11011'):cover(t)
