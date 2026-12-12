"""Opposing junctions with a missing mark. Exact intervals in units 2^(-40)."""
from math import isqrt
from collections import Counter
S=2**40
class I:
    def __init__(self,l,h=None):
        self.l=l
        self.h=l if h is None else h
    def __add__(a,b):
        if type(b)==int:b=I(b*S)
        return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if type(b)==int:b=I(b*S)
        p=a.l*b.l,a.h*b.h,a.l*b.h,a.h*b.l
        return I(min(p)//S,-(-max(p)//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if type(b)==int:b=I(b*S)
        assert b.l>0
        return a*I(S*S//b.h,-(-S*S//b.l))
    def __lt__(a,b):return a.h<b.l
    def __repr__(a):return str((a.l/S,a.h/S))
def root(a):return I(isqrt(max(0,a.l)*S),isqrt(max(0,a.h)*S)+1)
def sq(a):
    b=a*a
    return I(max(b.l,0),b.h)

from itertools import product

def check(s,c,u,k,half):
    # D²=1+p, BQ=q, BQ is the longer of the two legs.
    p=u*k*s*c
    q2=1-u*(1-k)*s*c
    if q2.h<S//4:return 'short leg'
    q=root(I(max(S//4,q2.l),q2.h))
    low=root(1-p/4)
    K=low/(1+low)
    if not half and (k*(1+K)).l>S:return 'leg gap'
    L=(1-k)/(1+q)
    A=(c-u*s)/(2*q)
    B=(s-u*c)/(2*q)
    if max(A.l,B.l)>S or min(A.h,B.h)<-S:return 'angle'
    if half:
        cosine=root(1-sq(A))*root(1-sq(B))-A*B
        if cosine<u*(1+K/2):return 'leg gap'
    def mc(a,b):
        return root((1+root(1-sq(a))*root(1-sq(b))-a*b)/2)
    M=mc(c/2,A)
    N=mc(s/2,B)
    if M.l<=0 or N.l<=0:return
    G=(1-L*sq(c))/(4*M*q)
    T=(1-L*sq(s))/(4*N*q)
    sg=u*s*G
    sd=u*c*T
    E=8*u*G*T*(root(1-sq(sg))*root(1-sq(sd))-sg*sd)-L*(3-q-4*(sq(sg)+sq(sd)))
    if E<k*K:return 'junction gap'

def run(half):
    counts=Counter()
    def visit(box,depth):
        test=check(*box,*([I(S)] if half else []),half)
        if test:
            counts[test]+=1
            return
        assert depth>0, box
        children=[]
        for v in box:
            mid=(v.l+v.h)//2
            children.append((I(v.l,mid),I(mid,v.h)))
        for row in product(*children):visit(row,depth-1)
    visit([I(0,S)]*(3 if half else 4),7)
    print('marks, leaves, reasons:',int(half),sum(counts.values()),sorted(counts.items()))

for half in (True,False):run(half)
