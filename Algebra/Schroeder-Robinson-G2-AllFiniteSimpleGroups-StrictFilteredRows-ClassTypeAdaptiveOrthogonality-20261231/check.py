import sympy as s
q,t=s.symbols('q t')
def P(z):return s.factor(s.sympify(z.replace('//','/').replace('^','**'),locals={'q':q}))
def good(z,b):
 return min(s.Poly(s.expand(z.subs(q,t+b)),t).all_coeffs())>=0
order=q**6*(q**2-1)**2*(q**4+q**2+1)
import json
from pathlib import Path
here=Path(__file__).resolve().parent
data=json.loads((here/'g2-data-a.json').read_text())+json.loads((here/'g2-data-b.json').read_text())
for i,d in enumerate(data):
 cs=list(map(P,d['cs'])); lens=list(map(P,d['lens'])); cents=[s.cancel(order/l) for l in lens]
 assert s.expand(sum(c*l for c,l in zip(cs,lens))-order)==0
 print(d['id'],'class mass PASS, class count',s.expand(sum(cs)))
 b=[4,8,9,3,13,7,5,11][i]
 minmargin=[]
 fails=[]
 for j,(de,rr) in enumerate(zip(map(P,d['deg']),d['r']),1):
  if j==1:continue
  diff=de; S=0;unknown=[]
  for k,(v,c,cen) in enumerate(zip(rr[1:],cs[1:],cents[1:]),2):
   if v is not None:
    v=P(v)
    if good(v,b):continue
    if good(-v,b):diff+=v*c;continue
   S+=c*cen;unknown.append(k)
  diff=s.expand(diff);S=s.expand(S)
  minmargin.append(diff.subs(q,b))
  if not good(diff,b) or not good(s.expand(diff**2-S),b):fails.append((j, diff, S,unknown))
 assert not fails and min(minmargin)>0
 print('base',b,'minimum degree minus negatives',min(minmargin),'rows',len(d['deg']),'PASS')

