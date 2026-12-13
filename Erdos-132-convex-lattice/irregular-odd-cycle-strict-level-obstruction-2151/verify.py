#!/usr/bin/env python3
"""Exact outward-rounded binary intervals. All guards are necessary conditions."""
from math import isqrt
from collections import Counter

S = 1 << 52

def ceildiv(n, d):
    return -((-n)//d)

class I:
    def __init__(self, l, h):
        assert l <= h
        self.l,self.h=l,h
    def __add__(self,o):
        o=iv(o)
        return I(self.l+o.l,self.h+o.h)
    __radd__=__add__
    def __neg__(self):
        return I(-self.h,-self.l)
    def __sub__(self,o):
        return self+(-o)
    def __rsub__(self,o):
        return o+(-self)
    def __mul__(self,o):
        o=iv(o)
        a,b,c,d=self.l,self.h,o.l,o.h
        v=a*c,a*d,b*c,b*d
        return I(min(v)//S,ceildiv(max(v),S))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=iv(o)
        if o.l<=0: raise Refine
        return self*I(S*S//o.h, ceildiv(S*S,o.l))
    def __rtruediv__(self,o):
        return iv(o)/self
    def nz(self):
        return self.h<0 or self.l>0
    def bisect(self):
        m=(self.l+self.h)//2
        assert self.l<m<self.h
        return I(self.l,m),I(m,self.h)
class Refine(Exception):pass
def iv(x):
    if isinstance(x,I):return x
    assert type(x)==int
    return I(x*S,x*S)
def rt(x):
    if x.h<0: raise Refine
    return I(isqrt(S*max(x.l,0)),1+isqrt(S*x.h))

def exclude(a,q):
    X=rt(1-a)
    Y=rt(1-a*q*q)
    C=X*Y-a*q
    inv=1-8*a*q*C
    if (3249*inv-2500).h<0: return 'scale'
    D=1/rt(inv)
    M=8*D*D*C/(D*X+rt(1-D*D*a))
    E=a*q*M
    ce=D-X*E
    U=2*Y*ce-a*M*(1-2*a*q*q)
    cf=(1-2*a*q*q)*ce+2*a*q*Y*E
    e0=(E*E/(1+ce)+M*Y)/D
    rho=1/D-a*e0
    if rho.h<=0:return 'gap'
    R=1+2*(1+rho)*q*C
    if (1-a*R*R).h<0:return 'gamma domain'
    Q=rt(1-a*R*R)
    cg=X*Q+a*R
    K=rt((1+cg)/2)
    V=2*(1+rho)*C*(1+(1+rho)*q*C)/((X*R+Q)*K)
    r=q*V

    same=not (r-1).nz()
    space=(1000*a*(2+q+r)*(2+q+r)-618).l<=0
    if not (same or space):return 'angle budget'

    # Case C: the unit continuation at gamma requires (9).
    if space:
        Rz=r+2*C/V
        if (1-a*Rz*Rz).h>=0:
            Qz=rt(1-a*Rz*Rz)
            Xz=rt((1+K*Qz+a*r*Rz)/2)
            z=(K*Rz-r*Qz)/(2*Xz)
            W=Xz*cg-2*a*z*r*K+(z*cg+2*Xz*r*K)*a*q*U/(1+cf)
            Cdef=a*(e0-4*D*z*z/(D+1))-z*U*W/(2*D*C)
            if not Cdef.nz():return None

    # Case B requires (5); case A requires r=1.
    midpoint=8*D*C*C/(D+1)-C*q*U*U/(1+cf)-(Y+X*q)*U
    if not same and midpoint.nz():return 'midpoint'

    # Only B permits an endpoint, (10). A and B allow a single, (11).
    A=Y*(1-2*a)-2*a*q*X
    B=q*(1-2*a)+2*Y*X
    T=e0-4*D*q*q/(D+1)
    if space and not midpoint.nz():
        Mg=8*D*D*C/(D*K+rt(1-D*D*a*r*r))
        W=A+B*a*a*r*q*Mg/(1+D-K*a*q*Mg)
        end=T-r*q*Mg*W/(2*D*C)
        if not end.nz():return None
    Rf=D*(r+2*rho*C/V)
    if (1-a*Rf*Rf).h<0:return 'single domain'
    Qf=rt(1-a*Rf*Rf)
    L=K*Rf-r*Qf
    W=A+B*a*L/(1+K*Qf+a*r*Rf)
    single=a*T-L*W/(2*D*C)
    if single.nz():return 'lambda contact'
    return None

def main():
    leaves=Counter()
    todo=[(I(0,ceildiv(147*S,1000)),I(0,S),0)]
    depth=0
    while todo:
        a,q,d=todo.pop()
        depth=max(depth,d)
        try: why=exclude(a,q)
        except Refine: why=None
        if why:
            leaves[why]+=1
            continue
        if d>=38:raise AssertionError(('unresolved box',a.l,a.h,q.l,q.h))
        if d%2==0:
            todo.extend((b,q,d+1) for b in a.bisect())
        else:
            todo.extend((a,r,d+1) for r in q.bisect())
    print('Terminal boxes:',sum(leaves.values()),'maximum depth:',depth)
    for name in sorted(leaves):print(name,leaves[name])

if __name__=='__main__':main()
