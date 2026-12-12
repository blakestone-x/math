from collections import Counter, defaultdict
import sympy as S
from itertools import product, combinations
z,w=S.symbols('z w')
def sw(s):return s.translate(str.maketrans("LR","RL"))
def shapes():
 for r in map(''.join,product("LR",repeat=6)):
  if "LLL" in r or "RRR" in r:continue
  for e in combinations(range(6),3):
   s=tuple(5-i for i in reversed(e))
   co=lambda a:tuple(j for j in range(6) if j not in a)
   forms=[(v,t) for v,l in [(r,e),(sw(r),e),(r[::-1],s),(sw(r[::-1]),s)] for t in (l,co(l))]
   if (r,e)!=min(forms):continue
   yield r,e
def polys(word,q):
 A=[0];B=[1]; V=1
 for j,c in enumerate(word):
  U=V;V=V*(w if j in q else z)
  if c=='L':A.append(S.expand(A[-1]+U-V))
  else:B.append(S.expand(B[-1]+V-U))
 X=A+B
 val=set()
 for j,p in enumerate(X):
  for q in X[j+1:]:
   d=S.sympify(p-q)
   val.add(S.Poly(S.expand(z**3*w**3*d*d.xreplace({z:1/z,w:1/w})),z,w,domain='QQ'))
 return sorted(val,key=lambda f:(f.total_degree(),len(f.terms()),tuple(f.terms())))



# Exact bipolynomials represented by (real, imaginary/sqrt(3)).
from functools import lru_cache
def mul(A,B):
 D={}
 for (i,j),(a,b) in A.items():
  for (k,l),(c,d) in B.items():
   e=(i+k,j+l); x,y=D.get(e,(0,0)); D[e]=(x+a*c-3*b*d,y+a*d+b*c)
 return D
one={(0,0):(1,0)}
ZP={(0,0):(3,0),(1,0):(3,1)}
WP={(0,0):(3,0),(1,0):(4,0),(0,1):(3,1),(1,1):(4,0)}
conj=lambda P:{k:(a,-b) for k,(a,b) in P.items()}
@lru_cache(None)
def basis(I,J,i,j):
 P=one
 for k,n in [(ZP,i),(conj(ZP),I-i),(WP,j),(conj(WP),J-j)]:
  for _ in range(n):P=mul(P,k)
 return P
@lru_cache(None)
def transform(f):
 I,J=f.degree_list();D={}
 for (i,j),v in f.clear_denoms()[1].terms():
  v=int(v)
  for e,(a,b) in basis(I,J,i,j).items():
   x,y=D.get(e,(0,0));D[e]=(x+v*a,y+v*b)
 return D

from math import comb
from itertools import combinations
DEPTH=10; FULL=(1<<(2**DEPTH))-1
def definite(D):
 return any(min(C)>=0 and max(C)>0 or max(C)<=0 and min(C)<0 for C in zip(*D.values()))
@lru_cache(None)
def mask(f):
 if f.as_expr() in {z,w,z-1,w-1,z+1,w+1,z-w}:return 0
 def walk(D,axis,depth,index):
  if definite(D):return 0
  if depth==0:return 1<<index
  deg=max(e[axis] for e in D); val=0
  for high in (0,1):
   E={}
   for e,(a,b) in D.items():
    j=e[axis]
    for i in (range(j+1) if high else range(j,deg+1)):
     v=comb(j,i)*49**(j-i)*100**i*51**(deg-j) if high else 51**j*comb(deg-j,i-j)*100**(deg-i)*49**(i-j)
     h=list(e); h[axis]=i; h=tuple(h)
     x,y=E.get(h,(0,0));E[h]=(x+a*v,y+b*v)
   val|=walk(E,1-axis,depth-1,2*index+high)
  return val
 return walk(transform(f),0,DEPTH,0)
@lru_cache(None)
def factors(g):return tuple(f.monic() for f,m in S.factor_list(g)[1])
def clique(adj,need,V):
 if not need:return True
 while V.bit_count()>=need:
  bit=V & -V; i=bit.bit_length()-1;V^=bit
  if clique(adj,need-1,V&adj[i]):return True
 return False
counts=Counter()
cnt=Counter()
for W,k in shapes():
 c=polys(W,k); unit=S.Poly(z**3*w**3,z,w,domain='QQ')
 fs={f for j in range(9) for i in range(j) for f in factors((c[j]-c[i]).monic()) if min(f.degree_list())>=2}
 n=len(c);adjs=[[0]*n for _ in range(2**DEPTH)]
 for j in range(n):
  for i in range(j):
   M=0
   for f in factors((c[j]-c[i]).monic()):M|=mask(f)
   for b,adj in enumerate(adjs):
    if (M>>b)&1:continue
    adj[i]|=1<<j;adj[j]|=1<<i
 remain=sum(1<<b for b,adj in enumerate(adjs) if not clique(adj,9,(1<<n)-1))
 for f in fs:
  R={g:S.reduced(g,[f],order='lex')[1] for g in c}
  if any(r.is_zero for r in R.values()) or any(g!=unit and R[g]==R[unit] for g in c) or len(set(R.values()))<=8:continue
  counts['all']+=1
  if not mask(f)&remain:cnt[W]+=1;counts['closed']+=1

print('shape counts',sorted(cnt.items()))
print('total',dict(counts));assert counts['all']==1103
