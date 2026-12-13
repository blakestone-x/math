"""Independent tangent-half-angle audit of the annular three-contact debit.
No import from the submitted verifier; closed, overlapping boundary nodes.
"""
from math import isqrt
from fractions import Fraction as Q
from itertools import product

def partition(a,b,w):
    return [(i,min(i+w,b)) for i in range(a,b,w)]

S=1<<28
def down(u):
    assert 0<=u<=1
    return isqrt(S*S*u.numerator//u.denominator)

def gap2(r,d):
    return min(Q(d*d,4*(r+867)**2),Q(d*d-750000,4*r*(r+867)))

def packing():
    for r,d,t in [(1280,1500,10),(1410,1680,10),(1300,1700,9)]:
        p,q=[Q(down(gap2(r,L)),S) for L in (1000,d)]
        G=36*(p+p**3/6)+2*t*(q+q**3/6)
        assert G>Q(88,7)
    for r,R in partition(1060,3250,6):
        p,q=[gap2(R,L) for L in (1000,1300)]
        assert p+q<1
        lhs=down(p)*down(1-q)+down(q)*down(1-p)
        assert lhs*r>500*S*S
    print('packing: 3 +',len(partition(1060,3250,6)),'boxes')

def lower_angle(y,x,t):
    """tan^2(theta/2) for the outward angle with radii x,y, edge t."""
    return ((x+t-y)*(x+t+y),(y-x+t)*(y+x-t))

def compare(u,v,k,l):
    """Prove (largest - smallest)<arccos(k/l) using tan difference."""
    a,b=u
    p,q=v
    assert min(a,b,p,q)>0 and abs(k)<l
    if p*b<=q*a:
        return
    # (sqrt(p/q)-sqrt(a/b))^2 < (l-k)/(l+k)*(1+sqrt(ap/bq))^2
    X=(p*b+a*q)*(l+k)-(l-k)*(b*q+a*p)
    assert X<0 or X**2 < 16*l*l*a*b*p*q

def openings():
    num=0
    for r0,d0,d1,k,l,c in ((1060,1000,1500,-9,50,867),(1280,1500,1680,-1,25,867),
          (1410,1680,1733,0,1,867),(1280,1500,1932,-1,4,867),(1060,1300,1619,31,100,600)):
        for (r,R),(h,H) in product(partition(r0,3250,7),partition(0,867,7)):
            u=lower_angle(R+c,R+h,1000)
            for z,t in product((h,H),(d0,d1)):
                compare(u,lower_angle(r,r+z,t),k,l)
            num+=1
    print('opening:',num,'boxes,',4*num,'tangent inequalities')

def from_O(y,z,t):
    return ((t-y+z)*(t+y-z),(y+z-t)*(y+z+t))

def oscillation():
    count=interior=0
    for r0,d1 in ((1060,1619),(1280,1932)):
        for (r,R),(d,D),h in product(partition(r0,3250,13),partition(1300,d1,13),(600,867)):
            high=[from_O(r+h,z,D) for z in (r,r+867)]
            s=(r+h)**2-D**2
            if r*r<=s<=(r+867)**2:
                # tangent half maximum at the right triangle
                w=down(Q(s,(r+h)**2))
                high.append((S-w,S+w))
                interior+=1
            a=gap2(R,1000)
            for z,v in product((R,R+867),high):
                compare(from_O(R+h,z,d),v,a.denominator-2*a.numerator,a.denominator)
            count+=1
    print('oscillation:',count,'boxes,',interior,'interior stationary candidates')

def cyclic():
    # Direct max-plus enumeration of legal outdegree words, not geometry
    for n in range(18,47):
        for first in range(4):
            M={first:first}
            for _ in range(n-1):
                M={x:max(y+x for a,y in M.items() if a!=3 or x==1) for x in range(4)
                   if 3 not in M or len(M)>1 or x==1}
            assert max(y for a,y in M.items() if a!=3 or first==1)<=2*n
    print('cyclic: 29 lengths with boundary wrap, all four initial states')

packing()
openings()
oscillation()
cyclic()
