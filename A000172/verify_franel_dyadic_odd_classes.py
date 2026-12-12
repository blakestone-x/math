#!/usr/bin/env python3
"""Exact local-prefix and tail constants for the odd Franel residue classes."""
from fractions import Fraction as F

def valued(a,L):
    assert a>0
    v=0
    while a%3==0:
        a//=3; v+=1
    assert v<L
    return v,a%3

def end(d,c,L,J,reciprocal):
    n=2*d+c
    w,u=0,1
    out=[(w,u)]
    for j in range(1,J+1):
        if reciprocal:
            num=(d-j+1,d-j+1,2*d+2*j+2*c-1)
            den=(j,d+j+c,2*j+2*c-1)
        else:
            num=(n-j+1,n-j+1,n-2*j+2,n-2*j+1)
            den=(j,j,2*n-2*j+2,2*n-2*j+1)
        for a in num:
            v,b=valued(a,L)
            w+=v
            u=u*b%3
        for a in den:
            v,b=valued(a,L)
            w-=v
            u=u*pow(b,-1,3)%3
        out.append((w,u))
    return out

def log4(z,L):
    k=0
    assert z%3==1
    for i in range(2,L+1):
        q=3**i
        candidates=[k+a*3**(i-2) for a in range(3)]
        [k]=[r for r in candidates if pow(4,r,q)==z%q]
    return k

def tests(A):
    all_min=[]
    for e in range(1,4):
        vals=[v+e*j for j,(v,u) in enumerate(A)]
        m=min(vals)
        low=[(j,u) for j,(_,u) in enumerate(A) if vals[j]==m]
        assert all(sum(u*pow(x,j,3) for j,u in low)%3 for x in (1,2))
        all_min.append((m,low))
    assert all(v+3*j>0 for j,(v,u) in enumerate(A) if j)
    return all_min

for h,u in [(10,1)]+[(h,u) for h in range(11,17) for u in (1,2)]:
    L=h+1; q=3**L
    d=(11+3**h*u)*pow(4,-1,q)%q
    k=log4(7+3**h*u,L)
    t=(2*k-1)%(2*3**h)
    y=tests(end(d,1,L,24,False))
    z=tests(end(d,1,L,24,True))
    assert z[0]==(0,[(0,1),(1,1),(4,2)])
    if h==10:
        assert y[0]==(0,[(0,1),(1,2),(7,1)])
        assert t==54339 and d==14765
        m=(4*d+2)%q
        if m%2==0:m+=q
        assert (m+1)//2==118105>t+1
        assert q-d-1==162381>2*(t+1)
    else:
        assert y[0][0]==10-h and [j for j,u in y[0][1]]==[7]
    joint=11<=h<=15 or (h,u)==(16,2)
    if (h,u)==(12,2):
        assert t==14973
        assert (3**h+1)//2>t+1
        assert F(3**h-15,4)>2*(t+1)
    if joint:
        y2=tests(end(d,0,L,24,False))
        z2=tests(end(d,0,L,24,True))
        assert z2[0]==(0,[(0,1),(1,1),(2,2),(5,1)])
        if h==16:
            assert y2[1]==(0,[(0,1),(6,1)])
    print('h,u,t residue,period,joint:', h,u,t,2*3**h,int(joint))

x=F(1,3)
N=100
S0=x**N/(1-x)
S1=x**N*(N/(1-x)+x/(1-x)**2)
S2=x**N*(N*N/(1-x)+2*N*x/(1-x)**2+x*(1+x)/(1-x)**3)
B=2*3**17*(S1+2*S2+3*S1+S0)
eps=F(1,10**30)
assert B<eps
C3=F(1457,2*3**16)
Cjoint=F(727,2*3**16)
assert C3==F(1,2*3**10)+sum((F(1,3**h) for h in range(11,17)),F(0))
assert Cjoint==sum((F(1,3**h) for h in range(11,16)),F(0))+F(1,2*3**16)
D3=F(13817209,29937843)+(1-eps)*C3
Djoint=F(68829863,179627058)+(1-eps)*Cjoint
print('density lower floors at 10^12:',
      int(D3*10**12),int(Djoint*10**12))
assert D3>F(4615467,10**7) and Djoint>F(3831904,10**7)
print('PASS: odd positive density, joint odd subfamily, explicit +3 t=54339 and joint t=14973')
