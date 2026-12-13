"""Exact diagnostics, standard library Python. This is not an enumeration over real radii."""
from fractions import Fraction as F
from itertools import product, combinations
from math import factorial, comb
from collections import Counter

# 3.14159 < pi < 3.14160. Monotone endpoints and alternating Taylor bounds.
def rad(d):
    return F(d*314159,18000000),F(d*314160,18000000)
def trig(x,a,n):
    return sum((-1)**j*x**(a+2*j)/factorial(a+2*j) for j in range(n+1))
def sl(d): return trig(rad(d)[0],1,3)
def su(d): return trig(rad(d)[1],1,4)
def cl(d): return trig(rad(d)[1],0,3)
assert sl(49)>F(3,4) and rad(9)[1]<F(1,6)
assert F(1,3)*F(314159,100000)>1 and 4<7
assert trig(F(3,4),1,3)>F(2,3)
assert 4*rad(98)[1]<8
assert sl(20)>F(1,3) and sl(18)>F(1,4)
assert su(14)<F(1,4) and su(15)**2<F(1,12)
assert F(1,2)/su(36)>F(85,100) and F(1,2)/sl(36)<F(86,100)
assert 1+8*su(36)**2<4
assert 1+8*su(18)**2<(2*cl(36))**2
assert 1+F(186,100)*F(86,100)<(2*cl(36))**2
assert 2*su(36)<F(6,5)
assert (F(185,100)*cl(36))>F(14,10)
assert 2*F(185,100)*sl(18)>1
assert 16*su(18)**2<1+4*F(85,100)*F(185,100)*sl(18)**2
assert F(185,100)*cl(22)*sl(36)>1
assert 2*sl(15)*2>1 and 16*su(15)**2<5-F(2*1733,1000)
assert F(1733,1000)**2>3
print("scalar sector, pentagon, and hexagon margins PASS")

def gap(i,j,n):
    return min((i-j)%n,(j-i)%n)

# Extra-site reductions in the sector split; integer angles, independent of
# whether the particular pair of angular thresholds comes from actual radii.
runs=0
for theta in range(60,99):
    for beta in range(theta+1,181):
        old={0,beta}
        X={(2*beta)%360,(-beta)%360}-old
        T={w for w in range(360) if w not in X|old and
           all(gap(w,a,360)<=theta for a in old)}
        I={w for w in T if beta-theta<=w<=theta}
        J={w for w in T if 360-theta<=w<=beta+theta}
        assert I|J==T
        assert all(gap(x,y,360)>theta for x in I for y in J)
        if X:
            P=(2*beta)%360
            left={x for x in I if gap(P,x,360)<=theta or gap(P,x,360)==beta}
            assert all(x==3*beta-360 or x<=2*beta+theta-360 for x in left)
        runs+=1
print("diameter brackets:",runs)

# Check integer budgets and hypotheses in each use of the slots.
runs=0
for a,b,c in product(range(1,13),range(1,7),range(1,11)):
    n=a+b+c
    if n<19: continue
    runs+=1
    if b<=5:
        assert c>=2
        j=3 if b<=4 else 4
        assert j*(n+1)>2*a+2*c-3+comb(b,2)+2*j*b
        if b<=4:
            assert 2*(n+1)>a+c-1+comb(b,2)+4*b
            if b<=3:
                assert (a+c)//2+comb(b,2)+2*b<=n
                assert 2*(n+1)>a+2*c-3+comb(b,2)+4*b
                if b<=2:
                    assert a+c//2+comb(b,2)+2*b<=n
                else:
                    assert (c+1)//2>=3 or (a==12 and c==4)
        if b==5:
            assert 2*(n+1)-(a+c-1)-10>=17
            assert 3*(n+1)-(2*a+2*c-3)-10>=25
            if a<=10:
                assert 3*(n+1)>a+3*a+10+2*c-3
            assert 3*a<3*(n+1)-(2*a+2*c-3)-8 or a>=9
    if b==6:
        assert 4*(n+1)>5*a+2*c-2+12
        assert 3*a<3*(n+1)-(2*a+2*c-2)-12 or a>=8
print("finite population ledger:",runs)

# Unit-inner five-gaps stress on every half-cycle multiple below. The
# antipodal secondary step is omitted. The real proof does not use a grid.
def weak(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(n+1):
            for r in weak(n-i,k-1):
                yield (i,)+r
types=Counter()
for r in (6,10,15,20,30,60):
    # r ticks = 60 degrees
    for D in weak(r,5):
        labels={r+d for d in D}
        sums=[x+y for x,y in zip(D,D[1:]+D[:1])]
        labels.update(2*r+t for t in sums if t<r)
        if len(labels)<=3:
            if len(set(D))==1:
                types["pentagon"]+=1
            else:
                assert max(D)==r
                types["five-of-six"]+=1
        elif r in sums:
            assert sum(x>0 for x in D)==2 and sums.count(r)==1
            types["one excluded antipode"]+=1
        else:
            types["many labels"]+=1
print("inner offset tuples:",sum(types.values()),sorted(types.items()))

# Missing hexagon bracket coverage. In degree units the two attributed
# radii give v=2cos(15), and 3 distinct short mixed angles 15,45,75.
reps=0
for multiple,angle,minimum in ((72,18,9),(60,15,7)):
    sites=sorted({(i+sgn*angle)%360 for i in range(0,360,multiple) for sgn in (-1,1)})
    for k in range(minimum,len(sites)+1):
        for A in combinations(sites,k):
            gaps={gap(i,j,360) for i,j in combinations(A,2)}
            assert 2*angle in gaps and multiple-2*angle in gaps
            # Mark the two different inset neighboring pairs directly.
            assert any((i-angle)%360 in A and (i+angle)%360 in A for i in range(0,360,multiple))
            assert any((i+angle)%360 in A and (i+multiple-angle)%360 in A for i in range(0,360,multiple))
            if multiple==60:
                for missing in range(0,360,60):
                    B=set(range(0,360,60))-{missing}
                    assert {15,45,75}<={gap(x,y,360) for x in A for y in B}
            reps+=1
print("two-class neighbor tests:",reps)

# v=2cos15. v^2=2+sqrt(3), 2v cos 15/45/75 = v^2,1+sqrt(3),1 respectively.
# Check these via Q(sqrt(3)) multiplication of sine-squared/cosine-squared.
def mul(x,y):
    a,b=x
    c,d=y
    return (a*c+3*b*d,a*d+b*c)
v2=(2,1)
tests=(((2,1),v2, (1,0)),((2,0),(1,1),(2,0)),((2,-1),(1,0),v2))
for fourcos2,twovcos,dist in tests:
    assert mul(fourcos2,v2)==mul(twovcos,twovcos)
    assert (3-twovcos[0],1-twovcos[1])==dist
print("exact 15/45/75 mixed squares: 1,2,2+sqrt(3)")
print("PASS")

