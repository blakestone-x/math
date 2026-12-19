"""Certify the five-jump moment inverse. Standard Python, no external packages."""
from fractions import Fraction as F
from pathlib import Path
from itertools import permutations
from math import factorial
if not __debug__:
    raise RuntimeError('Run with assertions enabled.')

S=10**32
def ceil(n,d):
    return -((-n)//d)
class I:
    def __init__(self,l,h):
        assert type(l)==type(h)==int and l<=h
        self.l,self.h=l,h
    def __neg__(self):
        return I(-self.h,-self.l)
    def __add__(self,t):
        t=box(t)
        return I(self.l+t.l,self.h+t.h)
    __radd__=__add__
    def __sub__(self,t):return self+(-box(t))
    def __rsub__(self,t):return -self+t
    def __mul__(self,t):
        t=box(t)
        p=(self.l*t.l,self.l*t.h,self.h*t.l,self.h*t.h)
        return I(min(p)//S,ceil(max(p),S))
    __rmul__=__mul__
    def __truediv__(self,t):
        t=box(t)
        assert t.h*t.l>0
        return self*I(S*S//t.h,ceil(S*S,t.l))
    def __rtruediv__(self,t):return box(t)/self
    def norm(self):return max(abs(self.l),abs(self.h))

def box(x):
    if isinstance(x,I):return x
    x=F(x)
    return I(x.numerator*S//x.denominator,ceil(x.numerator*S,x.denominator))

def pm(x):
    h=box(x).h
    return I(-h,h)

def fermi(x):
    assert x.norm()<=32*S
    y=x/32
    term=p=box(1)
    for n in range(1,33):
        term=term*y/n
        p+=term
    p+=pm(F(2,factorial(33)))
    assert p.l>0
    for _ in range(5):p=p*p
    return 1/(1+p)

root=Path(__file__).resolve().with_name('root.txt')
if not root.exists():root=root.parent.parent/'2026-12-19-local'/'root.txt'
v,a,b,d,e,A,B,C,D,L,z,t=[box(x)+pm('1e-19') for x in root.read_text().split()]
hHB=(C-v*(1-2*L))/(-L-D)
hAC=-A/B
hBA=(A-C)/(D-B)
positions=(hHB,(d-v)/(box('0.5')-e),hAC,(v-a)/(b-1),z,(a-d)/(e-b),hBA,t)
assert all(p.h+S//10<q.l for p,q in zip(positions,positions[1:]))

def jacobian(rad,der=False):
    columns=[]
    for i,j in enumerate((0,2,4,6,7)):
        x=positions[j]+pm(rad[i] if isinstance(rad,list) else rad)
        slopes=[box('0.5'),b,e,box(1)]
        vals=[fermi(y+u*x) for y,u in zip((v,a,d,v),slopes)]
        def outgoing(H,Pa,Pb,K):
            zero=box(0)
            if j==0:return zero,Pb-H,H-Pb
            if j==2:return Pa-K,zero,zero
            if j==6:return Pa-Pb,Pb-Pa,zero
            s=1 if j==4 else -1
            return s*(Pa-K),s*(Pb-H),s*(K-Pb)
        p,q,w=outgoing(*vals)
        if der:
            P,Q,U=outgoing(*[-u*f*(1-f) for u,f in zip(slopes,vals)])
            columns.append((P,p+x*P,Q,q+x*Q,w+(2*v+x)*U))
        else:columns.append((p,x*p,q,x*q,(2*v+x)*w))
    return list(zip(*columns))

def det(J):
    n=len(J)
    value=box(0)
    for p in permutations(range(n)):
        term=box(1)
        for i,j in enumerate(p):
            term*=J[i][j]
            if sum(a>j for a in p[:i])%2:term=-term
        value+=term
    return value

def inverse(J):
    delta=det(J)
    assert box('-5.80049e-12').h<delta.l<=delta.h<box('-5.80048e-12').l
    def cofactor(i,j):
        return (-1)**(i+j)*det([r[:j]+r[j+1:] for r in J[:i]+J[i+1:]])
    return [[cofactor(j,i)/delta for j in range(5)]for i in range(5)]

def norm(J):return max(sum(x.norm() for x in row)for row in J)
if __name__=='__main__':
    J=jacobian(0)
    M=inverse(J)
    print('determinant between -5.80049e-12 and -5.80048e-12')
    print('inverse max row sum (rounded upper bound)',norm(M)/S)
    assert norm(M)<22830*S
    W=[4200,1500,270,500,23000]
    assert all(sum(x.norm() for x in row)<w*S for row,w in zip(M,W))
    r=F('5e-6')
    R=[r*w for w in W]
    spacing=[R[0],0,R[1],0,R[2],0,R[3],R[4]]
    intervals=[p+pm(r0) for p,r0 in zip(positions,spacing)]
    assert all(p.h+S//20<q.l for p,q in zip(intervals,intervals[1:]))
    H=jacobian(R,True)
    U=[[sum(x*y for x,y in zip(row,col))*W[j]**2/W[i]*box(r)
        for j,col in enumerate(zip(*H))] for i,row in enumerate(M)]
    assert norm(U)<2*S//5
    print('weighted derivative variation (rounded upper bound)',norm(U)/S)
    print('certified normalized radius',float(r),'continuous perturbation tolerance',float(4*r/5))
