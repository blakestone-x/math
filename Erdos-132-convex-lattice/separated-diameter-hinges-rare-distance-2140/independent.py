"""Independent diagnostics for the simultaneous accounts. Pure standard library."""
from fractions import Fraction as F
from itertools import product
from math import comb
# Uniform margins taken at rational outer bounds.
D=F(209,200); p=F(93,1000); m=F(52,1000); d=F(95,100)
R3=F(1732,1000)
assert R3**2<3 and F(14142,10000)**2<2
assert (8+2*F(14142,10000))**2*(D*D-1)>D*D*F(22,7)**2
assert D*D-1<p<1-d*d and 4*(D-1)**2<3*m*m
# m<=w implies sigma/m>root(3)/2; s+m>root(3)
assert R3-m>D and R3/2+(R3-m)/2>1
assert R3-m>F(1733,2000) and F(1733,1000)**2>3
assert d*d+(d-m)**2+d*(d-m)>D*D
assert 3*(d-m)**2>D*D and 4-D*D>D*D
# T: exceptional tilt and ordinary-turn test
y=F(896,1000)
assert y*y-y+p<0 and 8*p<1
assert (1+y)/(2*D)>F(7,8)
u=F(551,1000)
assert u-u**3/6>D/2
assert F(113,100)/(2*D)>F(54,100)
assert 1-(u+F(27,1000))**2/2>F(83,100)
assert 1+2*y*F(54,100)*F(83,100)>F(18,10)
assert (D+1)*(1+1/y)-F(18,10)<F(254,100)
assert (D+1)/(2*D)>F(97,100)
assert 2*97**2>137**2 and y*R3>F(155,100)
assert F(55,100)*F(97,100)+F(155,100)*F(137,100)>F(265,100)
assert F(7,4)>F(11,7)
# R: radial alternative x^2 > sigma/2; contradiction from angle.
assert 2*F(113,100)**2-(1+D)>F(1,2)
assert F(695,1000)**2/2>(1+D)**2*(D-1)
print('exact scale, contact and angle margins: PASS')
# Separations, choices of left/right (including across the seam).
cases=0
for h in range(4,16):
    byz=[0]*(h+1)
    for mask in range(1<<h):
        js=[j for j in range(h) if mask>>j &1]
        if len(js)<2 or any((j+1)%h in js for j in js): continue
        byz[len(js)]+=1
        for signs in product((-1,0),repeat=len(js)):
            assert len({(j+s)%h for j,s in zip(js,signs)})==len(js)
            cases+=1
    for z in range(2,h//2+1):
        assert byz[z]==h*comb(h-z,z)//(h-z)
print('cyclic hinge layouts with reflected choices',cases)
# Witness geometry on the ring. A B-type neighbor uses its only mixed
# edge centrally, forcing its two outer m-neighbors to be B also.
survivors=0
for ring in product('B012',repeat=6):
    if any(x=='B' and (ring[j-1]!='B' or ring[(j+1)%6]!='B')
           for j,x in enumerate(ring)):continue
    if any(ring[j]!='0' and ring[j+3]!='0' for j in range(3)):continue
    assert 'B' not in ring
    assert sum(1 if x=='0' else 2 for x in ring)<=9
    survivors+=1
print('all labelled degree-six words',4**6,'admissible by both necessary tests',survivors)
# Occupied-jump singleton and repeated endpoint cases with arbitrary arms.
arms=0
for l,r in product(range(1,6),repeat=2):
    ends=((0,0),(0,l-1),(1,0),(1,r-1))
    for bits in product(range(2),repeat=4):
        paid=set(e for e,b in zip(ends,bits) if b)
        assert len(paid)>=2-(4-sum(bits))
        arms+=1
print('opposite strip local arm supports',arms)
# Aggregate ledger: i2 cancels after charging min(i2,J_B) mixed edges;
# a,b cancel. For z<=40, enumerate EVERY r,ell,i0,i1 satisfying (3);
# include all possible internal d-pairs of the degree-one deleted class.
checks=0;worst=[-100,-100]
for z in range(2,41):
    for on in (0,1):
        for r in range(z-1 if on else 1):
            for ell in range(z-r-1):
                free=z-r-ell-2
                for i0 in range(free//2+1):
                    for i1 in range(free-2*i0+1):
                        U=min(i1//2,free-2*i0-i1)
                        checks+=U+1
                        # one less loss per deleted-deleted edge
                        assert 2*(i0+i1)-(i1-U)<=free
                        reserved=(z-r)+(z+1+i0+i1) if on else 2*z
                        excess=4*i0+2*i1-reserved
                        assert excess<= -4-2*ell-on*(1+r)
                        worst[on]=max(excess,worst[on])
print('deletion / reserve states',checks,'worst excess off,on',worst)
# Independently enumerate family vertices via traversal offsets for t=h+1.
examples=0
for h in range(5,50,2):
    for z in range(2,h//2+1):
        lengths=[4,2]*z+[2]*(h-2*z)
        H=sum(lengths)+h
        assert H%2
        out=set();j=0
        for l in lengths:
            j+=1
            out.update(range(j,j+l));j+=l
        inner=[i for i in range(H) if (i+1)%H in out and (i-1)%H in out][:h+1]
        assert len(inner)==h+1
        n=len(out)+H+len(inner)
        nd=sum((j+1)%H in out for j in out)
        n1=2*len(out)+sum((j+3)%H in out for j in out)
        n2=2*len(out)+sum((j+i)%H in out for j in inner for i in (1,-1))
        assert (nd,n1,n2)==(h+2*z,n+z-1,n+1)
        examples+=1
print('separated odd-h path-forest rank ledgers',examples)
