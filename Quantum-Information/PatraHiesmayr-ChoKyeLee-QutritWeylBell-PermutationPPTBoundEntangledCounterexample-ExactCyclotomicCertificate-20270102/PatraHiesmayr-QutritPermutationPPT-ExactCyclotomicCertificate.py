from itertools import combinations,product
from collections import Counter
from fractions import Fraction
Z=(0,0);ONE=(1,0);W=[ONE,(0,1),(-1,-1)]
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def neg(x):return (-x[0],-x[1])
def sub(x,y):return add(x,neg(y))
def mul(x,y):
 a,b=x;c,d=y
 return (a*c-b*d,a*d+b*c-b*d)
def conj(x):a,b=x;return (a-b,-b)
def sc(a,x):return(a*x[0],a*x[1])
def real(x): assert x[1]==0,x;return x[0]
V=list(product(range(3),repeat=2))
A=[]
for x,z in V:
 M=[[Z for j in range(3)] for i in range(3)]
 for j in range(3):M[(2*x-j)%3][j]=W[2*z*(x-j)%3]
 assert all(M[i][j]==conj(M[j][i]) for i in range(3) for j in range(3))
 A.append(M)
mins=[10**20]*3;hist=Counter();count=0
for spike in range(9):
 for M in combinations([i for i in range(9) if i!=spike],3):
  p=[66]*9;p[spike]=325
  for i in M:p[i]=115
  H=[[Z for j in range(3)]for i in range(3)]
  for m in range(9):
   for i in range(3):
    for j in range(3): H[i][j]=add(H[i][j],sc(p[m],A[m][i][j]))
  assert all(H[i][j]==conj(H[j][i]) for i in range(3) for j in range(3))
  u,v,w=map(real,[H[i][i] for i in range(3)])
  a,b,c=H[0][1],H[0][2],H[1][2]
  d1=u;d2=u*v-real(mul(a,conj(a)))
  d3=u*v*w-u*real(mul(c,conj(c)))-v*real(mul(b,conj(b)))-w*real(mul(a,conj(a)))+real(add(mul(mul(a,c),conj(b)),conj(mul(mul(a,c),conj(b)))))
  assert d1>0 and d2>0 and d3>0,(spike,M,d1,d2,d3)
  mins=[min(a,b) for a,b in zip(mins,[d1,d2,d3])];hist[d3]+=1;count+=1
print('PASS',count,'placements, minima',mins,'det histogram',sorted(hist.items()))
a,b,c=Fraction(1,10),Fraction(13,20),Fraction(5,4)
assert a+b+c==2 and b*c>=(1-a)**2
p=[Fraction(325,1000),*([Fraction(66,1000)]*5),*([Fraction(115,1000)]*3)]
# medium row2, low shift1. Witness diagonal a-2,a+1,a+1,c,c,c,b,b,b.
val=(a-2)*p[0]+(a+1)*sum(p[1:3])+c*sum(p[3:6])+b*sum(p[6:9])
print('witness',val);assert val==Fraction(-11,20000)
