# Exact polynomial certificate, corrected generic Sp4.0 and Sp6.0 tables.
import json
from pathlib import Path
import sympy as s
q,h=s.symbols("q h")
data=json.loads((Path(__file__).resolve().parent/"sp-even-data.json").read_text())
def P(z):return s.sympify(z,locals={'q':q})
def good(z,b):
 return min(s.Poly(s.expand(z.subs(q,h+b)),h).all_coeffs())>=0
def absmajor(z,b):
 p=s.Poly(s.expand(z.subs(q,h+b)),h)
 return sum(abs(c)*(q-b)**m[0] for m,c in p.terms())
def lowerroot(v,b):
 if v is None:return None
 p=P(v);zs=sorted(p.free_symbols-{q},key=str)
 if not zs:return p
 ell=0
 for m,c in s.Poly(p,*zs).terms():
  if sum(m)==0:ell+=c
  elif sum(m)==1:ell-=absmajor(c,b)
  else:raise AssertionError('nonlinear root expression')
 return s.expand(ell)
for i,d in enumerate(data):
 b=8 if i==0 else 4
 order=q**((i+2)**2)*s.prod(q**(2*j)-1 for j in range(1,i+3))
 counts=list(map(P,d['cs'])); lens=list(map(P,d['lens'])); cents=[s.cancel(order/l) for l in lens]
 assert s.expand(sum(c*l for c,l in zip(counts,lens))-order)==0
 assert len(d['r'])==len(d['deg'])==len(counts)
 print(d['id'],'mass identity PASS, class count',s.expand(sum(counts)))
 minima=[]
 for j,(degree,rr) in enumerate(zip(map(P,d['deg']),d['r']),1):
  if j==1:continue
  diff=degree; S=0
  special=str(j) in d['specials']
  if special:rr=d['specials'][str(j)]
  assert len(rr)==len(counts)
  for v,c,cen in zip(rr[1:],counts[1:],cents[1:]):
   ell=lowerroot(v,b) if special else (P(v) if v is not None else None)
   if ell is not None:
    if good(ell,b):continue
    if good(-ell,b):diff+=ell*c;continue
    if special:
     p=s.Poly(ell.subs(q,h+b),h)
     diff+=c*sum(min(0,c0)*(q-b)**m[0] for m,c0 in p.terms())
     continue
   S+=c*cen
  diff=s.expand(diff);S=s.expand(S)
  assert good(diff,b) and diff.subs(q,b)>0 and good(s.expand(diff**2-S),b),(i,j)
  minima.append(diff.subs(q,b))
 print('all',len(d['deg']),'row types strict at q>=',b,'minimum lower coefficient at base',min(minima),'PASS')

