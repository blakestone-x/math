import sympy as sp
from sympy.polys.domains import GF
A,B,C,u,rho=sp.symbols('A B C u rho')
F=GF(2).frac_field(A,B,C,u,rho); A,B,C,u,rho=F.gens
zero=F.zero;one=F.one
# Quaternion D bits: 0=1, 1=i, 2=j, 3=k=ij.
# i²+i=A, j²=B, ji=(i+1)j.
dtab=[
 [[[0,one]],[[1,one]],[[2,one]],[[3,one]]],
 [[[1,one]],[[0,A],[1,one]],[[3,one]],[[2,A],[3,one]]],
 [[[2,one]],[[2,one],[3,one]],[[0,B]],[[0,B],[1,B]]],
 [[[3,one]],[[2,A]],[[1,B]],[[0,A*B]]],
]
# H=D⊕tD, t²+t=C. index=(t degree)*4+D basis
Z=(zero,)*8
def basis(k):
 out=list(Z);out[k]=one;return tuple(out)
ONE=basis(0);i=basis(1);j=basis(2);k=basis(3);t=basis(4)
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def sc(a,x):return tuple(a*b for b in x)
def mul(x,y):
 out=list(Z)
 for a,xa in enumerate(x):
  for b,yb in enumerate(y):
   if not xa or not yb:continue
   power=a//4+b//4
   for idx,coeff in dtab[a%4][b%4]:
    v=xa*yb*coeff
    if power<2:out[4*power+idx]+=v
    else:out[4+idx]+=v;out[idx]+=C*v
 return tuple(out)
def star(x):
 # quaternion conjugation i -> i+1, j,k fixed; t -> t+1
 out=list(Z)
 for a,v in enumerate(x):
  ds=[a%4] + ([0] if a%4==1 else [])
  ts=[a//4] + ([0] if a//4==1 else [])
  for d in ds:
   for tt in ts:out[4*tt+d]+=v
 return tuple(out)
def mm(X,Y):
 def sm(L):
  x=Z
  for a in L:x=add(x,a)
  return x
 return [[sm(mul(X[i][k],Y[k][j]) for k in range(len(Y))) for j in range(len(Y[0]))] for i in range(len(X))]
def adj(X):return list(map(list,zip(*[[star(x) for x in row] for row in X])))
def ma(X,Y):return [[add(a,b) for a,b in zip(x,y)] for x,y in zip(X,Y)]
h=add(i,t);a=ONE;b=j;d=sc(one/B,k);c=k
Ah=[[Z,ONE],[ONE,Z]]; assert mm(Ah,Ah)==[[ONE,Z],[Z,ONE]]
assert star(h)==h and star(j)==j and star(k)==k
def check(m,noncentral):
 gamma=rho/B
 if noncentral:
  e=add(sc(m/B,j),h);f=add(add(sc(m+A,ONE),sc(gamma+one,k)),j)
  target=add(add(sc(u,ONE),k),sc(rho,h))
 else:
  e=sc(m/B,j);f=sc(m+A,ONE);target=sc(u,ONE)
 P=[[b,c],[d,e]];D0=[[Z,f],[f,Z]]
 G=[Ah[0]+P[0],Ah[1]+P[1],adj(P)[0]+D0[0],adj(P)[1]+D0[1]]
 assert adj(G)==G
 S=ma(D0,mm(mm(adj(P),Ah),P))
 w=add(mul(t,j),sc(gamma,k)) if noncentral else Z
 e2=add(sc(m,ONE),k) if noncentral else sc(m,ONE)
 assert S==[[ONE,w],[star(w),e2]]
 M=[[ONE,Z],[star(w),ONE]]
 assert mm(mm(M,S),adj(M))==[[ONE,Z],[Z,target]]
check(u,False)
gamma=rho/B
m=u+C*B+gamma*gamma*A*B+gamma*B
check(m,True)
print('PASS char2 symbolic quaternion multiplication, unitary involution, scalar and normalized noncentral Schur complements, congruence to prescribed r.')

