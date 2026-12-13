"""Exact diagnostics. No third-party packages, floating-point tests or random sampling."""
from fractions import Fraction as Q
from itertools import product
from math import isqrt


# Coordinate (X,Y) denotes the physical point (X,sqrt(3)*Y).
def sub(a,b):
    return a[0]-b[0], a[1]-b[1]


def det(a,b):
    return a[0]*b[1]-a[1]*b[0]


def norm2(a):
    return a[0]**2+3*a[1]**2


def intersect(i,j,k,S,D):
    # Subtract the squared-distance-minus-offset functions, without contact lengths.
    def row(b):
        u,v=sub(S[b],S[i])
        return 2*u,6*v,norm2(S[b])-norm2(S[i])+D[i]-D[b]
    a,b,c=row(j)
    d,e,f=row(k)
    return (c*e-b*f)/(a*e-b*d),(a*f-c*d)/(a*e-b*d)


def signed_length(A,B,n):
    # sqrt(3)*length of A->B with prescribed right normal n
    u,v=sub(B,A)
    assert n[0]*u+3*n[1]*v==0 and norm2(n)==1
    return 3*(n[0]*v-n[1]*u)


def cap_shoelace(path):
    # sqrt(3)*(area - circular turn/2) at a 60 or 120 degree arc
    # using the straight chord and the circular segment.
    return 3*sum(det(a,b) for a,b in zip(path,path[1:]+path[:1]))/2-Q(3,4)


H=Q(1,2)
S={'i':(Q(0),Q(0)),'j':(Q(1),Q(0)),'k':(Q(2),Q(0)),
   'l':(-H,H),'a':(H,H),'b':(3*H,H)}
T=[(Q(-1),Q(0)),(H,-H),(3*H,-H)]
for X,pair in zip(T,['li','ij','jk']):
    for v in pair:
        assert norm2(sub(X,S[v]))==1
total=physical=nonnegative=0
for ix,iy in product(range(-24,31),repeat=2):
    x,y=Q(ix,20),Q(iy,20)
    D={v:Q(1) for v in S}
    D.update(a=1+2*x,b=1+2*y)
    L,P,U,R=(intersect(*tri,S,D) for tri in ['ila','ija','jab','jbk'])
    pi=[T[0],T[1],P,L]
    pj=[T[1],T[2],R,U,P]
    rows=[]
    for face,order,points in [('i','laj',pi),('j','iabk',pj)]:
        rows.append([signed_length(A,B,sub(S[w],S[face]))
                     for A,B,w in zip(points[1:],points[2:]+points[:1],
                                      order[::-1])][::-1])
    assert rows==[[2-2*x,1+2*x,2-2*x],[2-2*x,1+2*x-2*y,1+2*y-2*x,2-2*y]]
    a,b=cap_shoelace(pi),cap_shoelace(pj)
    assert a==Q(5,4)-x-x*x and b==Q(3,2)-x-y-(x-y)**2
    assert a-b+H==(y-x+H)**2+x*(1-x)
    if x==Q(1,5) and y==Q(1,10):
        assert (L,P,U,R)==((-Q(1,5),Q(4,15)),(H,Q(1,30)),
                           (Q(11,10),Q(7,30)),(3*H,Q(1,10)))
        print("diagram signed contact rows (sqrt(3) units):",
              [[str(r) for r in row] for row in rows])
    total+=1
    if min(sum(rows,[]))>0:
        physical+=1
        if x>=0:
            assert a-b+H>0
            nonnegative+=1

print("two-face literal intersections / positive lengths / also x>=0:",
      total,physical,nonnegative)


def atanbounds(q,m=20):
    # m even: partial sum ends with a negative term
    assert m%2==0
    a=sum(Q((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(m))
    return a,a+Q(1,(2*m+1)*q**(2*m+1))


L,U=atanbounds(5)
l,u=atanbounds(239)
sqrt_low=Q(isqrt(3*10**48),10**24)
sqrt_high=sqrt_low+Q(1,10**24)
pi_lo,pi_hi=16*L-4*u,16*U-4*l
assert pi_lo/6-1/(2*sqrt_low)>Q(2349,10000)
assert pi_hi/6-1/(2*sqrt_high)<Q(2350,10000)
for z in (pi_lo*sqrt_low/6,pi_hi*sqrt_high/6):
    # z = sqrt(3)*pi/6. All comparisons below are affine in z.
    c=z-H
    A=lambda d,t:(6-d-t)*z+Q(d+2*t,4)
    A11,A21,A31,A22,A32=(A(d,t) for d,t in [(1,1),(2,1),(3,1),(2,2),(3,2)])
    assert A11-A22>c and A22>A32
    assert A21-A31>c and A31-A32==c
    assert A31-Q(3,2)>c
    vals=[6*z,A11,A21,(9+12*z)/7]
    assert min(a-b for a,b in zip(vals,vals[1:]))>c
    D2=2*vals[-1]/3
    assert 1<D2<9
    for v in range(1,300):
        D=Q(v,100)
        center=3*D**2/2
        petals=2*z+Q(5,4)-(D-1)/2-((D-1)/2)**2
        assert center+6*petals==9+12*z
        assert center-petals==Q(7,4)*(D**2-D2)

types=[(d,t) for d in range(1,6) for t in range(1,d+1) if d+t<=5]
assert types==[(1,1),(2,1),(2,2),(3,1),(3,2),(4,1)]
print("six exposed types and affine comparisons at both endpoints: pass")
print("flower formulas at both endpoints, D=0.01,...,2.99: pass")
