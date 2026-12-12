"""Independent necessary-condition sieve; F_1009, primitive48th root13."""
from itertools import product
p=1009;z=13
assert pow(z,48,p)==1 and pow(z,24,p)!=1 and pow(z,16,p)!=1
Z=lambda k:pow(z,k%48,p)
assert (Z(16)-Z(8)+1)%p==0
v=[(2-Z(k)-Z(-k))%p for k in range(1,9)]
assert len({0,*v})==9 and v[7]==1
rt=(Z(4)+Z(-4))%p;assert rt*rt%p==3
C=[(Z(k)+Z(-k))%p for k in range(-4,5)]
S=[(-Z(12)*(Z(k)-Z(-k)))%p for k in range(-4,5)]
allowed={4*x%p for x in v};survivors=[]
for a,b,c in product(range(8),repeat=3):
 u,q,w=v[a],v[b],v[c]
 X=(u+w-2*q)*(2+rt)%p;Y=(u-w)%p
 n=(X*X+Y*Y+4)%p
 if (n-4*X)%p!=4*q%p:continue
 if all((n-2*X*co-2*Y*si)%p in allowed for co,si in zip(C,S)):
  survivors.append((a+1,b+1,c+1,X,Y))
assert survivors==[(8,8,8,0,0)]
print('PASS independent modular512-triple sieve: sole survivor ranks(8,8,8), doubled coordinates(0,0). Palette injective including0; triple is therefore exactly all-one and uniquely determines actual center.')
