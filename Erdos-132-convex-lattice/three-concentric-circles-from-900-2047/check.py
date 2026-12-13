"""Independent three-shell stress: project onto XY rather than radial arc."""
from itertools import combinations, product
from collections import Counter
from fractions import Fraction as F

def sgn(x):return int(x>0)-int(x<0)
def side(a,b,r):
    # sign(a+b*sqrt(r)) without floating point.
    assert r>=0
    if r==0 or b==0:return sgn(a)
    if a==0 or sgn(a)==sgn(b):return sgn(b)
    return sgn(a)*sgn(a*a-b*b*r)

C=Counter()
for lo in (44,97):
    radii=[F(lo)+F(i,2) for i in range(7)]
    for (u,v),p in product(combinations(radii,2),radii):
        gap=v-u
        for q in range(12,81):
            z=F(q,12)
            if z<gap:continue
            w=(v*v-u*u)/(2*z)
            g=u*u-(w-z/2)**2
            h=p*p-w*w
            if g<0 or h<0:continue
            # X=(w-z/2,sqrt(g)), Y=(w+z/2,sqrt(g)), P=(w,±sqrt(h)).
            assert g==v*v-(w+z/2)**2
            r=g*h
            A=g+h+z*z/4
            n=0
            C["tuples"]+=1
            for b in ([0] if r==0 else [-2,2]):
                # squared distance A+b sqrt(r), equal to both targets.
                assert (A-z*z/4)**2>=b*b*r
                if side(A-36,b,r)<0 or side(A-2*lo**2,b,r)>0:continue
                C["moderate branches"]+=1
                # oriented area product det(P,X) det(P,Y)>0
                if side(w*w*(g+h)-h*z*z/4,b*w*w,r)<=0:continue
                n+=1
                assert z < F(31,20)*gap
                C["same side"]+=1
                if not r:C["repeated"]+=1
                if side(A-F(9,16)*lo**2,b,r)<=0:C["narrow"]+=1
            if n==2:C["two roots"]+=1
assert min(C[k] for k in ("same side","two roots","repeated","narrow"))>0
print(dict(sorted(C.items())))

# Direct acute-circle comparison from the actual angle, using convexity
# in d, and y>=r, |p-y|<=3, p/y<=1+3/r. Upper branch d=sqrt(2)r.
r=F(44)
s=F(6)/(2*r)+F(3,6)*(1+3/(2*r))
t2=(1+3/r+F(9,2)/r**2)**2/2
assert max(s*s,t2)<1-F(400,961)
# For a close pair on a shell of radius y, arc step >1. Directly test
# that the listed radial angular cutoffs exceed actual inverse lengths
# using the elementary lower sine bound instead of arcsin upper.
for d,L in [(F(93,20),F(5)),(F(31,10),F(7,2)),(F(6),F(7))]:
    assert d*d*F(47,44)<(L*(1-(L/(2*r))**2/6))**2
print("radial speed and sine guards PASS")
