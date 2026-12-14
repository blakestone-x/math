"""Exact arithmetic controls for 2948.  Python 3, no packages."""
from fractions import Fraction as Q
from itertools import combinations

assert __debug__

# Field elements (a,b) represent a+b*sqrt(3).
def sub(z, w):
    return z[0]-w[0], z[1]-w[1]

def sign(z):
    a,b = z
    if not a or not b or a*b>0:
        return (a+b>0)-(a+b<0)
    return ((a>0)-(a<0))*((a*a>3*b*b)-(a*a<3*b*b))

def dist2(p, q):
    (a,b),(c,d) = sub(p[0],q[0]),sub(p[1],q[1])
    return (a*a+3*b*b+c*c+3*d*d, 2*(a*b+c*d))

def square(z):
    a,b = z
    return a*a+3*b*b, 2*a*b

m = Q(1,20)
D = (Q(6,5), -m)
pts = [((0,0),(0,0)), ((m,0),(0,0)), ((m-1,0),(0,0))]
for t in (1,-1):
    pts += [((m/2,0),(0,t*m/2)),
            ((m/2-Q(4,5),0),(-t*Q(3,5), t*m/2))]
# Indices 0 pin, 1/3/5 Z, 2/4/6 R.
units, tops, mins = [], [], []
for a,b in combinations(range(7),2):
    h = dist2(pts[a],pts[b])
    assert sign(sub(h,(m*m,0))) >= 0
    if h==(m*m,0):
        mins.append((a,b))
    if h==(1,0):
        units.append((a,b))
    elif sign(sub(h,(1,0)))>0:
        assert h==square(D)
        tops.append((a,b))
assert tops==[(4,6)] and units==[(1,2),(3,4),(5,6)]
assert [b for a,b in mins if not a]==[1,3,5]
assert sign(sub(D,(1+m,0)))>0 and sign(sub((0,1),(D[0]+2*m,D[1])))>0
print("one-pin cut control: diameters",tops,"units",units,"contacts",mins)

for q in range(2,13):
    m = Q(1,100*q*q)
    L0 = [((m*(j+Q(k,2)),0),(0,m*k/2))
          for j in range(q) for k in range(q)]
    i = len(L0)
    L0 += [((1-m,0),(0,0)), ((-Q(1,10)-m,0),(0,0)), ((-m,0),(0,0))]
    h = 0
    for a,b in combinations(range(i+3),2):
        x,y = dist2(L0[a],L0[b])
        assert y==0 and x>=m*m
        if (a,b)==(i,i+1):
            assert x==Q(121,100)
        elif (a,b)==(i,i+2):
            assert x==1
        else:
            assert x<1
        h += (a<i and x==m*m)
    assert h==2*q*(q-1)+(q-1)**2+1
    assert (Q(11,10)+(i+1)*m)**2<3
print("lattice control: q=2..12, last contacts",h,"on",i,"pins")

assert Q(1932,1000)**2 > 2+Q(17321,10000)
assert Q(17321,10000)**2 > 3
pi = Q(22,7)  # upper
assert 1-Q(47,100)**2/2 > Q(8,9)
assert 4*Q(47,100)+Q(4,3)>pi
assert 1-Q(425,1000)**2/2 > Q(10,11)
assert Q(301,1000)**2 < Q(1,11)
assert Q(1414,1000)**2<2
assert 4*Q(425,1000)+(2+2*Q(1414,1000))*Q(301,1000)>pi
assert Q(34641,20000)**2<3
d0 = Q(106731,100000)
assert 1+Q(34641,20000*13)+Q(1,169)>d0**2
assert 1-1/d0>Q(1,16)
assert pi/3-Q(1,4)<Q(4,5)
assert 1-Q(4,5)**2/2 > Q(5,8)
for n in (21,22):
    assert 10*(n+1)+6>n*(n-1)//2
print("scale, angles, ten-rank pair budgets: pass")

cases = 0
for r,lim in enumerate((4,2,1)):
    for t1,t2 in [(4,4),(4,5),(4,6),(5,5)][:lim]:
        A = t1+t2
        for j in range(1,A-4+1):
            for i in range(j):
                for u in range(j-i):
                    assert A<=10 and i+u<=5 and 2*i<=A
                    assert 21-(A+u)>=6
                    if i>=4:
                        assert A>=9
                    Dbar = Q(11,10) if i>=4 else Q(9,8)
                    assert (Dbar+(i+1)*(Dbar-1))**2<3
                    assert -5+u+i<=0
                    cases += 1
print("retained upper-table (r,t1,t2,j,i,u) rows checked:",cases)
