from collections import Counter
from itertools import permutations
def minE(k,w):
    a,b=divmod(w,k)
    return a*w+(a+1)*b
for k in (2,3):
  H=4*(k-1);J=134-4*k-H-2
  best=[]
  for M in range(40,56,2):
    T=17*M
    X=minE(19,M)-M
    val,h,g=min((minE(2,h)+minE(H,g)+minE(J,T-h-g)-M*(2*M+15),h,g)
      for h in range(2*M+1) for g in range(max(0,2*X-2*h),min(H*M,T-h)+1))
    assert val>=60
    best.append((M,val))
  print("slot optimum",k,best)
def test(S):
  def sub(p,q):return p[0]-q[0],p[1]-q[1]
  def sig(p,q,Z):
    a,b=sub(q,p)
    x,y=sub(Z,p)
    return a*x+b*y,a*y-b*x
  B=[(p,q) for p,q in permutations(S,2) if sig(p,q,q)[0]==1]
  F=Counter(sig(p,q,z) for p,q in B for z in S if z not in [p,q])
  C=Counter()
  for (p,q),(r,s) in permutations(B,2):
    a,b=sub(s,r)
    n=0
    for z in S:
      x,y=sig(p,q,z)
      n+=((r[0]+a*x-b*y,r[1]+b*x+a*y) in S)
    C[n]+=1
  M=len(B)
  assert sum(v*v for v in F.values())-M*(2*M+len(S)-4)==sum((j-4)*f for j,f in C.items())
  return sum(C.values())
print("oriented directed-base pairs tested",sum(test({(x,y) for x in range(a) for y in range(b)}) for a in range(2,6) for b in range(2,6)))
