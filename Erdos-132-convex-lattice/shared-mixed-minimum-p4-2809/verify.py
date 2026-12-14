"""Exact rational checks for the 2809 P4 example."""
from fractions import Fraction as Q
D,m=Q(7,5),Q(21,50)
p=D*D-1
s=p/D
a2=(D/2)**2
b2=1-Q(1,4)/(D*D)
h2=m*m-s*s/4
assert D>Q(4,3) and 2*m<D and 0<m<s<1
assert b2>0 and h2>0
assert Q(1733,1000)**2>3 and m*m+Q(1733,1000)*m<p
assert ((D+s)/2)**2+b2==D*D
assert ((D-s)/2)**2+b2==1
assert h2+s*s/4==m*m
assert a2>m*m
B=a2+b2+h2-1
assert B>0 and 4*b2*h2>B*B
print("D =",D,"m =",m,"s =",s)
print("unit gap square margin =",4*b2*h2-B*B)
print("five-site P4 and shared strict mixed minimum verified")
