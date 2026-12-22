"""Exact evaluation checks of the three algebraic bivariate formulae."""
from mesh_counters import dist, mask, MASKS
N=7
def add(a,b):return [x+y for x,y in zip(a,b)]
def neg(a):return [-x for x in a]
def scale(a,k):return [k*x for x in a]
def mul(a,b):return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(N+1)]
zero=[0]*(N+1);one=[1]+[0]*N;x=[0,1]+[0]*(N-1)
def div(a,b):
 assert b[0]==1
 c=zero.copy()
 for i in range(N+1):c[i]=a[i]-sum(b[j]*c[i-j] for j in range(1,i+1))
 return c
def iterate(f):
 y=zero
 for _ in range(N+1):y=f(y)
 assert y==f(y)
 return y
S=iterate(lambda y:add(x,add(mul(x,y),mul(y,y))))
B=[v//2 for v in add(S,neg(x))]
assert scale(B,2)==add(S,neg(x))
counts={name:dist(N,(1,2),mask(MASKS[name])) for name in ('S81–S84','S97–S100','S105–S108')}
for q in range(N+1):
 X=scale(x,q)
 P=div(mul(X,S),add(one,neg(mul(add(one,S),add(X,B)))))
 H81=div(add(x,P),add(one,neg(add(x,B))))
 H97=iterate(lambda y:add(x,add(mul(X,y),mul(y,y))))
 K=[S[i]*q**i for i in range(N+1)]
 H105=iterate(lambda y:add(mul(K,mul(y,y)),mul(x,mul(add(one,y),add(one,K)))))
 for name,H in zip(counts,(H81,H97,H105)):
  for n in range(1,N+1):
   assert H[n]==sum(v*q**k for k,v in counts[name][n].items()),(name,n,q)
print('PASS three explicit generating-function expressions, exact evaluation q=0..7 and n=1..7')
