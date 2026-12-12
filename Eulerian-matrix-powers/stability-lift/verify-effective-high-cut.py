from fractions import Fraction as F
from math import factorial

def A_bound(N,k):
    # Relative error bound on A(N,k)/k**N, where N is large.
    if k==1:return F(0)
    x=(N+1)*F(k-1,k)**N
    if x>F(1,2):raise ValueError((N,k,"leading term too weak"))
    return 2*x

def factors(j):return [(i+1)*(j-i+1) for i in range(j+1)]
def Cj(j):
    ms=factors(j);M=max(ms)
    return sum(F(1,(j-i+1)**i) for i,m in enumerate(ms) if m==M)

def edge(n,s):
    a=s+1;m=2*s;q=F(a,a+1);r=F(1,8);R=4*a+4
    c=q**s;d=F(1,a);b=q*c*d
    mid=(c+d)/(2*b)
    if not r<mid<R: raise ArithmeticError('quadratic minimum outside annulus')
    C=Cj(m); MM=max(factors(m)); ctotal=F(0)
    for j in range(4*a):
        norms=factors(j);Mj=max(norms)
        factor=(F(Mj,MM)*q**(j-m))**n * max(r**(j-m),F(R)**(j-m))/C
        if m<=j<=m+2:
            bound=F(0)
            for i,v in enumerate(norms):
                weight=F(1,(j-i+1)**i)
                if v==Mj:
                    e1=A_bound(n,i+1);e2=A_bound(n-i,j-i+1)
                    bound+=weight*(e1+e2+e1*e2)
                else:
                    bound+=weight*F(v,Mj)**n
        else:
            bound=sum(F(1,(j-i+1)**i)*F(v,Mj)**n for i,v in enumerate(norms))
        ctotal+=factor*bound
    J=4*a; fac=F(max(factors(J)),MM)*q**(J-m)
    rat=2*R*F(2*a,2*a+1)**n
    if rat>=1: raise ArithmeticError('geometric far tail does not converge')
    ctotal+=(J+1)*R**(J-m)*fac**n/(C*(1-rat))
    low=min(1-(c+d)*r-b*r*r,b*R*R-(c+d)*R-1,(c+d)**2/(4*b)-1)
    return ctotal,low


def ceil(x):return -((-x.numerator)//x.denominator)

def main():
    n0=1024
    expected=[1,1,1,1,1,2,228,7249,86489,544872]
    for s,want in enumerate(expected):
        bound,margin=edge(n0,s)
        if margin<=0 or 3*bound>=2*margin:
            raise ArithmeticError((s,"insufficient Rouché and sign margin"))
        value=ceil(10**6*bound/margin)
        if value!=want:raise ArithmeticError((s,value,want))
        print("group",s,"relative upper bound in millionths",value,
              "ranks",2*s+1,2*s+2)
    # The last annulus has |w|<44. Its log modulus minus n/11
    # is strictly larger than n*(1/10 - 1/200 - 1/11) - log 44.
    comparison=n0*(F(1,10)-F(1,200)-F(1,11))
    if comparison<=4 or sum(F(4**k,factorial(k)) for k in range(7))<=44:
        raise ArithmeticError("upper-cut log margin")
    # At I=85/8 the first saddle residual is positive since H<11
    # and log 11<3. At I=11 it is negative since H>1.
    if n0*(F(8,85)-F(1,11))<=3 or sum(F(3**k,factorial(k)) for k in range(4))<=11:
        raise ArithmeticError("I-saddle cut margin")
    H_lo=11*(1-F(10,n0))
    if H_lo<=F(21,2):
        raise ArithmeticError("H-saddle cut margin")
    print("uniform n >=",n0,"cut v=n/11","high roots",20,"I/H integer floors",10,10)

    m=20; J=40; M=max(factors(m)); C=Cj(m)
    lo,hi=F(1095169,10**6),F(1095170,10**6)
    t=F(1,11)
    partial=sum(t**k/factorial(k) for k in range(9))
    if not (lo<partial and partial+t**9/(factorial(9)*(1-t))<hi):
        raise ArithmeticError("exponential bracket")
    # Retain just the balanced term i=h=10 as a coefficient lower bound.
    lower = C*(1-A_bound(n0,11)-A_bound(n0-10,11))
    cut_error=F(0)
    for j in range(J):
        if j==m:continue
        prod=factors(j); Mj=max(prod)
        b=F(Mj,M)*(hi**(m-j) if j<m else lo**(m-j))
        if b>=1:raise ArithmeticError(("not monotone at upper cut",j))
        U=sum(F(1,(j-i+1)**i)*F(z,Mj)**n0 for i,z in enumerate(prod))
        cut_error+=b**n0*U
    seed=F(max(factors(J)),M)*lo**(m-J)
    step=F(22,21)/lo
    if seed>=1 or step>=1 or 2*step**n0>=1:
        raise ArithmeticError("cut geometric tail")
    cut_error+=(J+1)*seed**n0/(1-2*step**n0)
    if not 0<cut_error<lower:
        raise ArithmeticError("the c20 monomial is not dominant")
    print("cut dominance in millionths",ceil(10**6*cut_error/lower))


if __name__=="__main__":main()
