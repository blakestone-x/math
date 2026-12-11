from itertools import combinations,product
from collections import Counter
H=range(10);E=list(combinations(H,2))
def dis(e,f):return not(set(e)&set(f))
def cross(e,f):
 a,b=e;c,d=f
 return (a<c<b)!=(a<d<b)
def diag(e,f):
 a,b,c,d=sorted(e+f)
 return [(a,c),(b,d)]
def candidates(U):return [e for e in E if e not in U and all(not dis(e,f) or cross(e,f) or all(i in U for i in diag(e,f)) for f in U)]
def canonical(U):
 return min(tuple(sorted(tuple(sorted(((a+s*i)%10,(a+s*j)%10))) for i,j in U)) for s in [1,-1] for a in [0,5])
def allU():
 by={}
 for gaps in product([-1,0,1],repeat=3):
  U=tuple([(i,5+i) for i in range(1,5)]+[(i+(g<0),5+i+(g>0)) for i,g in enumerate(gaps,1) if g])
  cu=canonical(U);by.setdefault(cu,[]).append(gaps)
 return sorted(by,key=lambda u:(len(u),u))

def hside(i):return 1 if 0<i<5 else -1 if 5<i<10 else 0
def good(U):
 P=candidates(U);out=[]
 for m in range(1<<len(P)):
  W=[e for i,e in enumerate(P) if m>>i&1]
  if (0,5) not in W:continue
  if any(dis(e,f) and not cross(e,f) and not any(i in U for i in diag(e,f)) for e,f in combinations(W,2)):continue
  if any(hside(i)*hside(j)>0 for i,j in W):continue
  # D and d free half-lens of 8 nonanchor points forces both anchors to have an incident d contact in heavy side.
  if not any(all(any(e in W for i in H if hside(i)==s for e in [tuple(sorted((a,i)))]) for a in [0,5]) for s in [1,-1]):continue
  # Global C4-free d; use optional separate counts later.
  out.append(m)
 return P,out

def pmasks(U):
 from itertools import combinations_with_replacement
 active=[i for i in H if i not in (0,5)]
 adj={i:{v for e in U if i in e for v in e if v!=i} for i in H}
 ed=[e for e in E if e[1]==e[0]+1 and e[0] in active and e[1] in active and not any(len(adj[x])>=3 for x in adj[e[0]]&adj[e[1]])]
 def mk(e):return sum(1<<j for j in e)
 out=[]
 for k in range(len(ed)+1):
  for d in combinations(ed,k):
   singles_to_go=7-k
   if singles_to_go<0:continue
   masks=[mk(e) for e in d];used=set(x for e in d for x in e); a=[x for x in active if x not in used]
   if len(a)>singles_to_go:continue
   for extra in combinations_with_replacement([0]+[1<<i for i in active],singles_to_go-len(a)):
    p=masks+[1<<x for x in a]+list(extra)
    np=sum(bool(m&30) for m in p);nm=sum(bool(m&960) for m in p)
    if np>4 or nm>4:continue
    out.append((tuple(sorted(p)),sum(x.bit_count() for x in p),np,nm))
 return ed,out
def hcheck(U,c4=True):
 P,masks=good(U);ed,pats=pmasks(U);hulls={};cnt=[0]*4
 for m in masks:
  W=[p for j,p in enumerate(P) if m>>j&1]; E2=U+tuple(W)
  if len(W)+min(7+len(ed),14)<18:continue
  hist=Counter();wm=[sum(1<<(sum(e)-a) for e in W if a in e) for a in H]
  if c4 and any((wm[a]&wm[b]).bit_count()>=2 for a,b in E):continue
  ind=[s for s in range(1,1024) if not any(s>>a&1 and s>>b&1 for a,b in E2)]
  for pp,deg,np,nm in pats:
   if not 18<=deg+len(W)<=28-len(U):continue
   if np==4 and not {(0,6),(5,9)}.issubset(W):continue
   if nm==4 and not {(0,4),(1,5)}.issubset(W):continue
   cnt[0]+=1
   if c4 and any(p.bit_count()==2 and any(x&p==p for x in wm) for p in pp):continue
   cnt[1]+=1
   if any(s.bit_count()+sum(not(p&s) for p in pp)>=9 for s in ind):continue
   cnt[2]+=1;hist[deg]+=1
  if hist:hulls[m]=dict(hist)
 return [ed,len(pats),cnt,hulls]

if __name__=='__main__':
 import json,sys
 for z in map(int,sys.argv[1:] or [4,8,9]):
  U=allU()[z];ed,profiles,counts,hulls=hcheck(U,c4=False);print(json.dumps(dict(shape=z,U=U,double_pairs=ed,initial_profiles=profiles,counts=counts,hull_witnesses=hulls),sort_keys=True))
