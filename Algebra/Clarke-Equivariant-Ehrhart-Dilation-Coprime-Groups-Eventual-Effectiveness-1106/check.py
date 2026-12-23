from math import comb
h=[1,1,0,1,1]; v=[1,-1,2,-1,1]
def L(k):return sum(x*comb(k+6-j,6) for j,x in enumerate(h) if k>=j)
def N(k):return sum(v[j]*sum((-1)**a*comb(3+a-1,a)*comb(4+k-j-a-1,k-j-a) for a in range(k-j+1)) for j in range(len(v)) if k>=j)
D=[0]*8
for a in range(5):
 for b in range(4):D[a+b]+=(-1)**a*comb(4,a)*comb(3,b)
rows=[]
for i in range(1,7):
 for e in [-1,1]:
  vals=[]
  for r in range(7):
   m=3+2*r
   A=sum((-1)**a*comb(7,a)*L(m*(i-a)) for a in range(i+1))
   B=sum(D[a]*N(m*(i-a)) for a in range(i+1))
   assert (A+e*B)%2==0
   vals.append((A+e*B)//2)
  row=[]
  while vals:
   row.append(vals[0]); vals=[b-a for a,b in zip(vals,vals[1:])]
  assert min(row)>=0
  rows.append(row)
  print(i,e,row)
print('min', [min(x[j] for x in rows) for j in range(7)])
