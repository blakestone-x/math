import sympy as sp
A,B,m,t,b,u,v1,v2,v3=sp.symbols('A B m t b u v1 v2 v3', nonzero=True)
Z=(0,0,0,0); ONE=(1,0,0,0)
def sc(a,x):return tuple(sp.cancel(a*c) for c in x)
def add(x,y):return tuple(sp.cancel(a+c) for a,c in zip(x,y))
def neg(x):return sc(-1,x)
def mul(x,y):
 a,x1,x2,x3=x; c,y1,y2,y3=y
 return tuple(sp.cancel(f) for f in (
 a*c+A*x1*y1+B*x2*y2-A*B*x3*y3,
 a*y1+x1*c-B*x2*y3+B*x3*y2,
 a*y2+x2*c+A*x1*y3-A*x3*y1,
 a*y3+x3*c+x1*y2-x2*y1))
def star(x):return tuple(sp.cancel((1 if i==0 else -1)*sp.sympify(v).subs(t,-t)) for i,v in enumerate(x))
def mm(X,Y):
 def s(xs):
  a=Z
  for x in xs:a=add(a,x)
  return a
 return [[s(mul(X[i][k],Y[k][j]) for k in range(len(Y))) for j in range(len(Y[0]))] for i in range(len(X))]
def adj(X):return list(map(list,zip(*[[star(x) for x in row] for row in X])))
def ma(X,Y):return [[add(u,v) for u,v in zip(a,c)] for a,c in zip(X,Y)]
def mn(X):return [[neg(v) for v in a] for a in X]
def eq(X,Y):return all(all(all(sp.cancel(v-w)==0 for v,w in zip(x,y)) for x,y in zip(a,c)) for a,c in zip(X,Y))
i=(0,1,0,0);j=(0,0,1,0);k=mul(i,j)
lam=-1/(2*B)
a=i; bb=j; d=sc(lam,k); c=k; e=sc(m/(2*B),j); f=sc(-(m/(2*A)-sp.Rational(1,2)),i)
VV=(0,v1,v2,v3); z=add(sc(t*b,ONE),sc(1/(2*b),VV))
# m specialized to u - scalar(z^2); then m+z²=u+tV
ms=sp.cancel(u-t*t*b*b-mul(VV,VV)[0]/(4*b*b))
def gram(v):
 return [[Z,a,bb,c],[neg(a),Z,d,e],[neg(bb),neg(d),Z,v],[neg(c),neg(e),neg(v),Z]]
G=gram(f); Gz=gram(add(f,z)); H=[[Z,a],[neg(a),Z]]; Hi=[[Z,sc(-1/A,i)],[sc(1/A,i),Z]]
C=[[bb,c],[d,e]]; D0=[[Z,f],[neg(f),Z]]
Dl=[[Z,add(f,z)],[neg(add(f,z)),Z]]
assert eq(G,adj(G)) and eq(Gz,adj(Gz))
assert eq(mm(H,Hi),[[ONE,Z],[Z,ONE]])
S=ma(D0,mn(mm(mm(adj(C),Hi),C)))
Sz=ma(Dl,mn(mm(mm(adj(C),Hi),C)))
assert eq(S,[[ONE,Z],[Z,sc(m,ONE)]])
assert eq(Sz,[[ONE,z],[neg(z),sc(m,ONE)]])
Q=[[ONE,Z],[z,ONE]]
T=mm(mm(Q,Sz),adj(Q))
assert eq(T,[[ONE,Z],[Z,add(sc(m,ONE),mul(z,z))]])
result=tuple(sp.cancel(x.subs(m,ms)) if hasattr(x,'subs') else x for x in T[1][1])
assert result==add(sc(u,ONE),sc(t,VV))
# quaternion basis multiplication checked explicitly in symbols
assert mul(i,i)==sc(A,ONE) and mul(j,j)==sc(B,ONE) and mul(j,i)==neg(k)
print('PASS: symbolic standard/unitary Gram Hermitian; inverse hyperbolic block; base Schur diag(1,m); added skew Schur; exact congruence diag(1,u+tV); quaternion basis signs.')

