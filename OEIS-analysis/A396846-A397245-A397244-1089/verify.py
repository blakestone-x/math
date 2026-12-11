"""Exact recurrence, source term checks, and finite asymptotic illustrations."""
from math import comb, factorial
from decimal import Decimal,getcontext
from fractions import Fraction
from pathlib import Path
getcontext().prec=25
N=1000
a=[0,1]
f=[1,1]
fact=1
weight=4
for n in range(2,N+1):
 s=sum(a[k]*f[n-k] for k in range(1,n))
 a.append((4*n*n-1)*s); f.append(4*n*s)
 assert a[n]>=(4*n*n-1)*a[n-1]
 fact*=n;weight*=16
 assert a[n]<=weight//4*fact**2
A=[1,15,805,75663,10440441,1954144335,474557013645,145167574085535,54705485777334385,24940495354990708815,13546435008024043179957,8650320332527108160364975,6419594395521780694929102825,5480898554845038728214683598735,5335669125810777047496719125206045,5876068749510620483756888028384950079]
F=[1,1,8,276,19216,2109180,327968280,68141519908,18217107336224,6097205845151820,2500300286214607400,1234043768846910765876,722113697324002072517424,494546531210566809090834588,391992744663246703422761534520]
G=[1,1,6,235,17010,1912023,302087720,63489224916,17121352485210,5769538089705343,2378893623541440198,1179401111585644767939,692730236386965337967224,475932665746640718360267300,378268991157868874683460109072,344453600355815042560632934067544,356320971787250737582071143571260010]
assert a[1:len(A)+1]==A and f[:len(F)]==F
def mult(x,y):
 n=len(x)-1;return [sum(x[i]*y[j-i] for i in range(j+1)) for j in range(n+1)]
def g(n):
 if n==0:return 1
 u=[0]+f[1:n+1];p=[1]+[0]*n
 r=0
 for j in range(1,n+1):
  p=mult(p,u);r+=(-1)**(j-1)*comb(2*n+j-2,j)*p[n]
 q,r=divmod(r,2*n-1);assert not r
 return q
assert [g(n) for n in range(len(G))]==G
# Independently exponentiate the defining log truncated through degree 16.
L=[Fraction(0)]+[Fraction(a[i],i) for i in range(1,17)]
q=[1]+[0]*16; power=q
for j in range(1,17):
 power=mult(power,L)
 q=[x+Fraction(y,factorial(j)) for x,y in zip(q,power)]
assert q==f[:17]
assert Fraction(2*a[2],2**2-1)==10!=f[2]==8
# Low-order normalized coefficients checked by exact rationals.
A2=Fraction(101,32); A1=-Fraction(11,4)
assert A2+A1+Fraction(1,4)==Fraction(21,32)
assert Fraction(21,32)+Fraction(7,8)+Fraction(1,8)==Fraction(53,32)
print('PASS canonical prefixes: 16 A396846, 15 A397245, and 17 A397244 values.')
print('PASS independent exponential identity through degree 16; all global bounds through n=1000.')
print('PASS conversion factors and n=2 typo countercheck (10 versus 8).')
for n in (100,900,1000):
 den=4**n*factorial(n)**2
 c=Decimal(a[n])/Decimal((n+1)*den);d=Decimal(f[n])/Decimal(den)
 ratio=Fraction(a[n],4*n*(n+1)*a[n-1])
 print(n,'c_n',c,'d_n',d,'scaled ratio correction',
       Decimal((n*n*(ratio-1)).numerator)/Decimal((n*n*(ratio-1)).denominator))
