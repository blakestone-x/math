"""Python 3.9+, no dependencies. Exact checks accompanying theorem.md."""
from itertools import product
from math import gcd, prod
from fractions import Fraction as F

def step(x,y,c=1,r=1,s=1):
    g=gcd(x,y)
    return y,c*g+(r*x+s*y)//g

def sym(t,X,w):
    a,b,e,f,d=t
    c,r,s=w
    x,y=(a*X+b)//d,(e*X+f)//d
    assert x*d==a*X+b and y*d==e*X+f
    g=gcd(x,y)
    D=a*f-e*b
    if D:
        assert D%(d*g)==0
        z=(g*e,g*f,r*a+s*e,r*b+s*f+c*d*g*g,d*g)
    else:
        m=gcd(a,e)
        i,j=a//m,e//m
        k=b//i
        assert (b,f)==(k*i,k*j) and m*X+k==g*d
        z=(e,f,c*m,c*k+d*(r*i+s*j),d)
    A,B,E,G,H=z
    u,v=step(x,y,*w)
    assert (H*u,H*v)==(A*X+B,E*X+G)
    assert max(z)<=4*max(w)*max(t)**5 and G>0
    return z,not D

pairs=[]
for h in range(3,24):
    for k in range(3,h+1):
        d=h*k-h-k-3
        t,r=divmod(h*h+k*k-1,h*k)
        if d>0 and not r and (h+k+t+1)%d==0:
            pairs.append((h,k))
assert pairs==[(4,3)]
print("All-height period 3: 231 pairs; survivors",pairs)

def orbit(x,y,p):
    z=[]
    for _ in range(p):
        z.append((x,y))
        x,y=step(x,y)
    return z if (x,y)==z[0] else []

cycles=set()
for x,y in product(range(1,501),repeat=2):
    C=orbit(x,y,3)
    if C: cycles.add(tuple(C))
assert {C[0] for C in cycles}==set((a,b) for a,b in product((27,32,60),repeat=2) if a!=b)
print("Independent 500 x 500 starting box, T^3 fixed states:",sorted(C[0] for C in cycles))

# For each listed seed repeat the published orbit, rotate to its largest gcd
# and verify that its symbolic return equation recovers that gcd exactly.
for x,y,p in [(27,32,3),(27,60,3),(514,718,12),(1302,2340,29)]:
    C=orbit(x,y,p)
    assert len(set(C))==p
    M,i=max((gcd(a,b),i) for i,(a,b) in enumerate(C))
    a,b=C[i]
    t=(a//M,0,b//M,0,1)
    z=0
    for _ in C:
        t,q=sym(t,M,(1,1,1))
        z+=q
    A,B,E,G,H=t
    assert (H*(b//M)-E)*M==G>0
    print("period",p,"max gcd",M,"proportional stages",z,"recovered exactly")

n=z=0
for u,v in product(range(1,8),repeat=2):
    if gcd(u,v)!=1:continue
    for M in range(1,31):
        for w in product((1,2),repeat=3):
            t=(u,0,v,0,1)
            for _ in range(8):
                t,q=sym(t,M,w)
                n+=1; z+=q
print("weighted symbolic transitions",n,"proportional",z)

def gap(gs,ws):
    L=(2*max(max(w) for w in ws))**len(gs)
    K=4*L
    Q=1; omit=set()
    for i in sorted(range(len(gs)),key=gs.__getitem__):
        if gs[i]>2*K*Q:omit.add(i)
        else:Q*=gs[i]
    def matrix(S):
        a,b,c,d=1,0,0,1
        for i,(g,(r,s)) in enumerate(zip(gs,ws)):
            t=F(0) if i in S else F(1,g)
            a,b,c,d=c,d,t*(r*a+s*c),t*(r*b+s*d)
        return a,d,(1-a)*(1-d)-b*c
    a,d,D=matrix(set())
    _,_,E=matrix(omit)
    assert (Q*E).denominator==1 and abs(D-E)<F(1,2*Q)
    if a<1 and d<1 and D>0:
        assert E>0 and D>=F(1,2*Q)
        return bool(omit)
    return False

n=z=0
for p in range(1,5):
    for gs in product((1,3,10**9),repeat=p):
        for ws in product(((1,1),(1,3),(3,1)),repeat=p):
            z+=gap(gs,ws)
            n+=1
print("exact weighted determinant tests",n,"stable with omissions",z)
