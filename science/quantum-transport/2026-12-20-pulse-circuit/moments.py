"""Produce the three sets of normalized spectral moments by verified quadrature."""
from math import isqrt, factorial
from fractions import Fraction as Q
from pathlib import Path
import mpmath as mp

if not __debug__: raise RuntimeError("Enable assertions")
S=10**64
K=19672633*(S//10**8)
a=8255901*(S//10**10)
b=3079217*(S//10**10)
sqrt5=isqrt(5*S*S)
n=64
m=26

def leg(x):
    p,q=1,x
    for j in range(2,n+1):
        p,q=q,(2*j-1)*x*q-(j-1)**2*S**2*p
    return p,q

def gauss():
    mp.mp.dps=72
    out=[]
    rad=S//10**50
    for j in range(1,n+1):
        x=mp.cos(mp.pi*(j-mp.mpf('.25'))/(n+mp.mpf('.5')))
        for _ in range(9):
            f,g=mp.legendre(n,x),mp.legendre(n-1,x)
            x-=f*(1-x*x)/(n*(g-x*f))
        u=int(mp.nint(x*10**52))*10**12
        assert (not out or u+2*rad<out[-1][0]) and abs(u)+rad<S
        assert leg(u-rad)[1]*leg(u+rad)[1]<0
        p,q=leg(u)
        d=Q(n*(n*p*S*S-u*q),factorial(n)*S**(n+1)*(1-Q(u*u,S*S)))
        small=Q(n**4*rad,S)
        v=abs(d)
        assert v>small
        low=(1-Q((abs(u)+rad)**2,S*S))*(v-small)**2
        high=(1-Q(max(0,abs(u)-rad)**2,S*S))*(v+small)**2
        w=(2*S)//low
        assert 0<w and abs(Q(w,S)-2/low)<Q(1,10**39)
        assert abs(Q(w,S)-2/high)<Q(1,10**39)
        out.append((u,w))
    return out

def val(e,internal):
    P=e*e-100*S*S
    W=K*e
    p2=P*P
    w2=W*W
    p10=p2**5
    norm=p10+w2**5
    if internal:return S*w2**5//norm
    p=e*e*(e-2*S)**2
    q=a*a*(e-2*S)**2+b*b*e*e
    f=p*p
    g=q*q
    A=S*(norm+3*p10)+2*p2**3*w2*((S+sqrt5)*w2-(3*S+sqrt5)*p2)
    return A*f*g//(norm*(f+g)**2)

def calc(index,e0,r):
    total=[0]*(m+1)
    stack=[(e0-r,e0+r)]
    count=0
    while stack:
        l,u=stack.pop()
        assert (u-l)%2==0
        c,h=(l+u)//2,(u-l)//2
        if index==2:
            ok=(2*h*14*100*K*c <=6*S*max(K*c,abs(c*c-100*S*S)))
        else:
            ok=(2*h*100<=6*max((a,b)[index],abs(c-e0)))
        if not ok:
            stack.extend([(l,c),(c,u)])
            continue
        assert S//10**7<h<=r//10
        count+=1
        for x,w in nodes:
            e=c+x*h//S
            f=val(e,index==2)
            assert 0<=f<=S
            v=f*w*h
            for i in range(m+1):
                total[i]+=v
                v=v*(e-e0)//r
    assert count<10**8
    vals=[t*5*10**28//S**3 for t in total]
    print('center',e0//S,'panels',count,'mass x 10^28',vals[0])
    return vals

nodes=gauss()
moments=[calc(j,e*S,r) for j,(e,r) in enumerate([(0,S//4),(2,S//4),(10,5*S//4)])]
Path('moments.dat').write_text(''.join(' '.join(map(str,row))+'\n' for row in moments))
with Path('intervals.dat').open('w') as ou:
    for mass,row in zip([Q('0.00917'),Q('0.00342'),Q(1)],moments):
        for v in row:
            # Normalize the two external rows to nominal widths.
            q=Q(2**53,10**28)/mass
            print((v-2)*q//1,-(-(v+2)*q//1),file=ou)
