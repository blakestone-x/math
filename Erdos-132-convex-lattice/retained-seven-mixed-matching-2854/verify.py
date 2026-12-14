from fractions import Fraction as F
from math import factorial
c6=lambda x:sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(4)),F(0))
s3=lambda x:x-x**3/6
s7=lambda x:sum(((-1)**j*x**(2*j+1)/factorial(2*j+1) for j in range(4)),F(0))
right=F('1.194')
assert F('4.898')**2<24
assert c6(F('.4058'))>(right+1)/(2*right) and c6(F('.578'))>1/right
assert F('4.898')*F('.4058')+2*F('.578')>F(22,7)
rows=[
 (F(16,15),F('1.08'),'.092','1.157','.043','.25','.355',F(1,16)),
 (F('1.08'),F('1.12'),'.137','1.213','.062','.272','.387',F('.074')),
 (F('1.12'),F('1.194'),'.219','1.320','.093','.328','.467',F('.107')),
]
for n,(L,R,U,A,E,T,P,H) in enumerate(rows):
 U,A,E,T,P=map(F,(U,A,E,T,P))
 assert U*U+F('1.732')*U>R*R-1
 assert s7(A/2)>R/(2*(R-U))
 assert s3(E)>U/(2*R)
 assert c6(T)>(L+1)/(2*L) and c6(P)>1/L and H<=(L-1)/L
 cost=F('3.14')-A-2*E+2*T+2*P+H
 assert cost>F(22,7)
 print(n,cost)
for j in range(1,5):
 assert (j-1)//2+(4-j)//2>=1
print("all five-turn placements: one adjacent pair and one remaining angle")
