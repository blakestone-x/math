from fractions import Fraction as F
from math import factorial
M=60
S=10**40
def down(x):return F(x.numerator*S//x.denominator,S)
def up(x):return -down(-x)
def exp_interval(x):
    e=sum((x**j/F(factorial(j)) for j in range(M+1)),F(0))
    tail=x**(M+1)/F(factorial(M+1))/(1-x/F(M+2))
    return down(e),up(e+tail)
def A_interval(s):
    e0,e1=exp_interval(s);d=(1+s)**2
    return down((2*e0-d-1)/d),up((2*e1-d-1)/d)
def R_interval(a):
    assert 0<a<1
    r=sum((a**j/F(2*j+1) for j in range(M+1)),F(0))
    return down(r),up(r+a**(M+1)/F(2*M+3)/(1-a))
def neglog_interval(a):
    l=sum((a**j/F(j) for j in range(1,M+1)),F(0))
    return down(l),up(l+a**(M+1)/F(M+1)/(1-a))
def log1p_interval(s):
    t=s/(2+s)
    l=2*sum((t**(2*j+1)/F(2*j+1) for j in range(M+1)),F(0))
    return down(l),up(l+2*t**(2*M+3)/F(2*M+3)/(1-t*t))
def F_interval(s):
    a0,a1=A_interval(s);r0=R_interval(a0)[0];r1=R_interval(a1)[1]
    l0=neglog_interval(a0)[0];l1=neglog_interval(a1)[1]
    b=(s/(1+s)+s)/2
    t0,t1=log1p_interval(s)
    return down(-a1*r1+l0/2+b-t1),up(-a0*r0+l1/2+b-t0)
s0=F('1.1438023403');s1=F('1.1438023404')
f0=F_interval(s0);f1=F_interval(s1)
assert f0[0]>0>f1[1]
a0=A_interval(s0)[0];a1=A_interval(s1)[1]
# r(A)=(1-A)R(A) decreases; this follows from r(z)=2z/sinh2z.
k0=(1-a1)*R_interval(a1)[0]+s0/(2*(1+s0))
k1=(1-a0)*R_interval(a0)[1]+s1/(2*(1+s1))
assert F('1.1647823975')<k0<=k1<F('1.1647823979')
print('PASS exact rational intervals:')
print('1.1438023403 < s_* < 1.1438023404')
print('1.1647823975 < K_* < 1.1647823979')
print('F(s0) > 0 > F(s1), Taylor remainders and all interval margins exact.')

