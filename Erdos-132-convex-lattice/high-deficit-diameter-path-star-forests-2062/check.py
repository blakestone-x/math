"""Independent diagram tests for 2062, with nonempty cut staircases.
No numerical assumptions or dependence on the candidate verification script.
"""
from itertools import product
from collections import Counter
from random import Random

def test(sig,stairs,counts):
 h=len(sig)
 row=[[] for _ in range(2*h)]
 cuts=[[] for _ in row]
 adj={}
 def add(x):adj[x]=set()
 def link(x,y):
  adj[x].add(y);adj[y].add(x)
 active=set()
 for i,t in enumerate(sig):
  for j in range(abs(t)+1):
   x=(i,j);add(x);active.add(x)
   row[i+h*((j+(t<0))%2)].append(x)
   if j:link((i,j-1),x)
 for i,word in enumerate(stairs):
  if not word:continue
  for step in word:
   for k,f in [(i,1),(i+h,2)]:
    if step&f:
     x=(k+2*h,len(cuts[k]));add(x);cuts[k].append(x)
   link(cuts[i][-1],cuts[i+h][-1])
 Z=sum((row[i]+cuts[i] for i in range(2*h)),[])
 L=len(Z)
 I={x:i for i,x in enumerate(Z)}
 def ord(x,step):
  return Z[(I[x]+step)%L]
 def firsttwo(x):
  found={}
  for z in adj[x]:
   for s in [-1,1]:
    if ord(z,s) in adj[x]:continue
    found[ord(z,s)]=None;found[ord(z,2*s)]=ord(z,s)
  assert len(found)==4
  return found
 candidates={x:firsttwo(x) for x in Z}
 # Internal iff crossing the opposite two closed lists.
 internal=set()
 for i in range(h):
  p,q=[ [row[j][-1]]+cuts[j]+[row[(j+1)%(2*h)][0]] for j in (i,i+h)]
  for x,y in product(p,q): internal.update(((x,y),(y,x)))
 def unit(x,y):
  return (x in active or y in active) and candidates[x].get(y,False) is None and candidates[y].get(x,False) is None
 for x in Z:
  for y,m in candidates[x].items():
   if x>y or x not in candidates[y] or (x,y) in internal:continue
   slots=[]
   for a,b in [(x,y),(y,x)]:
    z=candidates[a][b]
    if z is None:continue
    if not unit(a,z):break
    assert z in active
    slots.append((z,b))
   else:
    if not slots:
     assert x[0]==y[0] and x in active and abs(x[1]-y[1])==3
     counts['diagonal']+=1;continue
    seams=[s for s in slots if s[0][0]==s[1][0]]
    def terminal(a):return a[1] in (0,abs(sig[a[0]]))
    if len(slots)==1:
     assert len(seams)==1 and terminal(seams[0][0])
     counts['one: cut' if x not in active or y not in active else 'one: active']+=1
    else:
     assert all(not terminal(s[0]) for s in seams)
     if not seams:
      assert slots[0][0] in adj[slots[1][0]] and abs(sig[slots[0][0][0]])==1
      counts['two: ordinary']+=1
     elif len(seams)==1:
      z,b=next(s for s in slots if s not in seams)
      assert terminal(z) and z[0]==seams[0][0][0] and abs(sig[z[0]])>=3
      counts['two: mixed-cut' if b not in active else 'two: mixed-active']+=1
     else:
      assert x in active and x[0]==y[0] and abs(x[1]-y[1])==5
      counts['two: double-inward']+=1
 counts['configurations']+=1

def run():
 rng=Random(2062);c=Counter()
 for h in range(4,8):
  for i in range(2048):
   sig=[rng.choice((1,1,-2,2,3,-3,4,-4,5,-7,9,11,-13,20,-21)) for _ in range(h)]
   stairs=[ [] if rng.randrange(3)==0 else [3]+[rng.randint(1,3) for _ in range(rng.randrange(6))] for _ in range(h)]
   test(sig,stairs,c)
 print(dict(c))

def algebra():
 import sympy as S
 a,b,H,L,d,s,x,p,k,q=S.symbols('a b H L d s x p k q')
 # L3: D^2 = H^2+a^2, B0=H-L, d^2=b^2+(1-L)^2
 # and B0^2+(a+b)^2=D^2, hence b^2=2LH-L^2-2ab.
 dd=(2*L*H-L**2-2*a*b)+(1-L)**2
 assert S.expand(1-dd-2*a*b-2*L*(1-H))==0
 assert S.expand(2*(1-dd)-4*a*b-4*L*(1-H))==0
 # L6: H=d+s, B0=H-L, BT/VT displacement b, bx=p/2.
 assert S.expand((d+s)**2-(d+s-L)**2-L*(2*d-L)-p/2-(4*L*s-p)/2)==0
 # Y_x = -(1+k)p/(4b); after subtraction, quadratic T-Y minus U-Y minus p.
 assert S.expand((1+k)*p/2+2*L*s*(2-k)-p/2-p).subs(p,4*L*s).expand()==0
 # Opposite k bounds, including the endpoint.
 assert 1/(S.sqrt(3)-1)<S.Rational(3,2) and 1/(2-S.sqrt(3))>3
 print('L4, L6, L7 angle-height and marked-pivot exclusions checked')
if __name__=='__main__':run();algebra()
