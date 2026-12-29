from fractions import Fraction as F
def arctan(x,n):
 s=sum((-1)**i*x**(2*i+1)/(2*i+1) for i in range(n))
 e=(-1)**n*x**(2*n+1)/(2*n+1)
 return min(s,s+e),max(s,s+e)
a,b=arctan(F(1,5),12);c,d=arctan(F(1,239),5)
pl,pu=16*a-4*d,16*b-4*c
sl,su=F(1732050807,10**9),F(1732050808,10**9)
assert sl*sl<3<su*su
kl,ku=2*sl/pu-1,2*su/pl-1
def C(t,k):return ((1+2*t**3)**2-k*(1-2*t**3)**2)/(27*(1+t*t)**3)
L,U=C(F(3,7),ku),C(F(3,7),kl)
assert F(282904,10**7)<L<U<F(282906,10**7)<C(F(1,2),ku)
assert U<F(4,135)*(1-F(9,25)/pl**2)
print(float(L),float(U),float(C(F(1,2),ku)))
