from itertools import combinations as comb,combinations_with_replacement as combrep,product
from collections import Counter
def allm(L):
 return [set(l) for k in range(len(L)+1) for l in comb(L,k)]
def edge(a,b):
 return tuple(sorted((a,b)))
def mask(ts):
 r=6;a=r+len(ts);L=range(1,7)
 seq=[1,3,5,2,4,6]
 D={(j,j+1) for j in range(1,r)}
 fans={j:[j-1] for j in range(2,6)}
 for k,t in enumerate(ts):
    seq.insert(seq.index(t+1),-k)
    D.add(edge(-k,t));fans[t].append(-k)
 for j in range(2,6):fans[j].append(j+1)
 hands=[edge(fans[i][-2],fans[i+1][1]) for i in range(2,5)]
 M=[(1,5),(2,6)]+hands
 gaps=[(1,6),(2,5)]
 S=[(j-1,j+1) for j in range(2,r)]+gaps
 assert not (D&set(S)  or D&set(M))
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
        if req<=S0 and (2,5) not in req:ban.update(bad)
    for M0 in allm([e for e in M if e not in ban]):
        if any(req<=S0 and not req&M0 and bad&M0 for req,bad in forbid):continue
        e=len(M0)
        for i in range(0,min(e+j-a-1,19-a-j)+1):
            yield i,occ,len(set(gaps)&S0),e,M0,S0
def words():
 for u in (2,):
    for ts in combrep(range(2,6),u):
        for row in mask(ts):yield len(ts),ts,*row

def checklist():
 modes=Counter()
 for u,ts,i,S,o,e,M,J in words():
    s=len(S)
    assert 2<=s<=4
    N=M&{(1,5),(2,6),(2,5)}
    if s==2:
        assert len(N)==3 and o==2
    elif s==3:assert len(N)>=2
    if len(N)<2:
        assert s==4
    if len(N)>=2 and not {(1,5),(2,6)}<=M:
        assert (2,5) in M and set(ts)<={2,5}
        if s==3 and (1,5) in M:
            assert (2 in S if 2 in ts and 5 not in ts else 5 in S if 5 in ts and 2 not in ts else True)
    modes[s,i]+=1
 print('masks',sorted(modes.items()))
checklist()

from fractions import Fraction as F
def q(x):return F(x,1000)
def cl(x):return 1-x*x/2+x**4/24-x**6/720
def su(x):return x-x**3/6+x**5/120
PI=F(22,7)
D=q(1261)
assert cl(F(4588,10000))>(1+1/D)/2 and cl(q(655))>1/D
assert 4*F(4588,10000)+2*q(655)>PI
D=q(1200);T=q(411);A=q(585)
assert cl(T)>(1+1/D)/2 and cl(A)>1/D
assert 4*T+2*A+2*q(199)/D>PI
assert (2+2*q(1414))*T+2*A+q(199)/q(1261)>PI
assert 6*T+2*A>PI
D=q(1197);p=D**2-1
assert cl(q(581))>1/D
assert PI/2-q(581)-(D-1)/D<q(827)
def cu(z):return 1-z*z/2+z**4/24
assert 1-2*p<q(136) and 1-(1-p)**2/4>q(950)**2
assert q(136)**2+q(50)**2<(D-1)**2
assert q(827)+(PI/3-p/q(1200))/2<q(1200)
assert (2*p+q(1732)*(D-1))*cl(q(600))>q(980)
assert (1+q(1200)**2-q(980)**2)/2<q(740)
assert p>q(800)*q(740)-q(400)**2
assert (1-q(400)-p)**2+q(50)**2<(D-1)**2
assert cu(q(1290))-q(1290)**6/720+q(1290)**8/40320<q(280)
assert cl(q(670))>(1+q(1200)**2-q(980)**2)/(2*q(1200))
assert q(200)**2+q(1200)*q(620)**2<q(730)**2
assert q(730)-p/q(730)<q(140)
assert 3*1000**2>128**2*9**2*D**4
assert 4*(F(1,4)-F(1,4)**3/6)*cl(F(1,2))*q(1160)>1
print("guards passed")
from math import isqrt
N=1<<44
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


