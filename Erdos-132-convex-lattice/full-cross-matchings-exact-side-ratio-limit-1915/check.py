"""Independent scalar and compressed counting checks for 1915."""
from fractions import Fraction as F
from math import isqrt
q = lambda x:F(str(x))
p=q(.0001); h=q(.01)
lo=F(isqrt(2*10**20),10**10)
hi=lo+F(1,10**10)
assert lo*lo<2<hi*hi
x0=lo/(hi+40*p)
mmax=(1+13*p)/(2*x0)
xg=x0/(1+13*p)
z0=lo*xg-20*p
xs=hi/(z0-20*p)
xn=(z0-20*p)*xg
assert 1/(2*hi)>q(.35)
assert mmax<q(.51) and xg>q(.99)
assert z0>q(1.39) and xs<q(1.02) and xn>q(1.35)
assert 1/xn<q(.75) and 1/xs>q(.98) and 1/xg<q(1.02)
cap=1/lo+q(3.81)*h
sag=cap*cap/(4*q(.999)) # denominator uses d alone instead of both roots
proxy=q(2.01)+sag
anchor=1/lo+proxy*h
anchor_diam=2*(anchor+mmax)
assert cap<q(.75) and sag<q(.15)
assert proxy<q(2.2) and anchor<q(.73) and anchor_diam<3
error=2*proxy*h
angle_tan=error/(q(.35)-error)
assert angle_tan<q(.15)-q(.15)**3/6
assert (1-q(.121)**2/2)/hi-q(.4)*h>mmax
print("uniform upper ratios x 10^6 rounded down", [int(y*10**6) for y in (mmax,cap,sag,proxy,anchor,anchor_diam)])
assert sum(2**f+(-1)**f for f in range(3,10))==1015
sol0=sol1=0
for f in range(3,36):
    for j in range(1,f+1):
        for t in range(1,j):
            for u in range((t+1)//2):
                sol0+=t-2*u
                sol1+=1+min(j,f//2)
assert (sol0,sol1)==(268412,506038)
print("PASS; 1015 weighted independent-cycle placements and both ledger totals")
