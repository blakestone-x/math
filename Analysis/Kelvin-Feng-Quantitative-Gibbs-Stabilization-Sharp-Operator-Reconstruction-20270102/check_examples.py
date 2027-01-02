#!/usr/bin/env python3
"""Exact finite diagnostics. General statements are proved in paper.tex."""
from fractions import Fraction as F
from itertools import product

def main():
    rare=rankone=highdim=trace=0
    for n in range(2,18):
        m=F(1,n); pi=[1-m,m/2,m/2]
        for den in range(1,31):
            for a in range(den+1):
                for b in range(den-a+1):
                    nu=[F(a,den),F(b,den),F(den-a-b,den)]
                    ne=[nu[0],(nu[1]+nu[2])/2,(nu[1]+nu[2])/2]
                    tv=lambda z:sum(abs(i-j) for i,j in zip(z,pi))/2
                    diff=tv(nu)-tv(ne)
                    assert 0<=diff<=m/2
                    if nu==[F(0),F(1),F(0)]: assert diff==m/2
                    rare+=1
    for a in range(1,30):
        for b in range(a+1,31):
            u=F(a,b); c=(1-u*u)/(1+u*u); s=2*u/(1+u*u); d=s*s
            assert c*c+d==1
            for t in range(1,21):
                z=(1-d)**t
                A=c*c-z; D=d; C=c*s
                assert A+D==1-z and A*D-C*C==-z*d
                p=lambda x:x*x-(1-z)*x-z*d
                assert p(s)<=0 and p(1-z)<=0
                rankone+=1
    for m in range(1,8):
        X=list(product((-1,1),repeat=m)); Y=list(product(range(m),(-1,1))); r=F(2,3)
        B=[[F(1+r*s*x[i],2*m) for i,s in Y] for x in X]
        assert all(sum(row)==1 for row in B)
        assert all(sum(B[j][k] for j in range(len(X)))/len(X)==F(1,2*m) for k in range(len(Y)))
        for j,x in enumerate(X):
            assert sum(abs(v-F(1,2*m)) for v in B[j])/2==r/2
            for k,x2 in enumerate(X):
                K=sum(B[j][i]*B[k][i] for i in range(2*m))*F(2*m,len(X))
                rhs=F(1,len(X))*(1+r*r*sum(a*b for a,b in zip(x,x2))/m)
                assert K==rhs
                highdim+=1
    for den in range(2,24):
        for i in range(1,den+1):
            rho=F(i,den)
            for j in range(i+1):
                d=F(j,den)
                for t in range(1,12):
                    L=rho**(2*t)-(rho-d)**(2*t)
                    assert d**(2*t)<=L<=2*t*rho**(2*t-1)*d
                    trace+=1
    assert (rare,rankone,highdim,trace)==(87280,8700,21844,28314)
    print("PASS:",rare,"rare-block starts;",rankone,"rank-one time identities;",
          highdim,"high-dimensional entries;",trace,"scalar trace-power cases.")

if __name__=="__main__":
    main()

