"""Tests of the quantitative lemma only. Python 3, no dependencies.
The slow disk rotates by t over time t. W(z)=i*z preserves the unit disk
and can be cut off on a larger disk. Thus ||Delta||, ||D Delta||<=2h.
"""
from cmath import phase, rect
from math import pi, cos, sqrt
from fractions import Fraction as Q

K, R, C = 1024, 1, 2
eps = 1/(2*K*R)
h = 2*pi/(3*K)
beta = [2*pi*j/3 for j in range(3)]

def exact_bounds():
    # pi < 22/7 and sqrt(2)<99/70 suffice for every decimal margin.
    p, s = Q(22, 7), Q(99, 70)
    assert s*s>2 and 2*p/(3*K)<=Q(1,128*(1+C))
    c = Q(1,32)+p/256
    assert 90*(Q(1,16)+Q(1,32))**2 < 1
    assert Q(1,16)-p/256>Q(1,24)
    assert Q(3,10)/s-c>Q(1,6)
    assert Q(10,3)*(2+Q(1,128))<7
    assert 7*s*c<Q(7,16) and 7*s<10
    assert Q(10)/(1-Q(7,16))<18
    print("Sampling and iteration constants passed")

def unit(a):
    return rect(1,a)

def dist(x,y):
    p,z=x
    q,w=y
    return abs(unit(p)-unit(q))+abs(unit(K*p)-unit(K*q))+eps*abs(z-w)

def ideal(x):
    p,z=x
    a=unit(p)+eps*z
    return [(2+a.real)*cos(K*p+b)+a.imag for b in beta]

def samples(x):
    p,z=x
    out=[]
    for j in range(3):
        t=j*h
        a=unit(p+t)+eps*unit(t)*z
        # The extra derivative has norm no more than eps/128.
        extra=eps/128*(unit(beta[j])*z).real
        out.append((2+a.real)*cos(K*(p+t))+a.imag+extra)
    return out

def decode_step(y,x):
    u=ideal(x)
    f=samples(x)
    t=[a-(b-d) for a,b,d in zip(y,f,u)]
    A=2*sum(unit(-b)*v for b,v in zip(beta,t))/3
    p=complex(abs(A)-2,sum(t)/3)
    b=phase(A)
    angle=(b+2*pi*round((K*phase(p)-b)/(2*pi)))/K
    z=(p-unit(angle))/eps
    return angle,z/max(1,abs(z))

def run(eta):
    worst=[0.0]*7
    count=0
    for j in range(1024):
        p=2*pi*((j*0.6180339887498949)%1)
        z=sqrt((j*37%1024)/1023)*unit(2*pi*((j*73%1024)/1024))
        truth=(p,z)
        y=[v+(1 if (j>>k)&1 else -1)*eta for k,v in enumerate(samples(truth))]
        # Use an adjacent winding, the same phase and a distant phase.
        for start in [(p+2*pi/K,-z),(p,-z),(p+pi,1j)]:
            d0=dist(start,truth)
            if d0>1e-10:
                diff=max(abs(a-b) for a,b in zip(samples(start),samples(truth)))
                assert diff>=d0/6-1.e-11
            x=start
            for n in range(len(worst)):
                xn=decode_step(y,x)
                d=dist(truth,xn)
                assert d<=7/16*dist(truth,x)+10*eta+1.e-11
                worst[n]=max(worst[n],d)
                x=xn
            assert dist(x,truth)<=18*eta+1.e-11
            count+=1
    print("error",eta,"trials",count)
    print("max D after steps 1 to 7"," ".join("%.3g"%v for v in worst))

if __name__=="__main__":
    exact_bounds()
    run(0.)
    run(1.e-8)
    run(1.e-5)
