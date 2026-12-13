"""Supplementary rational checks for the isolated-star fiber theorem.

Use coordinates (x, y/sqrt(3)), so oriented determinants and vertical
distances are in 1/sqrt(3) units. Differentiate each local endpoint
system independently, including its moving angle, then add six caps.
"""
from fractions import Fraction as F
from itertools import product

def dot(a,b):
    return a[0]*b[0]+a[1]*b[1]/3
def cross(a,b):
    return a[0]*b[1]-a[1]*b[0]

def endpoint(D,u,v,side):
    # The neighbor has negative or positive angle with the central row.
    s=F(side)
    E=(F(1),F(0))
    J=(F(1,2),3*s/2)
    Y=(F(1,2),s/2)
    assert dot(E,Y)==dot(J,Y)==F(1,2)
    # Rows are the beta vectors. Their lengths differentiate to
    # -D*u/2 and -D*v/2; their mutual inner product to -D*(u+v)/2.
    Ep=(-D*u/2,F(0))
    Jx=-D*(u+v)/2-dot(Ep,J)
    Jy=3*(-D*v/2-Jx*J[0])/J[1]
    Jp=(Jx,Jy)
    assert dot(Ep,J)+dot(E,Jp)==-D*(u+v)/2
    assert dot(J,Jp)==-D*v/2
    assert cross(J,Jp)==s*D*(u+v)/2
    a=-u*(1+D*dot(Y,Y))/2-dot(Ep,Y)
    b=-v*(1+D*dot(Y,Y))/2-dot(Jp,Y)
    Yp=(a,3*(b-a*J[0])/J[1])
    assert dot(E,Yp)==a and dot(J,Yp)==b
    return Y,Yp

def derivative(D,vec):
    area=perim=0
    for i,ui in enumerate(vec):
        u=F(ui)
        A,a=endpoint(D,u,F(vec[i-1]),-1)
        B,b=endpoint(D,u,F(vec[(i+1)%6]),1)
        assert B[0]==A[0] and B[1]-A[1]==1
        # The cap first variation is (D*u)*chord^3/12.
        area+=(cross(a,B)+cross(A,b))/2+D*u/36
        perim+=b[1]-a[1]
    assert area==(-F(1,2)+5*D/18)*sum(vec)
    assert perim==(-1+5*D/6)*sum(vec)

tests=0
for D in (F(0),F(1,10**12),F(3,7),F(1),F(13,5),F(3)):
    for vec in product((-1,0,1),repeat=6):
        derivative(D,vec)
        tests+=1
print("six-coordinate normalized area and perimeter first variations",tests)

# Outer-block bookkeeping by explicit gluing of polygon walks and bridges.
def insert(walk,q,pos):
    top=max(walk)
    return walk[:pos+1]+list(range(top+1,top+q))+walk[pos:]
tests=0
for pieces in product((2,3,6,8),repeat=5):
    for mode in range(4):
        walk=list(range(pieces[0]))
        for k in pieces[1:]:
            pos=(mode*(k+len(walk)//2))%len(walk)
            walk=insert(walk,k,pos)
        assert len(walk)-len(set(walk))==len(pieces)-1
        assert len(walk)==sum(pieces)
        assert all(a!=walk[i-1] for i,a in enumerate(walk))
        tests+=1
print("outer walks with repeated vertices",tests)

# Current center line distance is D/2 in the normalized constant star.
# The side length is D/sqrt(3); the center-to-junction distance is
# also D/sqrt(3), so the spoke length is (3-D)/sqrt(3).
last_area=last_length=0
for i in range(1,3000):
    D=F(i,1000)
    P=6*D # multiplied by sqrt(3)
    A=P*(D/2)/2
    assert 3-D>0 and P==6*D and A==3*D**2/2
    assert last_area<A and last_length<P
    last_area,last_length=A,P
print("strictly ordered exact constant stars",2999)