def integer(k):return R(k*N)
half=R(N//2);two=integer(2);four=integer(4);zero=integer(0)
def clip(x,y,z):
 return R(max(x.a,y.a),min(x.b,z.b))
def div(x,y):
 assert y.a>0 and x.a>=0
 return R(x.a*N//y.b,-(-x.b*N//y.a))
def mulr(v,c):return(v[0]*c,v[1]*c)
def norm(v):return v[0]*v[0]+v[1]*v[1]
def costest(P,L,S,marks,extra):
 h=one-L
 if 1197**2*L.b<1000**2*N or 1000*h.b<9*N:return 'scale'
 L=clip(L,R(1000**2*N//1197**2),R(-(-991*N//1000)));h=one-L
 q=[[j,ds(P[j-1],P[j+1])] for j in S]
 lo=max(z.a for j,z in q);hi=min(z.b for j,z in q)
 if hi<lo or lo>L.b:return 'selected'
 # common m/D = sqrt(1-z^2/4) - sqrt(L-z^2/4)
 c=one-half*half*R(max(lo,0),min(L.b,hi))
 m=c.root()-(c-h).root()
 lam=one-div((c-h).root(),c.root())
 new=list(P)+extra
 for j,z in q:
    v=add(sub(P[j],P[j+1]),sub(P[j],P[j-1]))
    new.append(sub(P[j],mulr(v,half*lam)))
 scores=[]
 for i,j in comb(range(len(new)),2):
    if j==i+1 and j<6:continue
    z=ds(new[i],new[j])
    if z.a>L.b or z.b<(m*m).a:return 'range'
    if (i+1,j+1) in marks and z.b<L.a:return 'marks'
    if z.b<L.a and z.a>0:scores.append((z.b,z.a))
 score=last=0
 for hi,lo in sorted(scores):
    if lo>last:
        last=hi;score+=1
        if score==8:return 'palette'
def solve2(t,u,S):
 a,b=cs(t),cs(u)
 h=eight*a[1]*b[1]*mul(a,b)[0]
 L=one-h
 if 1197**2*L.b<1000**2*N or 1000*h.b<9*N:return 'scale'
 L=clip(L,R(1000**2*N//1197**2),R(-(-991*N//1000)));h=one-L
 p=div(h,L);f=(one-p)*half;g=(one-f*f).root()
 A=(zero,zero);B=(one,zero);v=mul(a,a)
 C=sub(B,v);Z=add(C,mul(v,mul(b,b)))
 P=[mul(Z,(one-f,zero-g)),A,B,C,Z,mul(Z,(f,zero-g))]
 J=[mul(Z,(half,zero-R(3*N//4).root())),mul(Z,(half,(one-half*half*p*p).root()-g))]
 return costest(P,L,S,{(1,5),(2,6),(2,5)},J)
def cover(test,S):
 start=(0,9*N//32)
 stack=[(start,start,0)]
 leaves=Counter();depth=0;tot=0
 while stack:
    x,y,j=stack.pop()
    v=test(x,y,S)
    if v:
        leaves[v]+=1;depth=max(depth,j);tot+=1;continue
    assert j<70
    a,b=(x if j%2==0 else y);k=(a+b)//2
    for u in ((a,k),(k,b)):
        stack.append((u,y,j+1) if j%2==0 else (x,u,j+1))
 print(S,dict(sorted(leaves.items())),depth,tot,flush=True)

for par in ((1,2),(1,3),(1,4),(2,3)):cover(solve2,par)
def solve3(t,u,par):
 S,M=par
 P=[(zero,zero),(one,zero)];v=P[1]
 for j in range(1,5):
    r=cs(t if j in S else u)
    v=mul(v,mul(r,r))
    P.append(sub(P[-1],v))
    v=zero-v[0],zero-v[1]
 angles={j:cs(t if j in S else u) for j in range(1,5)}
 L1=[]
 for j,k in M:
    if (j,k)==(2,5):
        a,b=angles[2],angles[3]
        L1.append(one-eight*a[1]*b[1]*mul(a,b)[0])
    else:
        a,b,c=[angles[m] for m in (j,j+1,j+2)]
        co=mul(mul(a,c),mul(b,b))[0]
        L1.append(four*(a[1]*a[1]+c[1]*c[1]+two*a[1]*c[1]*co))
 a=max(l.a for l in L1);b=min(l.b for l in L1)
 if a>b:return 'unequal'
 return costest(P,R(a,b),S,set(M),[])

for T in (1,2):
 S=tuple(j for j in range(1,5) if j!=T)
 for M in [((1,5),(2,6)),((1,5),(2,5)),((2,5),(2,6))]:
    cover(solve3,(S,M))
def solve4(t):
 C,S=cs(t)
 z=two*S
 w=two*z*(one-half*z*z)
 l=one-z*z
 L=w*w
 if 1197**2*L.b<1000**2*N or 1000*L.a>991*N:return 'scale'
 if l.a>=w.b:return 'hinge'
 L=clip(L,R(1000**2*N//1197**2),R(-(-991*N//1000)));h=one-L
 v=C-(C*C-h).root()
 if v.a<=0:return
 if (z*z).b<=4*h.a and l.a>0:
    f=div(h,l) # opposite ordinary side
    caps=[]
    for a,b in ((l,f),(f,l)):
        width=a-two*b
        if width.b<=0:continue
        H=(L-half*half*(a-b)*(a-b)).root()
        ht=w-H
        caps.append((width*width+ht*ht).b)
    if not caps or (len(caps)==1 and max(caps)<(v*v).a):return 'cap'
 r=one-two*C*v
 J=v*v+r*z*z
 K=v*v+r*l*l
 if all(d.a>0 for d in (r*z-two*v,J-r*r*z*z,z*z-J,r*l-z,K-r*r*l*l,l*l-K)):return 'jump'
def final():
 leaves=Counter()
 stack=[(0,21*N//128,0)]
 while stack:
    a,b,d=stack.pop()
    t=solve4((a,b))
    if t:
        leaves[t]+=1;continue
    assert d<40,(a/N,b/N,d)
    c=(a+b)//2;stack.extend(((a,c,d+1),(c,b,d+1)))
 print('four W=1',leaves)
final()
