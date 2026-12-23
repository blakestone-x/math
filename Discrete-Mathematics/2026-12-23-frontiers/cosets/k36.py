import itertools as I
from functools import lru_cache
S=range(3); W=range(4)
def mk(i,h,z):return i*12+h*3+z
ts=[tuple(mk(i,h,z) for z in S) for i in S for h in W]
ts+=[(mk(0,a^b,(-c-d)%3),mk(1,a,c),mk(2,b,d)) for a,b,c,d in I.product(W,W,S,S)]
U=frozenset(range(36))
Q=frozenset({3,6,9})
opts=[[t for t in ts if x in t] for x in U]
@lru_cache(maxsize=200000)
def solve(V):
 if not V:return ()
 best=None
 for v in V:
  opts0=[t for t in opts[v] if V.issuperset(t)]
  if not opts0:return None
  if best==None or len(opts0)<len(best):best=opts0
 for t in best:
  s=solve(V.difference(t))
  if s is not None:return (t,)+s
def sol():
 z1=((0,1,2),(0,1,2),(0,2,1))
 z2=((0,1,2),(1,0,2),(2,0,1))
 a=[(mk(0,(i+1)^(j+1),(-z1[i][j]-z2[j][i])%3),mk(1,i+1,z1[i][j]),mk(2,j+1,z2[j][i])) for i,j in I.product(S,S)]
 a+= [(12,13,14),(24,25,26)]
 assert U.difference(*a)==Q
 return a
def split(a):
 for n in range(1,6):
  for b in I.combinations(a,n):
   c=[t for t in a if t not in b]
   bb=solve(U.difference(*c))
   if bb==None:continue
   cc=solve(U.difference(*b))
   if cc==None:continue
   print('WIN',b,c,bb,cc);return True
 return False
if __name__=='__main__':
 a=sol()
 print(a,split(a))
