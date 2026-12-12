from math import factorial
p=5
def zero():return [[0]*p for _ in range(p)]
def mul(a,b):
 c=zero()
 for i in range(p):
  for j in range(p-i):
   for k in range(p):
    for l in range(p):c[i+j][(k+l)%p]=(c[i+j][(k+l)%p]+a[i][k]*b[j][l])%p
 return c
def add(a,b):return [[(v+w)%p for v,w in zip(ar,br)]for ar,br in zip(a,b)]
def scale(a,v):return [[v*z%p for z in row]for row in a]
def comp(a,b):
 c=zero()
 for row in reversed(a):
  c=mul(c,b);c[0]=[(v+w)%p for v,w in zip(c[0],row)]
 return c
one=zero();one[0][0]=1
x=zero();x[1][0]=1
xw=zero();xw[1][1]=1
f=[[0,0,0,0,0],[0,1,0,0,0],[1,0,0,0,0],[1,1,1,0,4],[0,3,3,0,4]]
g=x
for _ in range(4):g=comp(f,g)
e=one;power=one
for k in range(1,p):
 power=mul(power,g);e=add(e,scale(power,pow(factorial(k),-1,p)))
assert mul(xw,e)==f
print('PASS exact fixed-point polynomial identity in F5[W,x]/(W^5-1,x^5)')
for m in range(1,5):
 row=[factorial(r)*sum(c*pow(k,m,p) for k,c in enumerate(f[r]))%p for r in range(p)]
 assert 3 not in row
 print('m mod4 =',m%4,':',row)
row=[factorial(r)*sum(f[r])%p for r in range(p)]
assert row==[0,1,2,2,0]
print('initial m=0:',row)
print('PASS modulo-five exclusion: four classes for every m>=1 and all initial terms')
