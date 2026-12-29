from math import comb

def power_sum(m,N):
 s=[N]
 for r in range(1,m+1):
  v=(N+1)**(r+1)-1-sum(comb(r+1,j)*s[j] for j in range(r))
  assert v%(r+1)==0
  s.append(v//(r+1))
 return s[m]
count=0
for m in range(2,202,2):
 k=(13*(m+1)+11)//12;t=3000*(m+1);K=k*t
 C=2*k*(power_sum(m,K+t-1)+power_sum(m,K-t-1))-2*(2*k+m)*power_sum(m,K-1)
 assert C<0,(m,k,t,C)
 if m<=10:print(m,k,2*k-1,2*k*t,C)
 count+=1
print('explicit exact negatives',count)
ct=0
for m in range(2,32,2):
 k=(13*(m+1)+11)//12
 for t in range(1,12):
  K=k*t
  C=sum(k*((s+t)**m+(s-t)**m-2*s**m)-m*s**m for s in range(-K+1,K))
  R=2*k*(power_sum(m,K+t-1)+power_sum(m,K-t-1))-2*(2*k+m)*power_sum(m,K-1)
  assert C==R
  ct+=1
print('direct residue checks',ct)

# Independent lattice-point direct coefficient check for nested triangle/parallelogram.
# P and Q: x coordinate a + horizontal unit, shared base y=0,
# Q is parallelogram above+below with lower vertex (a+1,-1).
for m,a,b,c,kbad,expected in [(2,1,2,-2,2,-3),(4,1,2,-3,3,-46),(6,2,3,-4,4,-5450)]:
 l=b-a;v=c-a
 E=[]
 for n in range(m+3):
  # Q\\P at n=0 empty, n>=1 upper triangle y>0, x∈[an,(a+1)n-y].
  E.append(sum((l*x+v*y)**m for y in range(1,n+1) for x in range(a*n,(a+1)*n-y+1)))
 H=[sum((-1)**(j-i)*comb(m+3,j-i)*E[i] for i in range(j+1)) for j in range(m+3)]
 assert H[kbad]==expected,(m,H)
 print('monotonicity',m,H)

