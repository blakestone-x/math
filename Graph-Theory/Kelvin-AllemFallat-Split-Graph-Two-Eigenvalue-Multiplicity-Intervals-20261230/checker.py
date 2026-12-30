from fractions import Fraction as F
from itertools import combinations
def outer(a,b): return [[x*y for y in b] for x in a]
def matadd(A,B): return [[a+b for a,b in zip(r,s)] for r,s in zip(A,B)]
def scale(A,d): return [[d*x for x in r] for r in A]
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def zero(n): return [[F(0) for j in range(n)] for i in range(n)]
def verify(V,W,D,H,exp):
    s,t=len(V),len(V[0]);h=len(W);B=[[u*v for v in row] for (_,u),row in zip(D,V)]
    C=zero(t)
    for (d,_),v in zip(D,V):C=matadd(C,scale(outer(v,v),-d))
    for i in range(h):
        for j in range(h):C=matadd(C,scale(outer(W[i],W[j]),H[i][j]))
    A=[[D[i][0] if i==j else F(0) for j in range(s)]+B[i] for i in range(s)]
    A += [[B[i][j] for i in range(s)]+C[j] for j in range(t)]
    n=s+t
    assert all(A[i][j]==A[j][i] for i in range(n) for j in range(n))
    assert all(dot(A[i],A[j])==(i==j) for i in range(n) for j in range(n))
    assert all(C[j][k] for j,k in combinations(range(t),2))
    assert all(bool(B[i][j])==bool(V[i][j]) for i in range(s) for j in range(t))
    assert (n+sum(A[i][i] for i in range(n)))/2==exp
    return n*n
D=[(F(3,5),F(4,5)),(F(5,13),F(12,13))]
# covered: complete split K4 join 2 independent vertices. all p=2,3,4
V=[[F(1,2)*i for i in x] for x in [[1,1,1,1],[1,1,-1,-1]]]
W=[[F(1,2)*i for i in x] for x in [[1,-1,1,-1],[1,-1,-1,1]]]
checks=0
for r in range(3):
    H=[[F(1 if i<r else -1) if i==j else F(0) for j in range(2)] for i in range(2)]
    checks+=verify(V,W,D,H,2+r)
# uncovered: disjoint two-element clique neighborhoods for two independent vertices
V=[[F(3,5),F(4,5),F(0),F(0)],[F(0),F(0),F(3,5),F(4,5)]]
W=[[F(-4,5),F(3,5),F(0),F(0)],[F(0),F(0),F(-4,5),F(3,5)]]
checks+=verify(V,W,D,[[F(0),F(1)],[F(1),F(0)]],3)
print("4 rational involutions; square entry identities",checks,"; all clique offdiagonals and cross patterns; spectra (+ ranks covered 2,3,4; uncovered 3).")
