
from itertools import permutations,combinations,combinations_with_replacement
from fractions import Fraction as F
from collections import Counter
import sympy as s
rims=[w for w in permutations(range(5)) if w[0]==0 and w[1]<w[-1]]
def vec_add(A,B):return tuple(a+b for a,b in zip(A,B))
def vec_sub(A,B):return tuple(a-b for a,b in zip(A,B))
def lin(R):
 P=[];N=[];Z=[]
 for a,b,c in R:
  if a>0:P.append((a,b,c))
  elif a<0:N.append((a,b,c))
  else:Z.append((b,c))
 for a,b,c in P:
  for d,e,f in N:Z.append((a*e-d*b,a*f-d*c))
 lo,hi=None,None
 for a,b in Z:
  if not a:
   if b<=0:return False
  elif a>0:
   r=F(-b,a);lo=r if lo is None else max(lo,r)
  else:
   r=F(-b,a);hi=r if hi is None else min(hi,r)
  if lo is not None and hi is not None and lo>=hi:return False
 return True
def choose(S,n,i=0,L=(),W=(),j=0):
 if i==6:
  if any(n in p[1:] for p in W):yield L,W
 elif i not in S:
  f=tuple(int(k==j) for k in range(3))
  yield from choose(S,n,i+1,L+(f,),W,j+1)
 else:
  for a,b in combinations_with_replacement(range(i),2):
   yield from choose(S,n,i+1,L+(vec_add(L[a],L[b]),),W+((i,a,b),),j)
def twoforms(LL,tot):
 A,B,C=tot
 return [(C*p-A*r,C*q-B*r,3*r) for p,q,r in LL]
def tests(Z,tot):
 C=tot[2]
 return [Z[0],vec_sub((0,0,C),Z[-1])]+[vec_sub(Z[i],Z[i-1]) for i in range(1,len(Z))]
counts=Counter();circles={};raw=[]
for n in range(5):
 old=tuple(i for i in range(6) if i!=n)
 for eu in combinations(range(5),2):
  if (eu[1]-eu[0])%5 not in (2,3):continue
  for rim in rims:
   w=tuple(old[i] for i in rim)
   S=set(w[i] for i in range(5) if i not in eu)
   for L,W in choose(S,n):
    counts["raw"]+=1
    tot=tuple(sum(L[i][j] for i in old) for j in range(3))
    Z=twoforms(L,tot)
    I=tests(Z,tot)
    if not lin(I):continue
    counts["order"]+=1
    A,B,C=tot
    if not lin(I+[vec_sub(vec_add(Z[a],Z[w[(j+1)%5]]),(0,0,C)) for j,a in enumerate(w)]):continue
    counts["adjacent"]+=1
    J=tuple(L[i] for i in w)
    circles.setdefault(J,[]).append((n,w,S,L,W,tot))
assert counts==Counter({"raw":29106,"order":6900,"adjacent":1277}),counts
assert len(circles)==868
print("split assignments / affine ordered / adjacent compatible / toric profiles",counts["raw"],counts["order"],counts["adjacent"],len(circles),flush=True)
spaces={tuple(tuple(row) for row in s.Matrix(J).T.rref()[0].tolist()) for J in circles}
assert len(spaces)==356

from functools import lru_cache
@lru_cache(None)
def prime(C):
 k=1
 while not s.isprime(k*2*C+1):k+=1
 # Use a prime beyond 10007 for many degree witnesses, primitive 2Cth root.
 k=max(k,10007//(2*C))
 while not s.isprime(k*2*C+1):k+=1
 p=k*2*C+1
 eta=pow(int(s.primitive_root(p)),k,p)
 assert pow(eta,C,p)==p-1
 return p,eta
def terms(J,tot):
 A,B,C=tot
 T=J[::2]+J[1::2]
 X=[(0,0,0)]
 for a,b,c in T[:-1]:
  i,j,e=X[-1];X.append((i+C*a-A*c,j+C*b-B*c,e+c))
 lo=min(x for x,_,_ in X);hi=max(x for x,_,_ in X)
 no=min(y for _,y,_ in X);ny=max(y for _,y,_ in X)
 left=[(x-lo,y-no,e,(-1)**i) for i,(x,y,e) in enumerate(X)]
 right=[(hi-x,ny-y,-e,(-1)**i) for i,(x,y,e) in enumerate(X)]
 return left,right
def m_pol(A,p,k):
 F={}
 for a,b,e,c in A:
  F[a,b]=(F.get((a,b),0)+c*pow(k,e,p))%p
 return {i:z for i,z in F.items() if z}
def evalpol(P,b,p,j):
 # evaluate variable j, keep the other degree
 d=max(i[1-j] for i in P);v=[0]*(d+1)
 for k,c in P.items():v[k[1-j]]=(v[k[1-j]]+c*pow(b,k[j],p))%p
 return v
def trim(a):
 while a and not a[-1]:a.pop()
 return a
def deg_gcd(a,b,p):
 while b:
  a=a[:]
  z=pow(b[-1],-1,p)
  while len(a)>=len(b):
   d=len(a)-len(b);q=a[-1]*z%p
   for j,k in enumerate(b):a[j+d]=(a[j+d]-q*k)%p
   trim(a)
  a,b=b,a
 return len(a)-1
def cert(A,B,p,j):
 for x in range(1,81):
  F,G=evalpol(A,x,p,j),evalpol(B,x,p,j)
  if F[-1] and G[-1] and deg_gcd(F,G,p)==0:return x
 return None
counts=Counter();bad=[]
for J,R in circles.items():
 tot=tuple(sum(q[i] for q in J) for i in range(3));C=tot[2]
 a,b=terms(J,tot)
 p,k=prime(C)
 A,B=m_pol(a,p,k),m_pol(b,p,k)
 # Original degrees after exact cyclotomic coefficient cancellation:
 # modular nonvanishing of the initial support's top degree on both variables certifies no loss.
 origA=tuple(max(q[j] for q in a) for j in [0,1])
 origB=tuple(max(q[j] for q in b) for j in [0,1])
 modA=tuple(max(q[j] for q in A) for j in [0,1])
 modB=tuple(max(q[j] for q in B) for j in [0,1])
 if origA!=modA or origB!=modB:
  counts["degree cancellation"]+=1;bad.append((J,tot,R,"degree"))
  continue
 j,k=cert(A,B,p,0),cert(A,B,p,1)
 if j and k:counts["modular coprime"]+=1
 else:counts["needs symbolic"]+=1;bad.append((J,tot,R,"symbolic"))
assert not bad and counts==Counter({"modular coprime":868}),(counts,bad)
print("distinct angle rowspaces",len(spaces))
print("profiles coprime in both elimination axes",counts["modular coprime"])
print("PASS: finite single-column phase fibers")
