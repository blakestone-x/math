from collections import Counter,defaultdict
from itertools import product
from math import gcd
from time import monotonic
from sympy.polys.rings import ring
from sympy import ZZ
R,u,v=ring('u,v',ZZ)
z=R.zero;o=R.one
A=[z,o,1+u,1+u+v]; C=[o,u*u,v*v,(1+u)**2,(u+v)**2,(1+u+v)**2]
T=[(z,z,x) for x in C]+[(o,z,z),(z,o,z)]
B={}
for j in [2,3]:
 a=A[j];k=a*(1-a)
 for l,m,n in product(range(8),repeat=3):
  p,q,r=T[l],T[m],T[n]
  row=[r[i]+(a-1)*p[i]-a*q[i] for i in range(3)]
  row[2]+=k
  B[j,l,m,n]=tuple(row)

def norm(f):
 if not f:return z
 d=gcd(*f.values())
 if f.LC<0:d=-d
 return f.quo_ground(d)

def fkey(f):return tuple(sorted(f.items()))

curves={}
def attach(g,label,tag):
 for h,k in g.factor_list()[1]:
  h=norm(h);key=fkey(h)
  curves.setdefault(key,{'f':h,'rank':set(),'single':set(),'pair':set()})[tag].add(label)
 
orig=[]; nofull=[]; rates=Counter()
for I in product(range(8),repeat=4):
 if max(Counter(I).values())>2:continue
 a,b,c,d=I
 E=B[2,a,b,c];F=B[3,a,b,d]
 x,y,k=E; i,j,r=F
 D=x*j-y*i;P=y*r-k*j;Q=k*i-x*r
 if D:
  attach(D,I,'rank')
  if not P or not Q or P==Q or any(P==D*t or Q==D*t for t in C):
   rates['rank2-degenerate']+=1;continue
  rates['rank2-good']+=1
  orig.append((I,D,P,Q))
  continue
 ixrank=1 if any((x,i,y,j)) else 0
 if any(E[:2])+any(F[:2]):
  row=E if any(E[:2]) else F
  H=P.gcd(Q)
  if not H:
   rates['rank1-consistent']+=1
  elif H.is_ground:
   rates['rank1-inconsistent-constant']+=1
  else:
   rates['rank1-curve']+=1;attach(H,I,'single')
  # Put the generic rank-drop polynomials of each genuinely varying row in a safe superset.
  f=x.gcd(y).gcd(i.gcd(j))
  if f and not f.is_ground:attach(f,I,'rank')
  nofull.append((I,E,F))
 else:
  H=k.gcd(r)
  if not H:
   rates['rank0-consistent']+=1
  elif H.is_ground:
   rates['rank0-inconsistent-constant']+=1
  else:
   rates['rank0-curve']+=1;attach(H,I,'single')
  nofull.append((I,E,F))
COUNTS={'rank1-curve':2106,'rank0-inconsistent-constant':1098,'rank2-good':552,'rank0-curve':72,'rank2-degenerate':24,'rank1-consistent':8,'rank1-inconsistent-constant':4}
assert rates==COUNTS and len(curves)==664
assert Counter(max(sum(m) for m in h['f']) for h in curves.values())=={1:72,2:288,3:304}
assert {v0['f'] for v0 in curves.values() if v0['rank']}=={u,v,u+1,u+v,u+v+1}
print(rates, 'rank/radius curves',len(curves),flush=True)
from sys import argv
import json
p=65521
assert all(p % d for d in range(2, 256))
def mod_spec(f,ax,at):
 d=max(m[ax] for m in f)
 r=[0]*(d+1)
 for t,c in f.items():r[t[ax]]=(r[t[ax]]+int(c)*pow(at,t[1-ax],p))%p
 return r if r[-1] else None
def no_gcd(f,g,ax,at):
 a=mod_spec(f,ax,at)
 if a is None:return False
 b=mod_spec(g,ax,at)
 if b is None:return False
 while b:
  q=pow(b[-1],-1,p)
  while len(a)>=len(b):
   j=len(a)-len(b);k=a[-1]*q%p
   for i,c in enumerate(b):a[i+j]=(a[i+j]-k*c)%p
   while a and not a[-1]:a.pop()
  a,b=b,a
 return len(a)==1
def affine_attach(P,Q,label):
 if not P and not Q:raise AssertionError(label)
 if not P or not Q:
  H=P or Q
 elif (no_gcd(P,Q,0,37) or no_gcd(P,Q,0,101)) and (no_gcd(P,Q,1,53) or no_gcd(P,Q,1,107)):
  return False
 else:
  H=P.gcd(Q)
 if not H.is_ground:
  attach(H,label,'pair')
 return True
from functools import lru_cache
if __name__=='__main__':
    mode=int(argv[1]) if len(argv)>1 else 0
    parts=int(argv[2]) if len(argv)>2 else 4
    assert parts==4 and 0<=mode<4
    total=deep=0
    for i,(ix,D,X,Y) in enumerate(orig):
     if i%parts!=mode:continue
     # For each base palette, cache the residual value of its distinct test rows.
     @lru_cache(None)
     def vv(j,a,b,c):
      r=B[j,a,b,c];return D*r[2]+X*r[0]+Y*r[1]
     for j,(ix2,*_) in enumerate(orig[:i]):
      a,b,c,d=ix2
      deep+=affine_attach(vv(2,a,b,c),vv(3,a,b,d),(i,j));total+=1
     if i%50<parts:print(i,total,deep,len(curves),flush=True)
    assert (total,deep,len(curves))==[(37812,18604,664),(37950,17008,668),(38088,16775,670),(38226,19081,670)][mode]
    print('final',mode,parts,total,deep,len(curves),Counter(max(sum(m) for m in h['f']) for h in curves.values()),flush=True)
    with open('six_guard_curves_'+str(mode)+'.json','w') as f:
     json.dump([{'p':[(int(a),int(b),int(c)) for (a,b),c in key],
      'rank':sorted(v['rank']),'single':sorted(v['single']),'pair':sorted(v['pair'])} for key,v in curves.items()],f)
