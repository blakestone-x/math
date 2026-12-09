#!/usr/bin/env python3
"""Exact phase exclusion of two old nonunit incidences at a reflected AP4 crossing."""
from itertools import combinations
from sympy import QQ, Poly, Rational, Symbol
from sympy.polys.fields import field
K,t=field('t',QQ)
T=Symbol('T')
lo,hi=Rational(0),Rational(9,100)
c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
C,S=4*c**3-3*c,3*s-4*s**3
L=[4*s*s,16*s*s*c*c,4*S*S]
A=[(C,-S),(c,-s),(c,s),(C,S)]

def poly(f):
    return Poly(f.as_expr().subs(Symbol('t'),T),T,domain=QQ)

def sign_at(f,x,a,b):
    if not x.numer.rem(f):
        return 0
    assert x.denom.rem(f)
    N,D=poly(x.numer),poly(x.denom)
    assert N.count_roots(a,b)==D.count_roots(a,b)==0
    return 1 if N.eval(a)*D.eval(a)>0 else -1

def main():
    checked=0
    for i,j in combinations(range(4),2):
        for a,b in combinations(range(3),2):
            ci,si=A[i];cj,sj=A[j]
            if ci==cj:
                h=None
                G=(sj-si-L[b]+L[a]).numer
            else:
                h=(L[b]-L[a]-sj+si)/(2*(ci-cj))
                G=(h*h-2*h*ci+K(5)/4+si-L[a]).numer
            assert G
            rows=[]
            for f,_ in G.factor_list()[1]:
                if f==t.numer or not (L[2]-1).numer.rem(f):
                    continue
                P=poly(f)
                for (l,r),m in P.intervals(eps=Rational(1,10**14),inf=lo,sup=hi):
                    assert lo<=l<=r<=hi and m==1
                    if h is None:
                        # Same cosine means ci=c or C.  With 0<h<sqrt(3)/2,
                        # F_i>2+si-sqrt(3)*ci.  If this lower bound is >= L[a],
                        # the assigned old incidence is impossible.
                        D=2+si-L[a]
                        assert sign_at(f,D,l,r)==1
                        assert sign_at(f,D*D-3*ci*ci,l,r)>=0
                        why='same-cosine lower bound'
                    else:
                        assert sign_at(f,4*h*h-3,l,r)>=0
                        why='radius at least one'
                    rows.append(f'{f.degree()}: {why}')
                    checked+=1
            print(f'slots {i+1},{j+1}; labels {a+1},{b+1}: '+('; '.join(rows) or 'no phase'))
    assert checked==9
    print(f'{checked} exact phase roots excluded')
if __name__=='__main__':
    main()
