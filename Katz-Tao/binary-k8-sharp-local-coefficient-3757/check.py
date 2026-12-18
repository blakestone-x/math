from fractions import Fraction as Q
from itertools import product

data = []
for u,v,z in product((-1,1), repeat=3):
    F = Q(1+u+v+z*(1+u)*(1+v),2)
    data.append((F,F*F-Q(7,4),(1,u,v,z,u*v,u*z,v*z,u*v*z)))

def E(xs):
    return sum(xs, Q(0))/len(data)

k=Q(7,18)
a=[E(F*chi[j] for F,W,chi in data) for j in range(8)]
w=[E(W*F*chi[j] for F,W,chi in data) for j in range(8)]
assert a==[Q(1,2)]*4+[Q(0)]+[Q(1,2)]*3
assert w==[Q(9,2)]*4+[Q(21,4)]+[Q(9,2)]*3
R=E(F**2 for F,W,chi in data)**2-sum(x**4 for x in a)
V=E(W**2 for F,W,chi in data)
assert (R,V)==(Q(21,8),Q(63,4))
D4=k*k*V
row4=sum((Q(6,7) if j==4 else 1)*(2*x*k*y+x**4/6)
         for j,(x,y) in enumerate(zip(a,w)))
conditional4=E(F**4/6+k*W*F**2 for F,W,chi in data)
assert row4-conditional4==Q(9,7)*D4
row6=sum((Q(6,7) if j==4 else 1)*((k*y)**2+Q(2,3)*x**3*k*y+x**6/15)
         for j,(x,y) in enumerate(zip(a,w)))
conditional6=E(F**6/15+k*W*F**4/6 for F,W,chi in data)
D6=-k**3*E(W**3 for F,W,chi in data)/3
assert (row6,conditional6,D6)==(Q(24997,960),Q(26957,960),Q(-2401,864))
assert row6-conditional6-Q(9,7)*D6==Q(49,32)
print("Sharp quartic ratio and strict sextic endpoint excess verified.")
