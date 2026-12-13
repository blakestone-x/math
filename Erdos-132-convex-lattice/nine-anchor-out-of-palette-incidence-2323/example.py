"""Extends the exact hexagon example of batch 2305, in Q[r]/(r^2+r-2/3)."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter

# Coordinates in the ordered basis U,V of equal length 1/sqrt(3), angle pi/3.
# Scalar (h,k) denotes h + k*r; r is the positive root of r^2+r = 2/3.
zero,one,r=(F(0),F(0)),(F(1),F(0)),(F(0),F(1))
def add(x,y):return x[0]+y[0],x[1]+y[1]
def scale(x,h):return h*x[0],h*x[1]
def sub(x,y):return add(x,scale(y,-1))
def mul(x,y):
    a,b=x;c,d=y
    return a*c+F(2,3)*b*d,a*d+b*c-b*d
def positive(x):
    # Certified lower bound, enough for every strict order test here.
    return min(x[0]+q*x[1] for q in (F(457,1000),F(458,1000)))>0
assert 457**2+457000<F(2000000,3)<458**2+458000

def orbit(x,y):
    out=[]
    for _ in range(6):
        out.append((x,y))
        x,y=scale(y,-1),add(x,y)
    assert (x,y)==out[0]
    return out
A=orbit(one,zero)
Z=orbit(r,r)
sites=A+Z+[(zero,zero)]
def d(i,j):
    p,q=sites[i],sites[j]
    x,y=sub(p[0],q[0]),sub(p[1],q[1])
    return scale(add(add(mul(x,x),mul(x,y)),mul(y,y)),F(1,3))
def low(i,j):return positive(d(i,j)) and positive(sub(one,d(i,j)))
def atmost(i,j):return low(i,j) or d(i,j)==one

# Entries are squared distances, including the allowed, unused 1/4.
R2=mul(r,r);D2=scale(one,F(4,3))
palette=[sub(one,scale(r,2)),R2,scale(one,F(1,4)),scale(one,F(1,3)),
         sub(one,r),scale(R2,3),scale(R2,4),one,D2]
assert positive(palette[0]) and positive(sub(scale(one,F(36,25)),D2))
for u,v in zip(palette,palette[1:]):
    assert positive(sub(v,u)) and positive(sub(scale(u,4),v))
sizes=Counter(palette.index(d(i,j)) for i,j in combinations(range(13),2))
assert sum(sizes.values())==78 and set(sizes)==set(range(9))-{2}

B,P,K,F0,Q,O=range(6)
assert {x for x in combinations(range(13),2) if d(*x)==D2}=={(B,F0),(P,Q),(K,O)}
assert d(B,Q)==d(P,F0)==one and low(B,P) and low(F0,Q) and low(P,K)
X,Y,W=9,6,10
measured={X:{B,P},Y:{F0,Q},W:{P,K}}
auxiliary={7,8,11,12}
assert set(measured)|auxiliary==set(range(6,13))
for i in range(6,13):
    assert all(atmost(i,j) for j in range(6))
    hits={j for j in range(6) if d(i,j)==one}
    if i in measured:assert hits==measured[i]
    if i<12:assert hits=={(i+3)%6,(i+4)%6}
    else:assert not hits
assert all(low(i,j) for i,j in combinations(range(6,13),2))
print("13 sites; pair counts in squared palette order:",[sizes[j] for j in range(9)])
print("measured X,Y,W and all six letter contacts: pass")
print("three induced diameters; both marked; four auxiliaries mutually low: pass")

anchors=set(range(6))|set(measured)
assert all(d(i,j) in palette for i in auxiliary for j in anchors)
# On a small arc at B=A0 through the origin, meet the line y=h*x again.
for t in range(50,74):
    h=F(1,t)-2
    x=(2+h)/(1+h+h*h)
    sites.append((scale(one,x),scale(one,h*x)))
    i=len(sites)-1
    assert all(low(i,j) for j in range(i))
    assert {j for j in anchors if d(i,j) in palette}=={B}
print("sites",len(sites),"anchors",len(anchors),"all-good",len(auxiliary))
bad=sum(d(i,j) not in palette for i in range(len(sites)) if i not in anchors for j in anchors)
assert bad==8*(len(sites)-13)
print("bad spokes",bad,"= 8(n-13)")
assert 36*(2*9**2-2-7)==5508
for g in range(10):
    for h in range(1,9):
        assert g*(g-1)>=2*h*g-h*(h+1)
print("pair capacity and integer tangent tests: pass")
