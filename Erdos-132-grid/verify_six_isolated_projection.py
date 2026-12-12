from verify_six_guard_curves import *
from functools import lru_cache
from sympy.polys.rings import ring
from sympy import ZZ
from sys import argv
import json
RV,V,U=ring('v,u',ZZ)
trivial={(0,1),(1,1),(-1,1)}

def key1(q):return tuple(int(q.get((i,),0)) for i in range(q.degree()+1))
@lru_cache(maxsize=100000)
def isolated(Pkey,Qkey):
 P=R.from_dict(dict(Pkey));Q=R.from_dict(dict(Qkey))
 if P.is_ground or Q.is_ground:return ()
 # Strip every common factor; the H=0 case is already in the event curves.
 if (no_gcd(P,Q,0,37) or no_gcd(P,Q,0,101)) and (no_gcd(P,Q,1,53) or no_gcd(P,Q,1,107)):
  H=R.one
 else:
  H=P.gcd(Q)
 if not H.is_ground:P=P.quo(H);Q=Q.quo(H)
 if P.is_ground or Q.is_ground:return ()
 f=RV.from_dict({(v,u):c for (u,v),c in P.items()})
 g=RV.from_dict({(v,u):c for (u,v),c in Q.items()})
 R0=f.resultant(g)
 if R0.is_ground:return ()
 return tuple(k for q,e in R0.factor_list()[1] if (k:=key1(q)) not in trivial and any(x<0 for x in k))

def fact(P,Q):
 if not P or not Q:return ()
 P=fkey(norm(P));Q=fkey(norm(Q))
 if P>Q:P,Q=Q,P
 return isolated(P,Q)

def generate_one():
 out={}
 rr=0
 for I,S,T in nofull:
  if any(S[:2]+T[:2]):continue
  F=fact(S[2],T[2]);rr+=1
  for K in F:out.setdefault(K,[]).append(I)
 assert rr==1170
 return out
mode=int(argv[1]) if len(argv)>1 else 0
parts=int(argv[2]) if len(argv)>2 else 4
assert parts==4 and 0<=mode<4
out={}
old=generate_one() if mode==0 else {}
jtot=0
for i,(ix,D,X,Y) in enumerate(orig):
 if i%parts!=mode:continue
 @lru_cache(None)
 def vv(j,a,b,c):
  r=B[j,a,b,c];return D*r[2]+X*r[0]+Y*r[1]
 for j,(ix2,*_) in enumerate(orig[:i]):
  a,b,c,d=ix2
  for K in fact(vv(2,a,b,c),vv(3,a,b,d)):out.setdefault(K,[]).append((i,j))
  jtot+=1
 if i%68==mode:print(i,jtot,len(out),isolated.cache_info(),flush=True)
print(mode,jtot,len(out),isolated.cache_info(),flush=True)
assert jtot==[37812,37950,38088,38226][mode]
assert len(old)==[238,0,0,0][mode] and len(out)==[10758,11146,11520,11077][mode]
with open(f'isolated_six_{mode}.json','w') as f:json.dump({'old':[[K,v] for K,v in old.items()],'pairs':[[K,v] for K,v in out.items()]},f)
