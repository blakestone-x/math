from fractions import Fraction as Q
from itertools import product
def mm(A,B): return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)) for i in range(2))
def add(A,B): return tuple(tuple(A[i][j]+B[i][j] for j in range(2)) for i in range(2))
def scale(a,A):return tuple(tuple(a*x for x in row) for row in A)
def inv(A):
 a,b=A[0];c,d=A[1];det=a*d-b*c
 return ((d/det,-b/det),(-c/det,a/det))
def tr(A):return A[0][0]+A[1][1]
def psd(A):
 a,b=A[0];c,d=A[1]
 return b==c and a>=0 and d>=0 and a*d>=b*c
def gram(a,b,c):return ((Q(a*a),Q(a*b)),(Q(a*b),Q(b*b+c*c)))
I=((Q(1),Q(0)),(Q(0),Q(1)))
# Y>=I; W-Y>=0; K>=0; T=W+tK. Common spectral upper L by trace.
Ys=[add(I,gram(a,b,c)) for a,b,c in product(range(1,3),range(-1,2),range(1,3))]
Ds=[gram(a,b,c) for a,b,c in product(range(2),range(-1,2),range(2))]
Ks=Ds
checks=identities=0
for Y,D,K,t,s in product(Ys,Ds,Ks,[Q(0),Q(1,2),Q(1)],[Q(0),Q(2)]):
 T=add(add(Y,D),scale(t,K));L=tr(T)
 Y_s=add(Y,scale(s,I)); T_s=add(T,scale(s,I));Yi=inv(Y_s);Ti=inv(T_s)
 J=add(D,scale(t,K))
 R=mm(mm(mm(mm(Ti,J),Yi),J),Ti)
 # Bregman formula for resolvent: Y^-1-T^-1+T^-1(Y-T)T^-1
 exact=add(add(Yi,scale(-1,Ti)),scale(-1,mm(mm(Ti,J),Ti)))
 assert R==exact and psd(R)
 identities+=1
 # m=1, M<=L, denominator pointwise bound (m+s)^2/(L+s)^5
 val=tr(mm(K,R)); rhs=t*t*(1+s)**2/(L+s)**5*tr(mm(mm(K,K),K))
 assert val>=rhs
 checks+=1
cubics=0
for i,j in product(range(41),repeat=2):
 a,b=Q(i,7),Q(j,7)
 assert (a+b)**3<=4*(a**3+b**3)
 cubics+=1
print('exact resolvent identities',identities,'exact curvature lower bounds',checks,'cubic-splitting checks',cubics)
