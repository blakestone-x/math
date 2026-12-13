"""Full patch force ledger in Q(sqrt(3)), plus one symbolic coefficient for pi*sqrt(3)/6."""
from fractions import Fraction as F
from collections import Counter,defaultdict
from itertools import product

class R:
    __slots__=('a','b')
    def __init__(self,a=0,b=0):
        self.a,self.b=F(a),F(b)
    def __eq__(self,x):
        x=embed(x)
        return self.a==x.a and self.b==x.b
    def __neg__(self):
        return R(-self.a,-self.b)
    def __add__(self,x):
        x=embed(x)
        return R(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __sub__(self,x):
        return self+(-x)
    def __rsub__(self,x):
        return x+(-self)
    def __mul__(self,x):
        x=embed(x)
        return R(self.a*x.a+3*self.b*x.b,self.a*x.b+self.b*x.a)
    __rmul__=__mul__
    def __hash__(self):
        return hash((self.a,self.b)) if self.b else hash(self.a)
    def __repr__(self):
        return f"({self.a}+{self.b}*sqrt(3))"

def embed(x):
    if isinstance(x,R):return x
    return R(x)

H=F(1,2)
s=R(0,1)
q3=R(0,F(1,3))
dirn=[(1,0),(s*H,H),(H,s*H),(0,1),(-H,s*H),(-s*H,H),
      (-1,0),(-s*H,-H),(-H,-s*H),(0,-1),(H,-s*H),(s*H,-H)]
def D(k):
    return dirn[k%12]
def add(P,Q):
    return (P[0]+Q[0],P[1]+Q[1])
def sub(P,Q):
    return (P[0]-Q[0],P[1]-Q[1])
def mult(a,P):
    return a*P[0],a*P[1]
def cross(P,Q):
    return P[0]*Q[1]-P[1]*Q[0]
def dot(P,Q):
    return P[0]*Q[0]+P[1]*Q[1]
def turn(P):
    return (-P[1],P[0])
def unit(P):
    # Every straight edge has one of the listed lengths, times sqrt(3).
    for length in (F(1,3),F(2,3),F(4,9),F(5,9),F(2,9),F(1)):
        if dot(P,P)==3*length*length:
            return mult(q3*(1/length),P)
    raise AssertionError(P)

class Map:
    def __init__(self):
        self.lines=Counter()
        self.forces=defaultdict(set)
        self.arcs=0
        self.areas=Counter()
    def cell(self,V,arcs):
        # Arc marked by index of initial point, center and angle in 30-degree units.
        b=R()
        z=F(0)
        for k,(P,Q) in enumerate(zip(V,V[1:]+V[:1])):
            b+=s*H*cross(P,Q)
            if k in arcs:
                M,m=arcs[k]
                U,W=sub(P,M),sub(Q,M)
                assert dot(U,U)==dot(W,W)==1 and (dot(U,W),cross(U,W))==D(m)
                a=turn(U)
                c=mult(-1,turn(W))
                b-=s*H*cross(U,W)
                z+=m*H
                self.arcs+=1
            else:
                self.lines[P,Q]+=1
                a=unit(sub(Q,P))
                c=mult(-1,a)
            self.forces[P].add(a)
            self.forces[Q].add(c)
        assert b.b==0
        self.areas[(z,b.a)]+=1
    def verify(self):
        n=sum(self.areas.values())
        assert len(self.forces)==2*(n-1)
        for P,Q in self.lines:
            assert self.lines[Q,P]==self.lines[P,Q]==1
        assert len(self.lines)//2+self.arcs==3*(n-1)
        for vecs in self.forces.values():
            assert len(vecs)==3
            assert all(dot(u,u)==1 for u in vecs)
            assert sum(u for u,v in vecs)==sum(v for u,v in vecs)==0
        return len(self.forces)

def four():
    t=Map()
    L0,L1=(-H,-s*H),(-H,s*H)
    R0,R1=(3*H,-s*H),(3*H,s*H)
    U,W=(H,q3*H),(H,-q3*H)
    t.cell([U,R1,L1],{1:((H,s*H),6)})
    t.cell([W,L0,R0],{1:((H,-s*H),6)})
    t.cell([L0,W,U,L1],{3:((0,0),4)})
    t.cell([R0,R1,U,W],{0:((1,0),4)})
    assert t.areas==Counter({(3,1):2,(2,F(5,4)):2})
    return t.verify()

def chain(n):
    t=Map()
    for i in range(n):
        P=(i*(2*s+1),0)
        tips=({0} if i+1<n else set())|({3} if i>0 else set())
        def p(k,d=s):
            return add(P,mult(d,D(2*k)))
        def inner(k):
            return p(k,4*q3*F(1,3))
        def cap(k,sign):
            return add(p(k),mult(sign,D(2*k+3)))
        def join(k):
            return p(k,2*q3)
        t.cell([inner(j) for j in range(6)],{})
        for j in range(6):
            k=(j+1)%6
            w=[inner(j)]+([join(j),cap(j,1)] if j in tips else [p(j)])
            arc={len(w)-1:(add(P,D(2*j+1)),
                            2 if {j,k}&tips else 4)}
            w+=([cap(k,-1),join(k)] if k in tips else [p(k)])+[inner(k)]
            t.cell(w,arc)
        for j in tips:
            C=p(j)
            w=[join(j),cap(j,-1),add(C,D(2*j-2)),add(C,D(2*j+2)),cap(j,1)]
            t.cell(w,{1:(C,1),3:(C,1)})
    assert t.areas==Counter({(0,F(8,3)):n,(1,F(7,4)):2*(n-1),
                             (1,F(47,36)):4*(n-1),(2,F(19,18)):2*n+4})
    return t.verify()

def support():
    # New variables: positive slacks v=1-x, w=2x-1-y.
    # This computes the unscaled support loss in the exact trapezoid lower bound.
    n=0
    for u,v,z in product(range(4),range(4),[F(9,10),F(1)]):
        x=1-u
        y=2*x-1-v
        T=x+H
        trap=4*T*(T-y)-(T*T-y*y)
        B=z+3*H-x-y-(x-y)**2
        assert trap-B-(z-F(1,4))==F(5,2)-2*z+v*(3+2*u+2*v)
        n+=1
    return n

print("quadratic coefficient witnesses:",support())
print("four-cell junctions:",four())
print("chains of 2..25 flowers, total exact force-balanced junctions:",
      sum(chain(n) for n in range(2,26)))
