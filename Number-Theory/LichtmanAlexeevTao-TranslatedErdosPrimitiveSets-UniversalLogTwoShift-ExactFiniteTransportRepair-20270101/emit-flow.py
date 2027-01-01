from fractions import Fraction as F
from functools import lru_cache
from collections import deque
S=10**16
N=500
K=200
def const(n):return (n*S,n*S)
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 v=[x*y for x in a for y in b]
 return min(v)//S,-(-max(v)//S)
def div(a,b):
 assert b[0]>0
 # denominator positive; multiply by reciprocal interval
 return mul(a,(S*S//b[1],-(-S*S//b[0])))
def rat(x):
 return (x.numerator*S//x.denominator,-(-x.numerator*S//x.denominator))
def series(z):
 a=sum(2*z**(2*j+1)/F(2*j+1) for j in range(22))
 tail=2*z**45/(45*(1-z*z))
 return rat(a)[0],rat(a+tail)[1]
b=series(F(1,3))
@lru_cache(None)
def log(n):
 k=n.bit_length()-1
 z=F(n-2**k,n+2**k)
 return add(mul(const(k),b),series(z))
@lru_cache(None)
def pp(n):
 for p in range(2,n+1):
  if n%p==0:
   q=n
   while q%p==0:q//=p
   return p if q==1 else 0
 return 0
assert sub(add(div(log(2),const(4)),div(log(4),const(16))),add(div(log(3),const(9)),div(log(5),const(25))))[0] > S//20
assert log(1000)[0]>6*S and log(500)[1]<7*S
L={m:log(m) for m in range(2,N+1)}
w={m:div(const(1),mul(const(m),add(L[m],b))) for m in L}
# (1+d+d^2), d=2^-s-3^-s; polynomial coefficients
poly={1:1,2:1,3:-1,4:1,6:-2,9:1}
cap={}
for m in L:
 A=add(L[m],b); C=(0,0)
 for n in range(2,K+2):
  for q,c in poly.items():
   X=add(L[m],log(n*q))
   t=div(mul(const(c*(-1)**n),log(n)),mul(const(n*q),mul(X,add(X,b))))
   C=add(C,t)
 C=mul(A,C)
 if pp(m)==m:
  E=(0,0)
  for j in range(2,31):
   E=add(E,div(A,mul(const(j*m**(j-1)),add(mul(const(j),L[m]),b))))
  E=add(E,rat(F(1,m**29*(m-1)))) # geometric upper bound for the omitted prime-power terms
  C=sub(C,E)
 cap[m]=mul(w[m],C)
out={}; edges=[]
for n in L:
 if pp(n)==n:continue
 out[n]=w[n][1]
 for m in range(2,n):
  if n%m:continue
  p=pp(n//m)
  if p:
   val=mul(w[n],div(log(p),L[n]))
   if m==p and pp(n)==p:val=mul(const(2),val)
   cap[m]=add(cap[m],val)
  edges.append((n,m))
assert min(v[0] for v in cap.values())>=0
M=2*N+2; G=[[] for _ in range(M)]; src=0;sink=2*N+1
def edge(a,b,c):
 G[a].append([b,c,len(G[b])]);G[b].append([a,0,len(G[a])-1])
for n,v in out.items():edge(src,n,v)
for n,m in edges:edge(n,N+m,out[n])
for m,v in cap.items():edge(N+m,sink,v[0]-10**8)
flow=0
while True:
 lev=[-1]*M;lev[src]=0;Q=deque([src])
 while Q:
  a=Q.popleft()
  for b,c,i in G[a]:
   if c and lev[b]<0:lev[b]=lev[a]+1;Q.append(b)
 if lev[sink]<0:break
 idx=[0]*M
 def dfs(a,x):
  if a==sink:return x
  while idx[a]<len(G[a]):
   e=G[a][idx[a]];b,c,i=e
   if c and lev[b]==lev[a]+1:
    y=dfs(b,min(x,c))
    if y:e[1]-=y;G[b][i][1]+=y;return y
   idx[a]+=1
  return 0
 while True:
  v=dfs(src,10**30)
  if not v:break
  flow+=v
print('N,K,S',N,K,S,'min cap',min(v[0] for v in cap.values()),'total supply',sum(out.values()),'flow',flow,'slack',sum(v[0]-10**8 for v in cap.values())-sum(out.values()))
assert flow==sum(out.values())

import json
json.dump({"S":S,"N":N,"supplies":sorted(out.items()),"caps":[[m,v[0]-10**8] for m,v in sorted(cap.items())],"flows":[[n,v-N,G[v][i][1]] for n in sorted(out) for v,c,i in G[n] if N<v<=2*N and G[v][i][1]>0]},open("flow.json","w"),separators=(",",":"))
