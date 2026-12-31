from fractions import Fraction as F
from math import isqrt

def sqrt_rat(x):
    n,d=isqrt(x.numerator),isqrt(x.denominator)
    assert n*n==x.numerator and d*d==x.denominator
    return F(n,d)

total=eq=fkg=0
for a in range(1,18):
    for b in range(1,20-a-1):
        for c in range(1,20-a-b):
            e=20-a-b-c
            if e<=0:
                continue
            p=[F(x,20) for x in (a,b,c,e)]
            m=p[0]+p[1]-p[2]-p[3]
            n=p[0]-p[1]+p[2]-p[3]
            z=p[0]-p[1]-p[2]+p[3]
            beta=F(a+2, b+3)
            A,D,C,E=beta*(1-m*m),beta*(z-m*n),beta*(n-m*z),beta*(m-n*z)
            alpha,delta=C/A,D/A
            u,v=alpha+delta,alpha-delta
            Lp,Lm=1-u*u,1-v*v
            tt=(4*E/A+sqrt_rat((4*E/A)**2+4*Lp*Lm))/(2*Lp)
            mm=(tt-1)/(tt+1)
            assert (mm,alpha+delta*mm,delta+alpha*mm,A/(1-mm*mm))==(m,n,z,beta)
            # Triangle-star products recover q ratios and beta, without irrational square roots:
            s12,s13,s23,s14=(beta*p[0]*p[1],beta*p[0]*p[2],beta*p[1]*p[2],beta*p[0]*p[3])
            q1sq=s12*s13/s23
            ratios=[F(1),s12/q1sq,s13/q1sq,s14/q1sq]
            rr=sum(ratios)
            assert [r/rr for r in ratios]==p and q1sq*rr**2==beta
            total+=1
            if m==n:
                eq+=1
                mm=C/(A-D); bb=A/(1-mm*mm); cc=1-(A-D)/bb
                assert (mm,bb,cc)==(m,beta,z)
                if z>=m*m:
                    fkg+=1
                    B=beta*(1-z*z); r=C/B; d=1-4*r*r; zz=4*A/B-2
                    x=(zz-sqrt_rat(zz**2-4*d))/2
                    assert ((1-x)/(1+x),2*r/(1+x),B*(1+x)**2/(4*x))==(z,m,beta)
print(f"EXACT rational four-slope and triangle-star cases: {total} PASS")
print(f"EXACT equal-mean one-actuator cases: {eq} PASS")
print(f"EXACT FKG three-probe cases: {fkg} PASS")
