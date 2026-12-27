from itertools import product,combinations
from sympy import Matrix, Rational
L=(125,45,75,10,27,120,34,43,80)
sig=(1,-1,-1,1,-1,1,1,-1,-1)
m=(1,4,3,1,3,2,12,3,3)
c=(1,-1,-1,1,-1,-1,-1,2,1)
u=(37,-9,15,-9,-11,-61,-39,25)
a=(-1,-2,-1,-2,-2,-2,4,2,2,3,4,-1,3,2,-2,-3,-1,0,2,1,-2,2,1,-2,-6,2,5,-2)
assert len(a)==28 and sum(m)==32 and sum(x*y for x,y in zip(m,sig))==0
X=list(product((1,-1), repeat=8))
def quad(x): return sum(v*x[i]*x[j] for v,(i,j) in zip(a,combinations(range(8),2)))
def dot(x): return sum(i*j for i,j in zip(u,x))
assert [quad(X[k]) for k in L]==[24*s for s in sig]
assert max(abs(quad(x)) for x in X if x not in [X[k] for k in L] and tuple(-t for t in x) not in [X[k] for k in L])==20
assert all(sum(X[k])%4==0 for k in L)
assert min(abs(dot(x)) for x in X)==abs(dot(X[11]))==2
assert [dot(X[k])*v for k,v in zip(L,m)]==[48*s*t for s,t in zip(sig,c)]
S=Matrix([X[k] for k in L])
assert S[:8,:].det()==-256 and S.T*Matrix(c)==Matrix.zeros(8,1)
assert Matrix([[x*y for x in X[k] for y in X[k]] for k in L]).rank()==9
M=sum((Rational(w*s,32)*(Matrix(X[k])*Matrix(X[k]).T) for k,s,w in zip(L,sig,m)),Matrix.zeros(8,8))
assert M*Matrix(u)==Matrix.zeros(8,1)
print('All integer and rational tests pass, rank M =',M.rank())
