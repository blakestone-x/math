"""Independent finite checks for active.md. No geometric enumeration assumed."""
from fractions import Fraction as Q
from itertools import product

def add(u,v):
    return (u[0]+v[0],u[1]+v[1])
def dot(u,v):
    return u[0]*v[0]+u[1]*v[1]
def angle(t):
    z = 1+t*t
    return ((1-t*t)/z,2*t/z)
def flip(z,h):
    # reflection in the angle bisector between (1,0) and h
    return (h[0]*z[0]+h[1]*z[1],h[1]*z[0]-h[0]*z[1])

n=0
for D in [Q(1000+i,1000) for i in (1,3,7,13,21,31,42,53,62)]:
    p=D*D-1
    T=(Q(1),Q(0))
    for a in range(2,59):
        P=angle(Q(a,100))
        if 2*D*D*(1-P[0])>=1:
            continue
        for b in range(1,a):
            H=angle(Q(b,100))
            for Z in [add(T,P),add(P,H)]:
                # Z is a ray, not a site. The small radial root of
                # |s Z/|Z|-D*T|=1 is strictly below p as f(p)<0.
                N=dot(Z,Z)
                assert 2*Z[0]>0 and 4*Z[0]*Z[0]>D*D*N
                Y=flip(Z,H)
                assert dot(Y,Y)==N
                t=2*D*dot(Y,P)
                # Every radial length in (0,p] fails PY=D
                assert t>0 and t*t>p*p*N
                n+=1
print("Rational reflected-ray tests (both kinds of extra):", n)
free=positive=short=0
for l in range(1,10):
    for a,b,s,t,x,y,u,v in product((0,1),repeat=8):
        # a,b unit flags; s,t seconds; x,y extras; u,v far targets
        if s>a or t>b:
            continue
        if l==1 and (x*t or y*s):
            continue
        E=2*l-s-t
        assert E>=2*(l-1)+2-a-b and E>=x+y
        free+=1
        # after ruling out loaded junctions
        if u+v>1 or x>u or y>v:
            continue
        if l==1 and (s*u or t*v):
            continue
        W=E-x-y
        assert W>=u+v
        if W==0:
            assert (l,a,b,s,t,x,y,u,v)==(1,1,1,1,1,0,0,0,0)
            short+=1
        positive+=1
print("Abstract list ledgers, initial / after loaded test / zero-W:", free,positive,short)
q=Q(312,1000)
sinmax=q-q**3/6+q**5/120
C=Q(836,1000)
cosmin=1-C**2/2+C**4/24-C**6/720
# B/sin x <1 via radical elimination whenever 4 sin y exceeds cos(x+y)
assert Q(1062,1000)**2*(1+16*sinmax**2-8*sinmax*cosmin)<1
# Same-end second via tan y lower control including positive fifth term
t=q+q**3/3+2*q**5/15
assert (1/t-Q(1732,1000))*(Q(1733,2000)-t/2)<1
print("Independent far-end scalar guards: PASS")
