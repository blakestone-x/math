"""Exact rational certificates for the power-trial minimizer and strip cutoff."""
from fractions import Fraction as F
from math import factorial
P=lambda p:8*p**3-26*p**2+25*p-9
assert P(F(1935998,10**6))<0<P(F(1935999,10**6))
p=F(31,16);a=p*p/(2*p-1);v=4*p**3*(p-1)**2/((2*p-1)**2*(2*p-3));k=2*a*(p-1)**2/(2*p-3)
assert (a,v,k)==(F(961,736),F(6702975,1895936),F(216225,82432))
assert 4*v<F(376056,100000)**2
assert 4*v<F(128,9)
def exp_bounds(z,N=24):
    s=sum(z**j/factorial(j) for j in range(N+1))
    tail=z**(N+1)/factorial(N+1)/(1-z/F(N+2))
    return s,s+tail
def trig_bounds(z,odd,N=20):
    s=sum((-1)**j*z**(2*j+odd)/factorial(2*j+odd) for j in range(N+1))
    t=(-1)**(N+1)*z**(2*(N+1)+odd)/factorial(2*(N+1)+odd)
    return (min(s,s+t),max(s,s+t))
def atan_bounds(z,N):
    s=sum((-1)**j*z**(2*j+1)/(2*j+1) for j in range(N+1))
    t=(-1)**(N+1)*z**(2*(N+1)+1)/(2*(N+1)+1)
    return min(s,s+t),max(s,s+t)
lo,hi=atan_bounds(F(1,5),12);lo2,hi2=atan_bounds(F(1,239),6)
pi_lo=16*lo-4*hi2;pi_hi=16*hi-4*lo2
assert F(3141592,10**6)<pi_lo<pi_hi<F(3141593,10**6)
x0,x1=F(1199678,10**6),F(1199679,10**6)
for x,sign in ((x0,-1),(x1,1)):
    lo,hi=exp_bounds(2*x)
    z0=(x-1)*lo-(x+1);z1=(x-1)*hi-(x+1)
    assert (z1<0 if sign<0 else z0>0)
y0,y1=F(2798386,10**6),F(2798387,10**6)
for y,sign in ((y0,1),(y1,-1)):
    sl,sh=trig_bounds(y,1);cl,ch=trig_bounds(y,0)
    assert (y*sl+cl>0 if sign>0 else y*sh+ch<0)
sigma_lower=4*(x0*x0+y0*y0)/F(3141593,10**6)**2
assert sigma_lower>F(375706,100000)
margin=k*F(3141592,10**6)**2/3900-(v-F(375706,100000)**2/4)
assert margin==F(106865236070909,1540448000000000000)>0
print('Exact polynomial, Taylor root, constant and cutoff certificates: PASS')
print('Positive rational cutoff margin:',margin)
