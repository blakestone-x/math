"""Lower integral for hard contacts in the eight-transition certificate.

Run python3 -B speed.py with optional path to the 2026-12-19-local data.
The number of subdivisions affects tightness only. Every finite heap covers
the full feasible set. All decisions use integers and fractions.
"""
import heapq
from math import isqrt
from fractions import Fraction as F
from endpoints import verify,folder
if not __debug__:raise RuntimeError('Enable assertions')
S=10**8
Z=10**12

def pi_bounds():
    def atan(x):
        a=sum(F((-1)**i,(2*i+1)*x**(2*i+1)) for i in range(16))
        return a,a+F(1,33*x**33)
    a,b=atan(5)
    c,d=atan(239)
    return 16*a-4*d,16*b-4*c

def cells(n):
    lo,hi=pi_bounds()
    # cos(t) at t = i*3.14159265358979/n. Account for the pi offset
    # and Taylor remainder before conversion to the integer grid.
    pi=F("3.14159265358979")
    assert lo>pi and hi-pi<F(1,10**14)
    last=0
    for i in range(1,n+1):
        t=pi*i/n
        term=c=F(1)
        for j in range(1,15):
            term*=-t*t/((2*j)*(2*j-1))
            c+=term
        assert abs(term*t*t/(29*30))<F(1,10**16)
        error=F(1,10**13)
        lower=max(0,((1-c-error)*S)//2)
        upper=min(S,-((-(1-c+error)*S)//2))
        yield last,upper
        last=lower

def low(box,l,r,g):
    p,P,q,Q,u,U=box
    a,b,d,e,f=g
    # h,aa,m,bb are upper bounds for the four diagonal deficits
    # of the two block products at scale S^2.
    h=(S-l)*P
    m=(S-l)*Q
    aa=S*S-(S-r)*(S-Q)-u*S
    bb=S*S-(S-r)*(S-P)-u*S
    if min(aa,bb)<0:return 10**80
    # j,k are lower bounds for the squared off-diagonal products at S^4.
    j=max(0,isqrt(l*(S-Q))-isqrt((S-p)*U)-1,
          isqrt((S-P)*u)-isqrt(r*(S-q))-1)**2*(S-r)*S
    k=max(0,isqrt(l*(S-P))-isqrt((S-q)*U)-1,
          isqrt((S-Q)*u)-isqrt(r*(S-p))-1)**2*(S-r)*S
    delta=min(h*aa-j,m*bb-k)
    if delta<0:return 10**80
    s=2*(isqrt(delta)+1)
    return ((a*p+b*q)*(S-r)+e*j//(h+aa+s)+f*k//(m+bb+s))//S+d*u

def cost(l,r,g,cut):
    heap=[(0,(0,S,0,S,0,S))]
    for _ in range(cut):
        val,box=heapq.heappop(heap)
        x,X,y,Y,u,U=box
        # Choose the widest weighted uncertainty. This choice is heuristic.
        dif=((X-x)*(S-l),(Y-y)*(S-l),5*S*(U-u))
        i=2*dif.index(max(dif))
        lo,hi=box[i:i+2]
        mid=(lo+hi)//2
        if mid==lo:return val
        for a,b in ((lo,mid),(mid,hi)):
            child=box[:i]+(a,b)+box[i+2:]
            heapq.heappush(heap,(low(child,l,r,g),child))
    return heap[0][0]

def run(n,cut,g):
    vals=[cost(l,r,g,cut) for l,r in cells(n)]
    assert all(0<=v<=S*Z for v in vals)
    bound=pi_bounds()[0]*sum(vals)/(n*S*Z)
    print('angular cells',n,'subdivisions per cell',cut,'lower bound (rounded)',float(bound),flush=True)
    return bound

if __name__=='__main__':
    z,t=verify(folder())
    b=run(200,9000,z)+run(100,1000,t)
    print('Combined lower (rounded)',float(b))
    assert b>F('0.01168')
    assert b/F('0.37038077406154')>F('0.03153')
    print('Certified liminf D*(P0-P) > 0.01168')
    print('Certified liminf D*(1-P/P0) > 0.03153')
