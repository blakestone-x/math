"""Exact diagnostics for the supported three-diameter theorem."""
from fractions import Fraction as F
from itertools import combinations, product
q=lambda x:F(str(x))
root,Root=q(1.732),q(1.7321)
a,A=q(1.4142),q(1.4143)
r,R=q(1.931),q(1.932)
M=q(.184)
assert root**2<3<Root**2 and a*a<2<A*A
assert r*r<2+root<2+Root<R*R
assert F(22,7)/(3*root)<q(.61)
assert q(.95)**2<1-q(.61)**2/4
assert root*F(1,2)*q(.95)>F(1,3)
assert F(13,6)*q(.61)**2<1 and q(.61)+F(1,3)<1
assert 2/root+M<q(1.339)
assert 1-q(1.339)**2/2>q(.092)
assert 2/root+2*R*M<r
assert 1-(2+2*R-q(.84))*M>0
assert 1-(2*(1+Root)-q(.84))*M>0
assert root*(1-(1+Root-q(.84))*M)>1
assert A*(1+Root)<4
assert (3-2*a)/root<q(.1)
assert a*(1-(1+Root-q(.84))*q(.1))>1
assert root/(2*R)>1/(2*r)
assert (1+root)**2/4>1 and root>(1+Root)/2
print('rational angle, scale and exposure bounds: pass')

# Formal Q[sqrt(3)] coordinates in units of m.
class E(tuple):
    def __new__(cls,x,y=0):
        if isinstance(x,E):
            return x
        return tuple.__new__(cls,(F(x),F(y)))
    def __add__(x,y):
        y=E(y); return E(x[0]+y[0],x[1]+y[1])
    __radd__=__add__
    def __neg__(x):
        return E(-x[0],-x[1])
    def __sub__(x,y):
        return x+(-E(y))
    def __rsub__(x,y):
        return E(y)+(-x)
    def __mul__(x,y):
        y=E(y); return E(x[0]*y[0]+3*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
    __rmul__=__mul__
H=F(1,2)
S=E(0,1)
g=1+S
G=2+S
D=3+2*S
def add(x,y): return tuple(u+v for u,v in zip(x,y))
def sub(x,y): return tuple(u-v for u,v in zip(x,y))
def times(t,x): return tuple(t*u for u in x)
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def norm2(x): return dot(x,x)
def rot(v):
    x,y=v
    return (H*(S*x-y),H*(x+S*y))
N=[(E(0),E(1))]
for k in range(12): N.append(rot(N[-1]))
assert N[0]==N[-1]
O=(E(H),-E(1)-S*H)
apot=1+S*H
vertices=[add(O,times(apot,n)) for n in N[:12]]
# vertices above are side midpoints; generate left endpoints separately.
Z=[add(Mid,(-H*n[1],H*n[0])) for Mid,n in zip(vertices,N)]
P=[add(O,times(g,n)) for n in N]
assert Z[0]==(E(0),E(0)) and Z[-1]==(E(1),E(0))
assert P[1]==(-S*H,E(H))
checked=0
for i in range(12):
    assert norm2(sub(P[i],Z[i]))==norm2(sub(P[i],Z[i-1]))==E(1)
    assert norm2(sub(P[i],Z[(i+1)%12]))==2+S
    for j in range(12):
        if (i-j)%12 in (2,10):
            di,dj=P[i],P[j]
            ti=sub(di,times(D,N[i]))
            tj=sub(dj,times(D,N[j]))
            assert norm2(sub(di,dj))==g*g
            assert norm2(sub(ti,tj))==G*G
            assert norm2(sub(di,tj))==D*D-g*G
            assert g*G==S*D-1
            checked+=1
assert add(sub(N[2],N[0]),sub(N[6],N[4]))==sub(N[4],N[2])
assert sub(N[4],N[2])==times(-1,N[0])
assert G-S==E(2)
print('ordered exact resonance frames:',checked)

slots=0
for length in range(1,8):
    base=range(-1,length+1)
    def used(i): return {i,i+1}&set(range(length+1))
    for i,j in combinations(base,2):
        if not (used(i)&used(j)) and j-i==2:
            assert used(i) and used(j)
            assert {i+1,i+2}<=set(range(length+1))
            if 0<=i and j<length:
                assert len(set(range(i-1,i+3))&set(range(j-1,j+3)))==2
            slots+=1
    for trip in combinations(base,3):
        assert any(j-i!=2 for i,j in combinations(trip,2))
assert slots==28
print('positions for two owners including virtual ends:',slots)
rset=set()
for a0,k,V,P in product(range(7),repeat=4):
    if not (1<=k and k+a0+1<=V<=6-a0<=min(2*k,k+P) and P<=k): continue
    if P>=2:
        assert V>3
    else:
        rset.add((a0,k,V,P))
assert rset=={(0,5,6,1)}
print('surviving one-double ledger:', sorted(rset))
print('PASS; diagnostic only')
