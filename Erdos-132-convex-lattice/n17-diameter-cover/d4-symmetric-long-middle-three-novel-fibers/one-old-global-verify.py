#!/usr/bin/env python3
# Bivariate dimension check: long symmetric, three shared novel, one old each and no reflection.
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
import sympy as S
lv,mv=S.symbols('l m')
p=lambda x:S.Poly(x,lv,mv,domain=S.ZZ)
l,m=p(lv),p(mv)
ZERO=p(0); ONE=p(1)
D=l*l-m*m
T=1-m*m
S1=l*l-1
h=2*(1-m)
L=(None,2*(D-m*S1-l*T),4*T,2*(D-m*S1+l*T),4*l*l*T,D)
W=(ONE,-l,l,-ONE)
U=(ONE,-m,-m,ONE)
def profiles():
    out=set()
    for oldslots in combinations(range(7),4):
        a,b=1,6
        L=[]
        for i in range(7):
            if i in oldslots:L.append(a);a+=1
            else:L.append(b);b+=1
        L.append(5)
        rows=[r for r in combinations(L,4) if sum(i>=6 for i in r)==3]
        for a,b in product(rows,repeat=2):
            if sum(x==y for x,y in zip(a,b))<2:out.add((a,b[::-1]))
    assert len(out)==52
    return sorted(out)
def row(arc,w,rad=0):
    C=[ZERO]*3
    B=ZERO
    for j,i in enumerate(arc):
        if i<6:B-=w[j]*L[i]
        else:C[i-6]+=w[j]
    if rad:
        B+=h*D
        if rad<6:B+=h*L[rad]
        else:C[rad-6]-=h
    return (C,B)
def co(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def rhs(X,Y,Z,A,B,C):
    a=co(Y,Z);b=co(Z,X);c=co(X,Y)
    return [x*A+y*B+z*C for x,y,z in zip(a,b,c)],dot(X,a)
def strip(f,ban):
    if not f:return f
    while 1:
        g=f.gcd(ban)
        if g.total_degree()==0:return f.primitive()[1]
        f=f.exquo(g)
def solve(ap,aq,r,s,branch):
    w,A=row(ap,W);x,B=row(aq,W)
    y,C=row(ap,U,r);z,E=row(aq,U,s)
    if branch:y,z=z,y;C,E=E,C
    N,Delta=rhs(w,x,y,A,B,C)
    if not Delta:return None
    K=D*Delta
    def val(j):return L[j]*Delta if j<6 else N[j-6]
    def xy(arc):
        a,b,c,d=map(val,arc)
        return a+d-b-c,a-d
    xp,yp=xy(ap);xq,yq=xy(aq)
    F=dot(z,N)-E*Delta
    Bx=D*l*l*T
    By=D*(1-m)**2*S1
    Bs=16*l*l*(1-m)**2*T*S1*K
    def norm(x,y,r):return Bx*x*x+By*y*y-Bs*r
    ban=l*m*D*T*S1*Delta
    gg=None
    for pp in (F,norm(xp,yp,val(r)),norm(xq,yq,val(s)),norm(xp-xq,yp-yq,K)):
        if not pp:continue
        pp=strip(pp,ban)
        gg=pp if gg is None else gg.gcd(pp)
        if gg.total_degree()==0:return gg
    return gg

def main():
    stats=Counter()
    for ap,aq in profiles():
        for r,s in product((1,2,3,4,6,7,8),repeat=2):
            for branch in (0,1):
                ans=solve(ap,aq,r,s,branch)
                # In these patterns both chart determinants are nonzero polynomials.
                assert ans is not None and ans.total_degree()==0,(ap,aq,r,s,branch,ans)
                stats[branch]+=1
    assert stats=={0:2548,1:2548}
    print('arc pairs',len(profiles()),'radial choices per pair',49)
    print('first and second charts',stats[0],stats[1])
    print('stripped common nonconstant factors',0)
if __name__=='__main__':main()
