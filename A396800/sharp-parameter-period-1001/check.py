from math import prod
from bell import coefficients
cases=[(2,1,1,25),(2,2,4,25),(2,3,8,25),(2,4,16,25),(3,1,3,25),(3,2,9,25),(3,3,27,25),(3,4,81,25),(5,1,25,23),(5,2,125,23),(7,1,49,45)]
for p,r,U,N in cases:
 m=p**r
 for d in [1,2,3,5]:
  assert coefficients(d,N,m)==coefficients(d+U,N,m)
 if U>1:
  t=U//p;a=coefficients(t,N,m)
  witnesses=[n for n in range(1,N+1)if (a[n]-n)%m]
  assert witnesses
  print('PASS shift',p,r,'U',U,'d=1,2,3,5 through',N,'U/p witness',witnesses[0],flush=True)
 else:print('PASS shift',p,r,'U',U,'d=1,2,3,5 through',N,flush=True)
print('ALL CHECKS PASS')
