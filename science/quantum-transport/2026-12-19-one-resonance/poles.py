"""Eight finite one-location constructions. Python standard library."""
from decimal import Decimal as D, getcontext
from fractions import Fraction
if not __debug__:
    raise RuntimeError("Run with assertions enabled")
getcontext().prec=64

def atan(a):
    return sum(D((-1)**k)/(a**(2*k+1)*(2*k+1)) for k in range(60))
pi=16*atan(5)-4*atan(239)
C=pi*pi/6
Q=D('.75')
def weights():
    for j in range(-10,11):
        p=[Fraction(1)]
        for k in range(-10,11):
            if k==j: continue
            q=[Fraction() for _ in range(len(p)+1)]
            for i,a in enumerate(p):
                q[i]-=a*Fraction(k,j-k)
                q[i+1]+=a*Fraction(10,j-k)
            p=q
        a=sum(2*p[i]/(i+1) for i in range(0,len(p),2))
        yield D(a.numerator)/a.denominator

W=list(weights())
assert sum(map(abs,W))<2000

def integrate(I,A,B,V,S,G,n):
    # Integrate (1,E-Q/I) times the signed particle density.
    cur=heat=D(0)
    left=D(-164)
    count=0
    while left<164:
        r=min(D(2),((left-S)**2+G*G).sqrt()/2)
        right=min(D(164),left+r/26)
        h=(right-left)/2
        step=h/10
        x=left+h
        assert 0<h<=D(2)/48 and (96*h)**2<=(x-S)**2+G*G
        a=((left+I)/A).exp()
        b=((left-V-I)/B).exp()
        ea=(step/A).exp()
        eb=(step/B).exp()
        for j,w in enumerate(W):
            E=left+j*step
            flux=w*h*(1/(1+a)-1/(1+b))*(G*G/((E-S)**2+G*G))**n
            cur+=flux
            heat+=(E-Q/I)*flux
            a*=ea
            b*=eb
        count+=1
        left=right
        assert count<10000
    assert count<10000
    return cur,heat

# Power, bias, order per channel, half-width parameter, center guess, parallel pairs.
cases="""0.22 2 1 .0229 6.33933435 247
0.27 3.1 1 .001 8.45267722 28800
0.29 4.84 1 .000015 12.46390566 28250000
0.295 6.386 1 .000000589 16.20751053 7400000000
0.22 2.07 2 .5 6.78565092 22
0.27 3.33 4 .5 9.155132913 175
0.29 5.25 4 .203 13.528940994 7250
0.295 6.79 4 .108 17.235664821 141000"""
if __name__=='__main__':
    for line in cases.splitlines():
        p,v,n,g,s,k=map(D,line.split())
        I=p/v
        A=(4-(Q+I*I/2)/C).sqrt()
        B=(1+(Q-p-I*I/2)/C).sqrt()
        assert 1<B<A<2 and 0<I<1 and v+I<7 and Q/I<18
        assert n in (1,2,4) and D('5e-7')<g<=1 and 6<s<18
        w=D('1e-8') if n==1 or p==D('.22') else D('1e-9')
        l,a=integrate(I,A,B,v,s-w,g,int(n))
        u,b=integrate(I,A,B,v,s+w,g,int(n))
        print(line,'signs',format(a,'.6E'),format(b,'.6E'),
              'particle slack',format(l-2*w*g-I/k,'.6E'),flush=True)
        assert a<-D('1e-20') and b>D('1e-20') and l-2*w*g>I/k+D('1e-20')
