"""Recover the finite claims of the pre-existing probe-count calculation."""
from functools import lru_cache
from verify_counts import F, S, c0, c1, ceil, floor, isqrt, sqrt_low

@lru_cache(None)
def bounds(x):
    # Independent geometric Taylor-tail bound.
    x=abs(x)
    assert x<=32
    z=x/32
    u=s=F(1)
    for i in range(1,19):
        u*=z/i
        s+=u
    l=floor(s*S)
    h=ceil((s+2*u*z/19)*S)
    for i in range(5):
        l=l*l//S
        h=-((-h*h)//S)
    return S*S//(S+h), -((-S*S)//(S+l))

def occ(x):
    a,b=bounds(abs(x))
    return (a,b) if x>=0 else (S-b,S-a)

def cell(j, m0,m1,t0,t1):
    lo=F(j,32)-m1
    hi=F(j+1,32)-m0
    a,b=occ(hi/(t0 if hi>=0 else t1))[0],occ(lo/(t1 if lo>=0 else t0))[1]
    def roots(x,y):
        return isqrt(S*x),isqrt(S*y)+1
    return [(a,b),roots(a,b),roots(S-b,S-a)]

def lower_B(p,q):
    a,b,c=[max(u-y,x-v,0) for (u,v),(x,y) in zip(p,q)]
    return max(2*a*a,b*b+c*c)

def audit(p,rad,n,low,upperS,lowerS,lossU):
    p=F(p,10000)
    rad=F(rad,1000)
    t=F(3,2)
    A0=5-(p+p*p/4)/c0
    A1=5-(p+p*p/4)/c1
    assert A1<2*t*t+2*rad*rad
    assert t*t<A0/2<A1/2<F(1505,1000)**2
    s0=2*c0*(sqrt_low(2*A0)-3)
    s1=2*c1*(sqrt_low(2*A1)+F(1,S)-3)
    assert lowerS<=s0*10**11<s1*10**11<=upperS
    raw=0
    for j in range(-16*32,16*32):
        a=cell(j,0,0,2,2)
        b=cell(j,2,2,1,1)
        c=cell(j,-F(35,100),-p/2,t-rad,t+rad)
        d=cell(j,2+p/2,F(235,100),t-rad,t+rad)
        raw+=min(lower_B(a,c)+lower_B(b,d),lower_B(a,d)+lower_B(b,c))
    assert raw*10**11>=low*32*S**2
    cost=0
    for T,gap in [(2,F(1,2)),(1,F(505,1000))]:
        cost+=(p*p/8+c1*gap**2)*(F(n-1,2*n*T)+F(n+1,3*n))/n
    assert cost*10**11<=lossU<lowerS
    print(p, "L, DS min, DS max, Loss x1e11:", raw*10**11//(32*S**2),floor(s0*10**11),ceil(s1*10**11),ceil(cost*10**11))
    print("probe bounds",low//upperS,2*n)

for row in [(6900,64,90,17249566972,896135562,894644487,748141299),
            (6990,21,800,20602437372,87785562,87639495,84492644),
            (6999,6,10000,21827907247,6802062,6790743,6762110)]:
    audit(*row)
