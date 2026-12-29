from fractions import Fraction as F
def integ(e,a,b):return (b**(e+1)-a**(e+1))/(e+1)
count=0
for n in range(2,9):
 for p in range(2,9):
  for k in range(5):
   for a,b in [(F(1,5),F(3,5)),(F(2,7),F(5,7))]:
    # f=r^p/p, h'(t)=t^k; cancel the unit-ball volume.
    left=n*F(1,p**(2*k))*integ((p-2)*(n-1)+2*(p-1)+(n-1)+2*p*k,a,b)
    right=n*F(1,p**(2*k))*integ((p-1)*n+(p-1)+2*p*k,a,b)
    assert left==right
    count+=1
print(count,"exact radial cofactor/level-volume energy integrals")
