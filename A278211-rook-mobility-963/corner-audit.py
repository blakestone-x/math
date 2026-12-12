from itertools import product
L=(2,3,4,4)
A=[[max(0,b-j) for j in range(4)] for b in L]
C=[[A[i][j]+A[j][i] for j in range(4)] for i in range(4)]
assert max(max(q) for q in C)==4
S=[(i,j) for i,j in product(range(4),repeat=2) if C[i][j]==4]
P=[]
for bits in product(range(2),repeat=len(S)):
 R={s for s,b in zip(S,bits) if b}
 for i in range(4):
  for t in (R,{(j,k) for k,j in R}):
   if sum(r==i and c<L[i] for r,c in t)>1:break
   if not any(r==i and c<=L[i] for r,c in t):break
  else:continue
  break
 else:P.append(sorted(R))
assert len(P)==8
print('corner occupancy-saturated cells:',S)
for q in P:print(' '.join(f'{a}{b}' for a,b in q),len(q))
