from fractions import Fraction as F
N=17
def p(*a):return list(map(F,a))+[F(0)]*(N-len(a))
def add(*q):return [sum(x) for x in zip(*q)]
def mul(a,b):return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(N)]
def m(*q):
 r=p(1)
 for a in q:r=mul(r,a)
 return r
def scale(a,k):return [k*x for x in a]
def inv(a):
 r=[1/a[0]]
 for i in range(1,N):r.append(-sum(a[j]*r[i-j] for j in range(1,i+1))/a[0])
 return r
def sqrt(a):
 r=[F(1)]
 for i in range(1,N):r.append((a[i]-sum(r[j]*r[i-j] for j in range(1,i)))/2)
 return r
D=sqrt(m(p(1,-2),p(1,-3),p(1,-5,2)))
A=inv(D)
RT=inv(m(p(1,-1),p(1,-4,1)))
RB=inv(m(p(1,-2),p(1,-4,2)))
K=inv(p(1,-3,1))
ZT=inv(m(p(1,-2),p(1,-4,1)))
Z=m(p(2,-4),inv(m(D,add(m(p(1,1),p(1,-2)),D))))
Y=inv(p(1,-5,5))
Kp=inv(m(p(1,-1),p(1,-2)))
I=inv(p(1,-1))
L=add(p(1,-1),m(p(0,-1),I))
Fgf=add(m(L,add(A,m(p(0,-1),Z))),m(p(0,1),Kp),m(Y,add(p(0,-2),m(p(0,0,3),I),m(p(0,0,0,-1),I,I))))
print(','.join(map(str,Fgf)))
assert Fgf[:13]==[1,1,2,6,24,116,597,3058,15293,74623,356773,1678868,7805255]
assert all(a.denominator==1 for a in Fgf)
