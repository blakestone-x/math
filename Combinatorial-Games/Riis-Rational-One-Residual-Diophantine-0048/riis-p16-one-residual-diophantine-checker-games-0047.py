"""Exact rational gates for the one-sixteenth one-residual-border exclusion. All decisions are Fraction arithmetic; decimal float outputs are diagnostics only. Requires standard Python 3. Matveev cutoff and source geometric reduction are proved in accompanying manuscript."""
from fractions import Fraction as F
from math import isqrt
def log_bounds(x,m=100):
 t=(x-1)/(x+1)
 assert 0<t<1
 s=2*sum(t**(2*j+1)/F(2*j+1) for j in range(m))
 E=2*t**(2*m+1)/F(2*m+1)/(1-t*t)
 return s,s+E
al,ah=log_bounds(F(16,15));bl,bh=log_bounds(F(2));bl*=4;bh*=4
assert F(64,1000)<al<ah<F(65,1000)
assert 42*ah-bl<-F(51,1600) and 43*al-bh>0
q=F(15,16);assert q**84/256<F(1,50000)
assert F(88*2,50000**2)<F(1,1000)
# kernel C<=2, nu<=.001, u<=.001
x=(1-F(1,1000)-F(8,1000))/4
assert (1-F(1,1000))*x-F(2,1000)>F(1,5)
assert (2+8)*5*2==100
assert (1+F(100,1000))/(1-F(1,1000))<2
# 7e9 > 1.4*30^5*2^(9/2)*9, exact squared
assert (F(14,10)*30**5*16*9)**2*2<7_000_000_000**2
# at e=1e11, e*ln50000 - ln352e > 7e9*(1+ln43e)
# elementary ln50000>10, ln352e<40, ln43e<40 via exact atanh log2 bounds
assert 14*bl/4>9 # use ln50000>ln(2^15)>10
assert 15*bl/4>10
assert 43*10**11<2**43 and 352*10**11<2**46
assert 46*bh/4<40
assert 10*10**11-40>7_000_000_000*41
# derivative 10-(1+7e9)/e positive
assert 10*10**11>1+7_000_000_000
# good rational approx is convergent; check threshold e>=2 by decreasing ratio
assert F(11000,50000**2)<F(1,8)
assert F(3,2)**2<50000
lo,hi=bl/ah,bh/al
P0,P1,Q0,Q1=0,1,1,0
conv=[]
while True:
 a=lo.numerator//lo.denominator;b=hi.numerator//hi.denominator
 assert a==b
 P=a*P1+P0;Q=a*Q1+Q0
 if Q>=10**11:break
 # exact lower log error when interval excludes 0
 l=P*al-Q*bh;h=P*ah-Q*bl
 assert h<0 or l>0
 gap=min(abs(l),abs(h))
 if Q>=2:
  if Q<6:assert gap>F(704*Q,50000**Q)
  else:assert gap>F(1,10**20)
 conv.append((P,Q,float(gap)))
 P0,P1,Q0,Q1=P1,P,Q1,Q
 lo,hi=1/(hi-a),1/(lo-a)
assert F(704*6,50000**6)<F(1,10**20)
assert F(7,6)<50000
print("PASS convergents below 1e11",len(conv),"next",P,Q)
for row in conv:print(*row)
