# Exact universal d-iterate via (I+N)^d, over Q[d][x]/x^7.
import sympy as S
from math import factorial
D=S.Symbol('d')
N=6
zero=lambda:[S.Integer(0)]*(N+1)
def mul(a,b):
 c=zero()
 for i in range(N+1):
  for j in range(N+1-i):c[i+j]+=a[i]*b[j]
 return [S.expand(v)for v in c]
def comp(a,b):
 c=zero()
 for v in reversed(a):c=mul(c,b);c[0]+=v
 return [S.expand(v)for v in c]
def scaled(a,k):return [S.expand(v*k)for v in a]
def plus(a,b):return [S.expand(v+w)for v,w in zip(a,b)]
def exponential(a):
 b=zero();b[0]=1
 for n in range(1,N+1):b[n]=S.expand(sum(k*a[k]*b[n-k]for k in range(1,n+1))/n)
 return b
x=zero();x[1]=1;f=x[:];values={1:S.Integer(1)}
for n in range(2,8):
 term=x[:];g=x[:];choose=S.Integer(1)
 for j in range(1,N+1):
  term=plus(comp(term,f),scaled(term,-1))
  choose=S.expand(choose*(D-j+1)/j)
  g=plus(g,scaled(term,choose))
 e=exponential(g)
 values[n]=S.factor(factorial(n)*e[n-1])
 if n<=N:f[n]=S.expand(values[n]/factorial(n))
 print('a_'+str(n)+' =',values[n])
assert S.expand(values[3]-3-6*D)==0
P=21*D*(16760*D**4-17100*D**3+6890*D**2-995*D+47)
assert S.expand(values[7]-7-P)==0
print('PASS universal symbolic identities in Q[d], using binomial-d nilpotent substitution')
