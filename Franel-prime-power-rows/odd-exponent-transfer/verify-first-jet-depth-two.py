#!/usr/bin/env python3
"""Direct literal binomial block checks, no harmonic-moment code."""
from math import factorial

def row(n, M):
    x = 1
    out = []
    for i in range(n + 1):
        out.append(x % M)
        x = x * (n-i) // (i+1)
    return out

def logs(x, p, h):
    # log <x> = log(x^(p-1))/(p-1).
    # Compute higher precision before integer division of log denominators.
    M = p**h
    T = p**(h+4)
    y = (pow(x, p-1, T)-1) % T
    val = 0
    for j in range(1,2*h+5):
        u, vp = j,1
        while u%p==0:
            u//=p
            vp*=p
        assert T//vp>=M
        val += (-1)**(j+1)*(pow(y,j,T)//vp)*pow(u,-1,M)
    return val*pow(p-1,-1,M)%M

def moment_series(row_, p, h, shift):
    M=p**h
    L=[(logs(x,p,h+4)+shift)%(p**(h+4)) for x in row_]
    # Degrees >= 2h have j-v_p(j!) >= h for p>=5.
    C=[]
    for j in range(2*h):
        u=factorial(j); v=1
        while u%p==0: u//=p; v*=p
        T=M*v
        c=sum((-1)**i*pow(x,j,T) for i,x in enumerate(L))%T
        assert c%v==0
        C.append((c//v)*pow(u,-1,M)%M)
    return C

def run():
    count=coeff=0
    for p, qmax in [(5,4),(7,3),(11,2),(13,2)]:
        for q in range(1,qmax+1):
            P=p**q; U=P//p; h=3*q; M=p**h; T=p**(h+8)
            for a in range(1,p):
                x=row(a*P-1,T); y=row(a*U-1,T)
                R=pow(2,a*(P-U),T)
                for b in range(a):
                    new=x[b*P:(b+1)*P]; old=y[b*U:(b+1)*U]
                    def alt(l):
                        t=1
                        for j,v in enumerate(l):
                            t=t*(v if j%2==0 else pow(v,-1,M))%M
                        return t
                    assert pow(alt(new)*pow(alt(old)*R,-1,M)%M,p-1,M)==1,(p,q,a,b)
                    count+=1
                    if q==2:
                        right=moment_series(old,p,h,logs(R,p,h+4))
                        left=moment_series(new,p,h,0)
                        assert left==right,(p,a,b,left,right)
                        coeff+=len(right)
    print("literal aligned first-jet checks:", count)
    print("depth-two literal Taylor coefficients:", coeff)
if __name__=="__main__":
    run()
