from math import comb
from fractions import Fraction as F

def spectral(p):
 d=4*p;k=2*p-1;a=p-1
 N=comb(d,k);r=comb(d,2);L=comb(3*p,p-1);U=comb(d,p-1)
 x0=F(2*comb(k,2)*comb(d-2,k-2)+(3-2*p)*k*comb(d-1,k-1)+a*a*N,p*p)
 x1=F(comb(d-2,k-1),p*p*(2*p-1))
 x2=F(2*comb(d-4,k-2),p*p)
 assert x0+(d-1)*x1+(r-d)*x2==N
 normX=x0*x0+(d-1)*x1*x1+(r-d)*x2*x2
 normW=normX-N
 assert normW==(x0-1)**2+(d-1)*(x1-1)**2+(r-d)*(x2-1)**2+N-r
 return N,r,L,U,(x0,x1,x2),normX,normW
N,r,L,U,x,normX,normW=spectral(11)
assert (N,r,L,U)==(2012616400080,946,92561040,2481256778)
assert min(x)>1 and L>=r
D=normW/(N-r)
assert D-U==F(22111054073043515898578,31148749154039)>0
assert normX/N>U
N,r,L,U,x,_,_=spectral(13)
assert N>r*U and min(x)>1
print("PASS p=11 exact spectrum, weighted and Gram violations; p=13 induction base")
print("p=13 N-rU =",N-r*U)

# Odd prime-power, parity-fixed antipodal cube p=9.
p=9;d=4*p;N=2**(d-2);R=1+comb(d,2)
U=sum(comb(d-1,j) for j in range(p))
assert (N,R,U)==(17179869184,631,32267668)
# Mod-3 polynomial indicator for every possible integer distance.
for dist in range(d+1):
 f=sum((-1)**(p-1-j)*comb(dist,j) for j in range(p) if j<=dist)
 assert f%3==int(dist%p==0)
x0=F(N,d);x2=F(2*N,d*d)
assert x0+comb(d,2)*x2==N
assert x0==F(4294967296,9) and x2==F(2147483648,81)
normX=x0*x0+comb(d,2)*x2*x2
D=(normX-N)/(N-R)
assert D-U==F(84714424555083912172,12524124175137)>0
assert normX/N>U and min(x0,x2)>1 and U>946>R
print("PASS p=9 antipodal parity cube, exact modular test and rank 631, weighted and Gram violations")
