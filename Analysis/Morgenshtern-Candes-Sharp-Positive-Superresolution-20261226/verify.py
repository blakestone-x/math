"""Small exact and numerical challenges to sharp.tex and edge.tex. Python 3.11+."""
from fractions import Fraction as F
from math import ceil, comb, cos, exp, fsum, log, pi, sin
from cmath import exp as cexp

for s in range(1, 23):
    for j in range(s+1):
        z = sum((-1)**i * comb(s,i) * i**j for i in range(s+1))
        fac = 1
        for i in range(1,s+1):
            fac *= -i
        assert z == (fac if s==j else 0)
print("Exact binomial cancellation and signed leading moments through order 22")

count = 0
for r in range(1,7):
    for kap in (F(187,100),F(5,4),F(2),F(7,2)):
        k=ceil((kap+4)*r)+16
        for f in {ceil(16*kap*r/(kap-1)),8*(k+1),8*(k+1)+r,4093}:
            if f<16*kap*r/(kap-1):
                continue
            for n in (2*f+1,3*f-1,7*f+1,113*f+5):
                for H in {f,f+1,n//2,n//2+1,n-1,n}:
                    step=ceil(F(n,H))
                    D=0 if f<8*(k+1) else ceil((k+F(1,4))*n/f)
                    if D:
                        assert k+F(1,4)<=F(D*f,n)<k+F(3,4)
                        assert F(D,n)<F(1,8)
                        assert F(D-2*r*step,n)>max(F(kap*r,f),F(2,H))
                        assert 2*(D+r*step)<n//2
                        b=cos(2*pi*D*f/n)
                        w=cexp(-2j*pi*f*D/n)
                        assert b<1e-11 and abs(1-2*b*w+w*w)<1e-11
                    j=next(i for i in range(ceil(F(H,8)),H//4+1)
                           if F(i*D,n)%1<=F(1,6) or F(i*D,n)%1>=F(5,6))
                    assert F(1,8)<=F(j*step,n)<=F(1,2)
                    count+=1
print(count, "parameter tuples with rational grid separation and high-mode checks")

for m in (32,128,512,2048,8192):
    a=ceil(2*log(m))
    alpha=1-1/a
    h=m+alpha
    t=2/(2*m+1)
    def amp(u):
        return exp(fsum(log(2*sin(pi*(i+u)/h)) for i in range(m))-alpha*log(h))
    v,w=(amp((1+alpha+sign*h*t)/2) for sign in (-1,1))
    assert abs(v-w)<1e-7 and 0.01<v<100
    print("m=%4d  a=%2d  symmetric rescaled products %.7f %.7f"%(m,a,v,w))
print("The endpoint products use floating point. These checks are not the proofs.")
