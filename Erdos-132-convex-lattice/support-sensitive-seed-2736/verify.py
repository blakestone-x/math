"""Exact rational checks and finite geometric controls. Standard library only."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("run without -O")

n=5000000
x0=F(".666")
assert F(2,3)-F(2,n)>x0
U0=x0*n
R0=1824
assert U0==3330000 and U0>R0**2 and F(608,U0)<F(".0002")
for rho,bound in [(F(2,3),".009"),(F(".68"),".0105"),
                  (F(".70"),".01275"),(F(".72"),".015"),(F(".80"),".024")]:
    assert min(F(".024"),F(".009")+F(".1125")*(rho-F(2,3)))==F(bound)
assert F(".009")+F(".1125")*(F(".8")-x0)==F(".024075")
assert F(".009")-x0*F(".1125")<0  # q increases

T=100
alpha=F(13,5)
b2=alpha/(alpha**2-2)
b4=alpha/(alpha**2-4)
A=F(".0377")
B=F(".0473")
assert F(2*T*T,3*U0)+alpha*T/(4*R0)<A
assert F(8,U0)+F(4,T)+4*alpha*(b4**2+b2**2*(1+b2**2))/R0<B
q=F(".009")/x0
a=F(4,R0)
b=F("2.829")/R0
theta=F(".79")
c=F("1.416")
assert F("2.829")**2>8
assert F(2,U0)+2*q*q<(c*q)**2
assert 3*a*theta/4+b*theta**2/2<2*c*q*(q+A)
assert a/(4*theta**3)+b/(2*theta**2)<(q+A)**2
print("upper radical and threshold arithmetic OK")

v=F("7.9998")
assert v*x0-2>0 and v*x0+2-96*F(".025")>0
# coefficients in y=z-x0 in increasing order
def mul(a,b):
    return [sum(u*w for i,u in enumerate(a) for j,w in enumerate(b) if i+j==k)
            for k in range(len(a)+len(b)-1)]

z=[x0,1]
h=[F(".009"),F(".1125")]
z2=mul(z,z)
W=[v*z2[0]-2*z[0],v*z2[1]-2-48*h[0],v*z2[2]-48*h[1]]
C=[(A+B)*i+(1+c)*j for i,j in zip(z,h)]
Q=[i-140*j for i,j in zip(mul(W,W),mul(z2,C)+[0])]
assert all(q>F(b) for q,b in zip(Q,[".046","-.315","1.64","-7.2","0"]))
assert F(".046")>F(".315")*F(".134")
assert F("1.64")>F("7.2")*F(".134")
print("lower quartic coefficients:",", ".join(map(str,Q)))

# Spend at most the number of forbidden anchors plus one per cyclic block.
def cycle(S):
    return list(zip(S,S[1:]+S[:1]))

def check_block(S,J):
    assert J<=set(S)
    return sum(a in J or b in J for a,b in cycle(S))<=len(J)+1

blocks=0
for m in range(3,21):
    for start,k in product(range(m),range(m+1)):
        assert check_block(list(range(m)),{(start+i)%m for i in range(k)})
        blocks+=1
print("cyclic blocks including empty/full:",blocks)

# Rational lens. Two diameter hubs, with both diameter and unit fans.
# Check the graph directly and enumerate all choices of witnesses.
def d2(p,q):
    return sum((x-y)**2 for x,y in zip(p,q))

def det(p,q,r):
    return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])

cases=tot=nonempty=0
for r,s in product(range(1,6),range(2,6)):
    D=F(1001,1000)
    T=(F(0),F(0))
    V=(F(0),D)
    def arc(R,count):
        out=[]
        for i in range(1,count+1):
            t=F(i,32)
            out.append((R*2*t/(1+t*t),R*(1-t*t)/(1+t*t)))
        return out
    def refl(points):
        return [(x,D-y) for x,y in points]
    A=[T]+refl(arc(D,r))+arc(D,r)[::-1]+[V]
    B=refl(arc(1,s))+arc(1,s)[::-1]
    Z=A+B
    u=len(Z)
    assert len(set(Z))==u
    for S in [A,B]:
        assert all(det(p,q,v)>0 for p,q,v in combinations(S,3))
    Dnbr={t:{v for v in Z if d2(t,v)==D*D} for t in Z}
    Unbr={t:{v for v in Z if d2(t,v)==1} for t in Z}
    assert all(d2(t,v)<=1 or v in Dnbr[t] for t,v in combinations(Z,2))
    assert all(Dnbr[t] for t in A) and all(not Dnbr[t] and Unbr[t] for t in B)
    assert all(check_block(A,J) for J in Dnbr.values())
    cases+=1
    for choices in product(*(sorted(Dnbr[t] or Unbr[t]) for t in Z)):
        P=dict(zip(Z,choices))
        f=Counter(P[t] for t in A)
        g=Counter(P[t] for t in B)
        for t in Z:
            assert len(Dnbr[t])<=f[t]+2
            assert sum(f[a]>0 for a in Dnbr[t])<=3
            assert sum(g[a]>0 for a in Dnbr[t])<=2
            for S in [A,B]:
                assert check_block(S,{v for v in S if P[v]==t})
        for x in Z:
            row2={y for y in Z if P[y] in Dnbr[P[x]] and (x in B or y in B)}
            row3=Dnbr[P[x]] if x in B else set()
            row4={y for y in B if P[y] in Dnbr[x]}
            hit=sum(a in row2|row3|row4 or b in row2|row3|row4
                    for a,b in cycle(A)+cycle(B))
            assert hit<=len(row2)+len(row3)+len(row4)+8
            nonempty+=bool(hit)
        tot+=1
print("lens cases, witness maps, nonempty excluded edge rows:",cases,tot,nonempty)
