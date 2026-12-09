from collections import Counter, defaultdict
import sympy as S
from itertools import product
z,w=S.symbols('z w')
def sw(s):return s.translate(str.maketrans("LR","RL"))
def shapes():
 for r in map(''.join,product("LR",repeat=6)):
  if "LLL" in r or "RRR" in r:continue
  for e in range(6):
   if (r,e) != min((r,e),(sw(r),e),(r[::-1],5-e),(sw(r[::-1]),5-e)):continue
   yield r,e
def polys(word,q):
 A=[0];B=[1]; V=1
 for j,c in enumerate(word):
  U=V;V=V*(w if j==q else z)
  if c=='L':A.append(S.expand(A[-1]+U-V))
  else:B.append(S.expand(B[-1]+V-U))
 X=A+B
 val=set()
 for j,p in enumerate(X):
  for q in X[j+1:]:
   d=S.sympify(p-q)
   val.add(S.Poly(S.expand(z**5*w*d*d.xreplace({z:1/z,w:1/w})),z,w,domain='QQ'))
 return sorted(val,key=lambda f:(f.total_degree(),len(f.terms()),str(f)))
counts=Counter(); pos=defaultdict(list); finite_bound=0
for W,k in shapes():
 c=polys(W,k);counts[f'shapes']+=1;counts[f'min formal {len(c)}']+=1
 if len(c)<=8:pos['generic'].append([W,k]);continue
 fs=set()
 for j in range(9):
  for i in range(j):
   for f,m in S.factor_list(c[j]-c[i])[1]:
    f=f.monic()
    if f.as_expr() in (z,w):continue
    fs.add(f)
 for f in fs:
  R=set()
  lead=tuple(f.LM(order='lex'))
  for g in c:
   [a],r=S.reduced(g,[f],order='lex')
   assert g == a*f+r
   assert all(not all(i>=j for i,j in zip(m,lead)) for m,_ in r.terms() if not r.is_zero)
   R.add(r)
  if f.as_expr() in (z-1,w-1,z-w,z+1,w+1):
   counts['trivial']+=1;continue
  if len(R)<=8:
   pos[str(f.as_expr())].append((W,k,len(R)));counts['curves']+=1
  else:
   counts['finite auxiliary']+=1
   maximum_degree=max((g-h).total_degree() for g in c for h in c if g!=h)
   finite_bound+=36*f.total_degree()*maximum_degree
assert counts['shapes']==39 and counts['trivial']==144 and counts['finite auxiliary']==1150 and counts['curves']==44
assert {k:len(v) for k,v in pos.items()}=={'w*z - 1':1,'w*z**2 - 1':1,'w*z**3 + 1':1,'z**2 + 1':5,'z**2 - z + 1':34,'z**4 - z**3 + z**2 - z + 1':2}
assert finite_bound==2200176
print("marked words",counts['shapes'],"finite charts",counts['finite auxiliary'],"phase-trivial charts",counts['trivial'],"other impossible curves",counts['curves'])
print("formal spectrum sizes",[(i,counts[f'min formal {i}']) for i in range(12,18)])
for P,rs in sorted(pos.items()): print(P, len(rs))
print("sum of total-degree Bezout bounds",finite_bound)

