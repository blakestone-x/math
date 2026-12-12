"""Exact arithmetic replay for the A245212 two-odd-prime finite reduction.

This checks algebra and constants, not the final very large search domain.
"""
from fractions import Fraction as Q
from itertools import combinations, product


def sigma(p,k):
    return sum(p**j for j in range(k+1))


def H(p,k):
    return sum((j+1)*p**j for j in range(k+1))


def U(p,k):
    return (k+1)*p**k


def verify(a,p,q,b,c):
    A,B,C=a+1,b+1,c+1
    t=2**A
    r,s=p-1,q-1
    X,Y=p**b,q**c
    G,J=a*t+1,t-1
    u,v=r*B-1,s*C-1
    hp,hq=H(p,b),H(q,c)
    sp,sq=sigma(p,b),sigma(q,c)
    assert H(2,a)==G and sigma(2,a)==J and U(2,a)==t*A//2
    assert r*r*hp==p*u*X+1 and s*s*hq==q*v*Y+1
    assert r*sp==p*X-1 and s*sq==q*Y-1

    hp0,hq0=Q(p*u,r*r),Q(q*v,s*s)
    sp0,sq0=Q(p,r),Q(q,s)
    fp,fq,gp,gq=Q(hp,X),Q(hq,Y),Q(sp,X),Q(sq,Y)
    assert fp==hp0+Q(1,r*r*X) and fq==hq0+Q(1,s*s*Y)
    assert gp==sp0-Q(1,r*X) and gq==sq0-Q(1,s*Y)
    assert fq-gq==q*(fq-C)
    assert 0<fq-C<=Q(C,s) and 0<gq-1<=Q(1,s)

    W=fp*fq-gp*gq
    assert Q(7,16)*B*C<=W<=Q(9,4)*B*C
    V=A*B*C-(a+Q(1,t))*fp*fq-(1-Q(1,t))*gp*gq
    residual=G*hp*hq+J*sp*sq-t*A*B*C*X*Y
    assert V==-Q(residual,t*X*Y)
    assert A*B*C-a*fp*fq-gp*gq==V+W/t

    Vq=A*B*C-(a+Q(1,t))*fp*C-(1-Q(1,t))*gp
    Vpp=A*B*C-(a+Q(1,t))*hp0*C-(1-Q(1,t))*sp0
    assert Vq-V==(a+Q(1,t))*fp*(fq-C)+(1-Q(1,t))*gp*(gq-1)
    assert Vpp-Vq==Q(1,X)*((a+Q(1,t))*C/(r*r)-(1-Q(1,t))/r)
    F=A*B*C-a*hp0*hq0-sp0*sq0
    assert (F-(V+W/t))==Q(1,X)*(a*fq/(r*r)-gq/r)+Q(1,Y)*(a*hp0/(s*s)-sp0/s)
    assert abs(F-(V+W/t))<=4*A*B*C*(Q(1,X)+Q(1,Y))
    assert (F*r*r*s*s).denominator==1

    # The ray equations: when residual is zero these imply the asserted divisibilities.
    Dq=2*s*U(2,a)*U(p,b)-q*G*hp
    Nq=s*J*sp-G*hp
    Dp=2*r*U(2,a)*U(q,c)-p*G*hq
    Np=r*J*sq-G*hq
    assert s*C*Y*Dq-(q*Y-1)*Nq==-s*s*residual
    assert r*B*X*Dp-(p*X-1)*Np==-r*r*residual

    La=p*q*(G*u*v+J*r*s)-t*A*B*C*r*r*s*s
    Lb=p*(G*u-J*r*s)
    Lc=q*(G*v-J*r*s)
    Ld=G+J*r*s
    assert La*X*Y+Lb*X+Lc*Y+Ld==r*r*s*s*residual
    assert Lb*Lc-La*Ld==B*C*r*r*s*s*(t*A*(G+J*r*s)-p*q*G*J)
    assert (La*X+Lc)*(La*Y+Lb)==Lb*Lc-La*Ld+La*r*r*s*s*residual
    assert La%q==(-t*A*B*C*r*r*s*s)%q

    gap=G*hp*(fq-C)+J*sp*(gq-1)
    first=c*G*hp+J*sp
    assert Q(first,q)<=gap<Q(first,s)
    # The infinite-base gap test is exact whenever the tested q is a root.
    base_gap=t*A*B*C*X-C*G*hp-J*sp
    assert gap-base_gap==Q(residual,Y)


checks=0
for a,(p,q),b,c in product(range(1,9),combinations((3,5,7,11,13,17,19,23),2),range(1,9),range(1,9)):
    verify(a,p,q,b,c)
    checks+=1

# Explicit numerical bounds in the proof; all are exact comparisons.
assert Q(4,3)+3+9+Q(9,2)<32
assert Q(81,4*144)+Q(1,2)<1
assert 32*128**2==2**19
assert 2*10**4*36**3<2**30
assert 30+3*2+21*9<Q(3,2)*256
assert Q(3,128)+Q(42,257)<Q(3,2)
assert Q(7+2+2*9)<Q(3,2)*256
assert Q(1,128)+Q(4,257)<Q(3,2)
assert 10**6*36**3<2**36
assert 178*36==6408 and 36*37<=6408
assert 49*2**38*3**11<2**72
assert 3**24<2**39
assert (2**36)**31>3**36*2**20
assert 2**53<2**(34*5-2)
assert 79+30*36+2<2**36
assert 6585*36+14000<2**36
assert 5+36<Q(5,12)*(2**36)
assert 71+122*2+15*2**2<100*2**2
print(f'{checks:,} exact divisor-moment and determinant identity replays; bound constants verified.')

# Sharpened absolute cutoff in cutoff-11000.md.

A=11000
assert A**5 >= 49*2**38*3**14
assert A**4 >= 1600*44**3*3**8
assert A**39 > 2**20*3**43
assert 2**A >= 36*2**38*A**8
assert 2**A > 2**102*A**36
assert 2**53 < 2**(6*11-2)
assert 172**2<2**15 and 32*43*15<2*A
assert 16+682*(14+2)<A
assert 701+339*14<A
assert 9*11<13*13
from fractions import Fraction as Q
assert Q((13-2)*(13-4),13+1)>7
assert 7*(A-7)>4*A and (A-6)*13-A>4*A
print('Cutoff-11000 arithmetic checks passed.')

# Sharper cutoff constants in cutoff-2800.md.
A=2800
assert A**4>2**45
assert A**3>=3234**2*2**11
assert (2*A+1)**2<2**25
assert Q(13)+222*Q(25,2)<A
assert 2**A>2**132*A**26
assert 2**33*22**9*2**21*4<A**9
assert (72*A*A)**2<(A//2)**11
assert 85*12+532<A
assert 246+113*12<A
assert 143+65*12<A
assert Q((Q(45,4)-1)*(Q(45,4)-3),Q(45,4)+1)>6
assert 6*(A-7)>4*A and (A-6)*11-A>4*A
print('Cutoff-2800 exact arithmetic constants verified.')
