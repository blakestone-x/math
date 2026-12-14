"""Rational margins and finite pin rosters for 2956. Run with assertions on."""
from fractions import Fraction as Q
from itertools import combinations, product

assert __debug__
lo,hi = Q(157,50), Q(22,7)   # lower and upper bounds for pi
def cosine_lower(x):
    assert 0<x<1
    return 1-x*x/2+x**4/24-x**6/720
def chord_lower(deg):
    assert 0<deg<180
    x = Q(deg)*lo/360
    assert 0<x<lo/2
    return 2*(x-x**3/6+x**5/120-x**7/5040)

for r,D,tau,psi,C in [
        (7,Q("1.194"),Q(".4058"),Q(".578"),Q("4.898")),
        (8,Q("1.143"),Q(".3555"),Q(".5055"),Q(6))]:
    assert cosine_lower(tau)>(D+1)/(2*D)
    assert cosine_lower(psi)>1/D
    assert C*C<=4*((r-2)//2)*((r-1)//2)
    assert C*tau+2*psi>hi
    m = D-1
    assert m<Q(1,5) and D*D<D+1 and (D+m)**2<3
    assert (r-3)*Q(21,20)*m<1
    print("r",r,"endpoint",D,"turn margin",C*tau+2*psi-hi)

assert hi**2<10 and (7-Q(1,7))**2<48
assert (2+Q(1,7)+Q(2,3))**2<8
def H(r):
    return (r+Q(2,3))**2-10
assert Q("1.73")**2<3
assert 60<Q(".73")*H(9)
assert 10*(Q(10,2)+2)<Q(".73")*H(10)
assert Q(".73")*2*(10+Q(2,3))>5
assert Q("10.5")*6<H(9) and 2*(9+Q(2,3))>Q("10.5")
assert 1+10/H(9)<Q("1.143")
x = Q(1,5)
def c(t):
    return Q(1,10)-Q(59,400)*t-Q(21,40)*t**2-Q(441,1600)*t**3
assert c(x)>0
# Both expanded sides have degree at most four.
for j in range(5):
    t = Q(j,5)
    assert (1+21*t/20)**2*(1-t*t/4)-(1+t)**2==t*c(t)
print("large-order and radial margins: pass")

D7,D8=Q("1.194"),Q("1.143")
assert (D7+2*(D7-1))**2<3 and (D7+3*Q(".17"))**2<3
assert Q(".17")>Q(".11")>6*hi/180
assert D7+3*(D7-1)<chord_lower(126)
assert 1+3*(D7-1)<chord_lower(108)
assert (D8+4*(D8-1))**2<3 and (D8+5*Q(".11"))**2<3
for steps,angle in [(3,104),(4,119),(5,137)]:
    assert D8+steps*(D8-1)<chord_lower(angle)
assert 104+119+137==360 and 2*119+104<360 and 120+3*6>137
print("normal-cap and degree-lift margins: pass")

# r=7. Guests per pin in 0..3; adjacent pins not both at 3.
for i in range(4):
    pairs=list(combinations(range(i),2))
    maximum=[-1]*(len(pairs)+1)
    for mask in range(1<<len(pairs)):
        E=[e for j,e in enumerate(pairs) if (mask>>j)&1]
        for w in product(range(4),repeat=i):
            if all(w[a]+w[b]<=5 for a,b in E):
                maximum[len(E)]=max(maximum[len(E)],len(E)+sum(w))
    assert max(maximum)<=(10 if i==3 else 3*i)
    print("r 7, pins",i,"local maxima by edges",*maximum)

# r=8. Every graph through four vertices is covered by small
# components unless a component is an induced four-path.
paths=0
for i in range(5):
    pairs=list(combinations(range(i),2))
    for mask in range(1<<len(pairs)):
        E=[e for j,e in enumerate(pairs) if (mask>>j)&1]
        d=[[0 if a==b else 100 for b in range(i)] for a in range(i)]
        for a,b in E:
            d[a][b]=d[b][a]=1
        for x in range(i):
            for a,b in product(range(i),repeat=2):
                d[a][b]=min(d[a][b],d[a][x]+d[x][b])
        if any(2<d[a][b]<100 for a,b in pairs):
            assert i==4 and len(E)==3
            assert sorted(sum(a in e for e in E) for a in range(4))==[1,1,2,2]
            paths+=1
assert paths==12
residual=[w for w in product(range(4),repeat=4)
          if all(sum(w[j:j+2])<=5 for j in range(3))
          and all(sum(w[j:j+3])<=7 for j in range(2))
          and sum(w)+3>12]
assert residual==[(3,2,2,3)]
print("r 8, labeled path graphs",paths,"critical weights",residual)
