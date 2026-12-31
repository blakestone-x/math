from math import comb
from heapq import heappush,heappop
kernels=[(4,6),(4,18),(5,0),(6,15),(6,21),(7,15),(8,0),(8,12)]
D={(0,0):(0,())};Q=[(0,0,0)]
while Q:
 u,a,b=heappop(Q)
 if D[a,b][0]!=u:continue
 for k,c in kernels:
  key=((a+c//3)%8,(b+k)%5);cand=u+k
  if cand<D.get(key,(10**9,()))[0]:
   D[key]=(cand,D[a,b][1]+((k,c),));heappush(Q,(cand,*key))
exact=0;rem=[]
print('n,C,d,lower,upper,construction')
for n in range(1,240,6):
 C=comb(n,2);c=C%24;d=(comb(n,4)-2*C//3)%5
 if d==0:lo=0 if c==0 else 10
 if d==1:lo=6 if c in (15,21) else 11
 if d==2:lo=7 if c==15 else 12
 if d==3:lo=8 if c in (0,12) else 13
 upper0,j,s=min((6*j+2*s,j,s) for j in range(40) for s in range(100) if s!=1 and (C-21*j+3*s)%24==0 and (6*j+2*s-d)%5==0)
 upper,ks=D[c//3,d]
 if upper0<upper:upper,ks=upper0,(('mixed',j,s),)
 assert upper>=lo
 if lo==upper:exact+=1
 else:rem.append((n,c,d,lo,upper,ks))
 print(n,c,d,lo,upper,ks,'EXACT' if lo==upper else '',sep=',')
assert exact==20 and len(rem)==20
print('exact',exact,'remaining',len(rem))
