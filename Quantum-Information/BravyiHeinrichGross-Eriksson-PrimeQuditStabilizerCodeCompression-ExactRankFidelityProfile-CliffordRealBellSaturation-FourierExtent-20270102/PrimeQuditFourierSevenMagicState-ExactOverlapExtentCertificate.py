from fractions import Fraction as Q
from math import factorial
p=7
def point(x):return (Q(x),Q(x))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def mul(a,b):
    c=[x*y for x in a for y in b];return (min(c),max(c))
def inv(a):
    assert a[0]>0
    return (1/a[1],1/a[0])
def scale(c,a):return mul(point(c),a)
def atan_even(q,N=20):
    v=sum(((-1)**j*q**(2*j+1)/Q(2*j+1) for j in range(N)),Q(0))
    return (v,v+q**(2*N+1)/Q(2*N+1))
pi=add(scale(16,atan_even(Q(1,5))),scale(-4,atan_even(Q(1,239))))
pil,pih=Q(3141592653589793,10**15),Q(3141592653589794,10**15)
assert pil<pi[0]<pi[1]<pih
sqrt=(Q(2645751311,10**9),Q(2645751312,10**9))
assert sqrt[0]**2<7<sqrt[1]**2
def trig(a,sine):
    a%=7
    x=Q(a,7)*(pil+pih) # midpoint of 2*pi*a/7
    eps=Q(a,7)*(pih-pil)
    if sine:
        S=sum(((-1)**j*x**(2*j+1)/factorial(2*j+1) for j in range(20)),Q(0))
        err=x**41/factorial(41)+eps
    else:
        S=sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(20)),Q(0))
        err=x**40/factorial(40)+eps
    return (S-err,S+err)
si=[trig(j,True) for j in range(7)];co=[trig(j,False) for j in range(7)]
P=[[scale(Q(1,4),add(point(int(j==k)-int((j+k)%7==0)),scale(-2,mul(inv(sqrt),si[(j*k)%7])))) for k in range(7)] for j in range(7)]
tr=point(0)
for j in range(7):tr=add(tr,P[j][j])
assert Q(1,2)<tr[0]<tr[1]<Q(3,2) # rank integer for exact Fourier eigenprojector
scores=[P[j][j] for j in range(7)]
for a in range(7):
  for b in range(7):
    v=point(0)
    for j in range(7):
      for k in range(7):
        v=add(v,mul(P[j][k],co[(a*(k*k-j*j)+b*(k-j))%7]))
    scores.append(scale(Q(1,7),v))
assert len(scores)==56 and max(s[1] for s in scores)<Q(34,100)
assert Q(34,100)**2*7<1
print('PASS p=7: rank-one Fourier projector and all 56 overlap squares < 17/50 < 1/sqrt(7)')
print('maximum overlap interval upper enclosure', float(max(s[1] for s in scores)))
