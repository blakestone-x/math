from collections import Counter, defaultdict
import sympy as S
from itertools import product, combinations
z,w=S.symbols('z w')
def sw(s):return s.translate(str.maketrans("LR","RL"))
def shapes():
 for r in map(''.join,product("LR",repeat=6)):
  if "LLL" in r or "RRR" in r:continue
  for e in combinations(range(6),2):
   s=tuple(5-i for i in reversed(e))
   if (r,e) != min((r,e),(sw(r),e),(r[::-1],s),(sw(r[::-1]),s)):continue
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
   val.add(S.Poly(S.expand(z**4*w**2*d*d.xreplace({z:1/z,w:1/w})),z,w,domain='QQ'))
 return sorted(val,key=lambda f:(f.total_degree(),len(f.terms()),tuple(f.terms())))

# Exact bipolynomials represented by (real, imaginary).
from functools import lru_cache
def mul(A,B):
 D={}
 for (i,j),(a,b) in A.items():
  for (k,l),(c,d) in B.items():
   e=(i+k,j+l); x,y=D.get(e,(0,0)); D[e]=(x+a*c-b*d,y+a*d+b*c)
 return D
one={(0,0):(1,0)}
# Independent exact angular supersets for the (4,2) chamber, i^2=-1.
def domain(L,H,D,cap): # x=tan(alpha/2) ranges over (L/D,H/D)
 Z={(0,0):(D,L),(1,0):(D,H)}
 if cap:
  return Z,{(0,0):(1000,0),(0,1):(1000,578)}
 # D' = D(1+u), X = L+Hu: A=D'^2+2D'X-X², B=D'^2-2D'X-X².
 T=(D*D,2*D*D,D*D);U=(2*D*L,2*D*(H+L),2*D*H);V=(L*L,2*L*H,H*H)
 A=tuple(a+b-c for a,b,c in zip(T,U,V));B=tuple(a-b-c for a,b,c in zip(T,U,V))
 return Z,{**{(j,0):(a,0) for j,a in enumerate(A)},**{(j,1):(a,b) for j,(a,b) in enumerate(zip(A,B))}}
DOM=[domain(0,5,12,False),domain(0,5,12,True),domain(0,2,15,True),domain(39,125,300,False)]
conj=lambda P:{k:(a,-b) for k,(a,b) in P.items()}
@lru_cache(None)
def basis(d,I,J,i,j):
 ZP,WP=DOM[d]
 P=one
 for k,n in [(ZP,i),(conj(ZP),I-i),(WP,j),(conj(WP),J-j)]:
  for _ in range(n):P=mul(P,k)
 return P
@lru_cache(None)
def positive(f,d):
 I,J=f.degree_list();D={}
 for (i,j),v in f.clear_denoms()[1].terms():
  v=int(v)
  for e,(a,b) in basis(d,I,J,i,j).items():
   x,y=D.get(e,(0,0));D[e]=(x+v*a,y+v*b)
 def definite(D):
  return any(min(C)>=0 and max(C)>0 or max(C)<=0 and min(C)<0 for C in zip(*D.values()))
 return definite(D)
cnt=Counter(); nc=Counter(); total=0
for W,k in shapes():
 c=polys(W,k); fs=set()
 for j in range(9):
  for i in range(j):
   for f,m in S.factor_list(c[j]-c[i])[1]:
    if f.monic().as_expr() not in {z,w,z-1,w-1,z+1,w+1,z-w}:fs.add(f.monic())
 for f in fs:
  R={g:S.reduced(g,[f],order='lex')[1] for g in c}
  unit=S.Poly(z**4*w**2,z,w,domain='QQ')
  if any(r.is_zero for r in R.values()) or any(g!=unit and R[g]==R[unit] for g in c) or len(set(R.values()))<=8:continue
  total+=1
  if not (positive(f,0) or positive(f,1) or (positive(f,2) and positive(f,3))):continue
  cnt[W]+=1;nc[f.degree_list()]+=1
print('shape counts',sorted(cnt.items()))
print('degree counts',sorted(nc.items()))
print('exclusions',sum(cnt.values()),'of',total)
assert total==2307
