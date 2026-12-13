"""Supplementary tests. The cubic line examples need not be graph pairs."""
from math import isqrt

import sympy as S
from geometry import F,k,p,u,d,e,h,z


def line_examples():
    # Exact line identities illustrate why a residual line must be allowed.
    # Each row gives d,e,h,D,2*b,2*c for the line (k,p,u)=(-z+b,z,z+c).
    rows=[
        (0,0,-16,41,11,3),(0,0,-16,-119,11,-21),
        (0,0,-2,0,4,0),(0,0,-2,-8,4,-4),(0,0,0,1,3,-1),(0,0,2,0,2,0),
        (1,0,-12,31,9,2),(1,0,-12,-125,9,-16),(1,0,-4,3,5,0),
        (1,0,-4,-25,5,-6),(1,0,-2,0,4,-1),(1,0,-2,-4,4,-3)]
    for d0,e0,h0,D,a,b in rows:
        sub={d:d0,e:e0,h:h0,k:-z+S.Rational(a,2),p:z,u:z+S.Rational(b,2)}
        assert S.expand(F.subs(sub))==9*D
        K,J,N=2*sub[k],2*sub[p],2*sub[u]
        G=K*K-2*J*J+N*N+2*(a-b)*J-a*a-b*b
        assert S.expand(G)==0
    print("Verified",len(rows),"residual lines including",sum(row[3]!=0 for row in rows),
          "at nonzero cubic shifts.")


def graph_score(arms):
    vertices=[(-1,0)]+[(i,j) for i,a in enumerate(arms) for j in range(1,a+1)]
    transmissions=[sum(abs(x-y) if i==j else x+y for j,y in vertices) for i,x in vertices]
    return sum(abs(t-u) for i,t in enumerate(transmissions) for u in transmissions[:i])


def compare(n,i):
    m,e0=divmod(n,2)
    def cutoff(radicand4):
        return 2*((isqrt(radicand4)+1-e0)//2)+e0
    K=2*i+e0
    J=cutoff(4*n-3-e0)
    a,b=(cutoff(4*n-8+(K+j)**2) for j in (-1,1))
    d0,N=(b-a)//2,(b+a)//2
    h0=3*n+(5*K-3*K*K)//2+6*N-8*J
    sub={d:d0,e:e0,h:h0,k:S.Rational(K,2),p:S.Rational(J,2),u:S.Rational(N,2)}
    D=F.xreplace(sub)/9
    B=graph_score((1,1,(n-3)//2,(n-2)//2))
    T=graph_score((1,m-1-i,m-1+e0+i))
    assert T-B==D
    return T,B,D


if __name__=="__main__":
    assert __debug__
    line_examples()
    for n,i in ((27,4),(86,7)):
        for j in (i-1,i,i+1):
            T,B,D=compare(n,j)
            assert (j==i)==(D==0)
            print("n i score(T) score(B) D",n,j,T,B,D)
