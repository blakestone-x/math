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


def mins(A,e):
    w=[v+e*j for j,(v,u) in enumerate(A)]
    m=min(w)
    return m,[(j,u) for j,(v,u) in enumerate(A) if w[j]==m]
def simple(P):
    return any(
        sum(u*pow(z,j,3) for j,u in P)%3==0
        and sum(j*u*pow(z,j-1,3) for j,u in P if j)%3!=0
        for z in (1,2))
def log3(n):
    k=0
    while n>=3:
        n//=3;k+=1
    return k
def vp3(n):
    a=0
    while n%3==0:
        n//=3;a+=1
    return a

for m in range(19,67,6):
    for b in range(4,101,3):
        hp=vp3(m-1)*(m+1)//2
        hr=b-log3(2*b-1)
        assert (m+4*b-2)%3**min(hp,hr)
R=end((-19)%3**5,1,5,4,False)
assert mins(R,1)==(0,[(0,1),(1,1),(4,1)])
assert simple(mins(R,1)[1])

for h,u in [(h,u) for h in (7,8,9) for u in (1,2)]+[(10,2)]:
    L=h+1;d=(11+u*3**h)*pow(4,-1,3**L)%3**L
    z=mins(end(d,1,L,h,False),1)
    assert z==(0,[(0,1),(1,2)]+([(7,2)] if h==10 else []))
    assert simple(z[1])
for u in (1,2):
    h=17;L=18;d=(11+u*3**h)*pow(4,-1,3**L)%3**L
    z=mins(end(d,1,L,40,False),2)
    assert z[0]==0 and [j for j,c in z[1]]==[0,7] and simple(z[1])
print('p=3 upper-bound compatibility and residual checks passed')

for h in range(18,24):
    for u in (1,2):
        L=h+1;q=3**L;d=(11+u*3**h)*pow(4,-1,q)%q
        t=(2*log4(7+u*3**h,L)-1)%(2*3**h)
        joint=(h,u)!=(22,1)
        for c in ((0,1) if joint else (1,)):
            for rec in (False,True):
                A=end(d,c,L,40,rec)
                for e in range(1,5):
                    _,P=mins(A,e)
                    assert all(sum(a*pow(x,j,3) for j,a in P)%3 for x in (1,2))
                assert all(v+4*j>0 for j,(v,a) in enumerate(A) if j)
        if (h,u)==(20,1):
            assert t==151298511
            m2=(4*d)%q;m3=(4*d+2)%q
            if m2%2==0:m2+=q
            if m3%2==0:m3+=q
            assert min((m2+1)//2,(m3+1)//2)==6973568808>t+1
            assert q-d-1==9588657099>2*(t+1)
        print('h,u,t residue,period,joint:',h,u,t,2*3**h,int(joint))

x=F(1,3)
N=100
S0=x**N/(1-x)
S1=x**N*(N/(1-x)+x/(1-x)**2)
S2=x**N*(N*N/(1-x)+2*N*x/(1-x)**2+x*(1+x)/(1-x)**3)
eps=F(1,10**30)
assert 2*3**24*(4*S1+2*S2+S0)<eps

def line_tail(a,d):
    z=x**d
    return 6*x**a*(a/(1-z)+d*z/(1-z)**2)
old=F(1457,3**16)
new=sum((F(2,3**h) for h in range(18,24)),F(0))
jointnew=new-F(1,3**22)
U=old+F(1,3**17)+F(1,3**33)/(1-x**3)+line_tail(103,3)+line_tail(46,27)
L=(1-eps)*(old+new)
assert new==F(1,3**17)-F(1,3**23)
assert U<F(33855,10**9)
assert L>F(99999968,10**8)*U
print('conditional odd rootless upper ceil at 10^15:',(U*10**15).__ceil__())
print('conditional odd certified lower floor at 10^15:',(L*10**15).__floor__())
print('new whole-exponent lower-density increments at scale 10^15:',
      (new*(1-eps)*10**15/2).__floor__(),(jointnew*(1-eps)*10**15/2).__floor__())
print('PASS: method upper bound, additional odd classes, and joint explicit t=151298511')
