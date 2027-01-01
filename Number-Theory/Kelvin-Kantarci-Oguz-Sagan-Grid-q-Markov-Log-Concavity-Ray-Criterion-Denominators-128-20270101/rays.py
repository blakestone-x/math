from math import gcd
from collections import Counter
def plus(*parts): # sequence, shift; duplicate summands possible
 out=[0]*max(len(a)+k for a,k in parts)
 for a,k in parts:
  for i,x in enumerate(a):out[i+k]+=x
 while len(out)>1 and out[-1]==0:out.pop()
 return out
def step(A,B,g):
 if g:return plus((A,1),(A,2),(A,2),(A,3),(A,4),(B,0),(B,1)),plus((A,1),(A,2),(B,0))
 return plus((A,1),(A,2),(B,0)),plus((A,1),(B,0))
def matrow(x,y,a,b):
 # a/q requires Laurent q^-1 for initial I first entry; instead original row recurrence
 for i in range(x):
  g=(i+1)*y//x>i*y//x
  if g:a,b=plus((a,1),(a,2),(a,2),(a,3),(a,4),(b,1),(b,2)),plus((a,0),(a,1),(b,0))
  else:a,b=plus((a,1),(a,2),(b,1)),plus((a,0),(b,0))
 return a,b
def lc(a):return all(x>0 for x in a) and all(a[i]**2>=a[i-1]*a[i+1]for i in range(1,len(a)-1))
def square(a):
 p=[0]*(2*len(a)-1)
 for i,x in enumerate(a):
  for j in range(i,len(a)):
   p[i+j]+=x*a[j]*(1 if i==j else 2)
 return p
def check(x,y):
 a,b=matrow(x,y,[1],[0])
 c,d=matrow(x,y,[0],[1])
 T=plus((a,0),(d,0)); m=x+y # degree T=2(x+y)
 assert len(T)==2*m+1 and T[0]==T[-1]==1
 Tlo=T.copy();Tlo[m]-=2
 Thi=T.copy();Thi[m]+=2
 if lc(b) and lc(Tlo) and lc(Thi):return 1
 P=square(T);Plo=P.copy();Plo[2*m]-=4
 if lc(b) and lc(T) and lc(P) and lc(Plo):return 2
 return 0
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 70
c=Counter();fail=[]
for x in range(1,N+1):
 for y in range(x+1):
  if gcd(x,y)!=1:continue
  k=check(x,y);c[k]+=1
  if not k:fail.append((x,y))
 print(x,c,flush=True) if x%10==0 else None
print('TOTAL',N,c,'uncovered',fail)

if N==128:
 assert c==Counter({1:5017,2:2,0:4}) and fail==[(1,0),(1,1),(2,1),(3,2)]
