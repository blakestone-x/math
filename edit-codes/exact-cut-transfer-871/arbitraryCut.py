from itertools import permutations, product
from cutTransfer import ed
def rename(w,p):return ''.join(p[int(c)] for c in w)
def split(X,Y,xcut,ycut,p):
 u,v=X[:xcut],X[xcut:];z,t=Y[:ycut],Y[ycut:]
 def side(u,v,z,t):
  return min(ed(u[:len(u)-m],z)+ed(u[len(u)-m:],rename(t[:n],p))+ed(v,t[n:])
             for m in range(len(u)+1) for n in range(len(t)+1))
 return min(side(u,v,z,t),side(z,t,u,v))
for A,N in [('01',3),('012',2)]:
 W=[''.join(x) for n in range(N+1) for x in product(A,repeat=n)]
 count=0
 for x in W:
  for y in W:
   for i in range(len(x)+1):
    for j in range(len(y)+1):
     for p in permutations(A):
      assert split(x,y,i,j,p)==ed(x[:i]+rename(x[i:],p),y[:j]+rename(y[j:],p));count+=1
 print('independent cuts / suffix phases',A,'maximum length',N,'equalities',count)
