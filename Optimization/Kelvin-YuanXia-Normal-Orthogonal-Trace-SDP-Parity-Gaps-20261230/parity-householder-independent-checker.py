import random
import sympy as s
rng=random.Random(46844)
J=s.Matrix([[0,-1],[1,0]])
def mat(p,n,a0,a1,a):
 return s.diag(*([a0*s.eye(2)+a*J]*(p//2)+[a1*s.eye(n-p)]))
def F(c,v,u,w,k):
 if c>=-v:return c*w+v*u+(c+v)*k
 if u%2==0:return c*w+v*u
 return c*w+v*(u-1)-v*v/c
checks=0
for n in range(1,10):
 for p in range(0,n+1,2):
  for q in range(0,n+1,2):
   for _ in range(5):
    a0,a1,b0,b1=map(s.Integer,[rng.randint(-4,4) for _ in range(4)])
    a,b=map(s.Integer,[rng.randint(1,4) for _ in range(2)])
    A=mat(p,n,a0,a1,a);B=mat(q,n,b0,b1,-b);v=a*b
    assert A.shape==B.shape==(n,n)
    c=(a1-a0)*(b1-b0);C0=n*a0*b0+(n-p)*(a1-a0)*b0+(n-q)*(b1-b0)*a0
    u=max(p+q-n,0);w=max(n-p-q,0);k=min(p,q,n-p,n-q)
    X=s.eye(n)
    for z in range(3):
      t=s.Matrix([rng.randint(-3,3) for i in range(n)])
      if t.dot(t):X=X*(s.eye(n)-2*t*t.T/t.dot(t))
    assert X.T*X==s.eye(n)
    value=s.trace(A*X*B*X.T)
    assert C0-F(-c,v,u,w,k)<=value<=C0+F(c,v,u,w,k)
    checks+=1
print(checks,'rational Householder orthogonal range checks PASS')
