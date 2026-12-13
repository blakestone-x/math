"""Independent exact diagnostics for the 2267 gate."""
from itertools import combinations
from fractions import Fraction as F
from math import isqrt
from collections import Counter
H = {(a,b) for a in range(-5,6) for b in range(-5,6) if a*a+a*b+b*b in [0,1,3]}
def hull(pts):
    def half(order):
        chain=[]
        for p in order:
            while len(chain)>1:
                x,y=chain[-2]
                u,v=chain[-1]
                if (u-x)*(p[1]-y)>(v-y)*(p[0]-x): break
                chain.pop()
            chain.append(p)
        return chain[:-1]
    return len(half(sorted(pts)))+len(half(sorted(pts, reverse=True)))
for parent in [H|{(-2,0),(-2,2),(0,-2)},H|{(-2,0),(0,2),(2,-2)},(H-{(-1,-1),(-2,1)})|{(2,0),(0,2),(-2,2),(2,1)}]:
    print("monotone chain",sorted(Counter(hull(w) for w in combinations(parent,14)).items()))
# Check the interval with a distinct dyadic tiling by 2^-14 and an upper
# bound on the limiting angle difference via 2^(-54) outward surds.
def sqrtlo(x):
    a=isqrt((x.numerator<<108)//x.denominator)
    return F(a,1<<54)
m=F(871,5000)
lo,hi=F(577,500),F(1169,1000)
slack=[]
while lo<hi:
    u=min(lo+F(1,1<<14),hi)
    R=(1+sqrtlo(1-((3-lo**2)/(2*lo))**2))/2
    r=sqrtlo(R)
    a=r+(1-1/lo**2)/(4*r)
    assert F(7,10)<r<a<1
    lower=r*a-(sqrtlo((1-r*r)*(1-a*a))+F(1,1<<54))
    upper=2*((u*u-1+m*m)/(2*u*m))**2-1
    slack.append(lower-upper)
    lo=u
assert min(slack)>F(1,1000)
print("dyadic intervals",len(slack),"cos slack in millionths",int(min(slack)*10**6))
# Midpoint identity and chain comparisons via rational rotation.
def turn(t):
    return ((1-t*t)/(1+t*t),2*t/(1+t*t))
def mul(z,w):
    return z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0]
def dot(z,w):
    return z[0]*w[0]+z[1]*w[1]
def add(z,w):
    return z[0]+w[0],z[1]+w[1]
def scale(c,z):
    return c*z[0],c*z[1]
def debit(q):
    c=[turn(t) for t in q]
    z=[(F(1),F(0))]
    for x in c:z.append(mul(z[-1],x))
    P=[(F(0),F(0))]
    for i,v in enumerate(z):P.append(add(P[-1],scale((-1)**i,v)))
    v2=add(add(P[4],P[5]),scale(-1,add(P[0],P[1])))
    loss=1-dot(P[3],P[3])
    residual=sum(c[j][0] for j in (0,3))-sum(c[j][0] for j in (1,2))
    last=add(P[5],scale(-1,P[2]))
    assert loss>0 and residual<=0
    final=1-dot(last,last)
    assert dot(v2,z[2])==residual-(loss+final)/2
    loss=min(loss,final)
    assert dot(v2,z[2])<=-loss<0
    assert dot(v2,v2)>=loss**2
count=0
for t in range(2,32):
    for u in range(1,t):
        x,y=F(t,100),F(u,100)
        for q in [(x,y,x,y),(y,x,y,x),(x,y,x,x),(x,x,y,x),(y,y,y,x),(x,y,y,y)]:
            debit(q)
            count+=1
print("signed midpoint checks",count)
