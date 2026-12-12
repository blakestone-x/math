from itertools import combinations,combinations_with_replacement,product
import json,time
p=1009;w=374;assert pow(w,3,p)==1 and w!=1
q=-w*w%p;z=-w%p
H=[(a,b) for a in range(-2,3) for b in range(-2,3) if a*a+a*b+b*b in [0,1,3]]
E1=H+[(-2,0),(-2,2),(0,-2)];E2=H+[(-2,0),(0,2),(2,-2)];F=[v for v in H if v not in [(-1,-1),(-2,1)]]+[(2,0),(0,2),(-2,2),(2,1)]
def cv(v):a,b=v;return ((a+q*b)%p,(a+z*b)%p)
def sub(a,b):return ((a[0]-b[0])%p,(a[1]-b[1])%p)
def det(a,b):return (a[0]*b[1]-a[1]*b[0])%p
def norm(a):return a[0]*a[1]%p
def dist(a,b):return norm(sub(a,b))
rows=[];start=time.time()
for parent_id,parent in enumerate([E1,E2,F]):
 for subset0 in combinations(range(len(parent)),14):
  anchor_cache={}; outcome_cache={}
  for marked in combinations(range(14),3):
   subset=subset0
   base=[cv(parent[i]) for i in subset];old=sorted({dist(a,b) for a,b in combinations(base,2)});assert len(old)==7 and 0 not in old;OS=set(old);basekeys=set(base)
   anchors=next(A for A in combinations([v for j,v in enumerate(base) if j not in marked],5) if all(det(sub(b,a),sub(c,a)) for a,b,c in combinations(A,3)))
   if anchors not in anchor_cache:
    C=set()
    for a,b,c in combinations(anchors,3):
     B=sub(b,a);CC=sub(c,a);inv=pow(det(B,CC),-1,p)
     def solve(r,s,t):
      h=(r-s+norm(b)-norm(a))%p;l=(r-t+norm(c)-norm(a))%p
      return (((B[0]*l-CC[0]*h)*inv)%p,((h*CC[1]-l*B[1])*inv)%p)
     C.add(solve(0,0,0))
     for r,s,t in product(old,repeat=3):
      X=solve(r,s,t)
      if dist(X,a)==r and dist(X,b)==s and dist(X,c)==t:C.add(X)
    anchor_cache[anchors]=C
   C=anchor_cache[anchors]
   data=[]
   for X in sorted(C-basekeys):
    ds=[dist(X,v) for v in base];ex={d for j,d in enumerate(ds) if j not in marked}-OS
    if len(ex)<=1 and len(set(ds)-OS)<=2:data.append((X,ex,dict((v,ds.count(v)) for v in OS),set(ds)-OS))
   signature=tuple((a[0],tuple(sorted(a[1])),tuple(sorted(a[3]))) for a in data)
   if signature not in outcome_cache:
    initial=[sum(dist(a,b)==v for a,b in combinations(base,2)) for v in old];survivors=0;choices=0
    for ids in combinations_with_replacement(range(len(data)),5):
     choices+=1;sites=[data[i] for i in ids];bx=set().union(*(a[1] for a in sites))
     if len(bx)>1:continue
     mutual=[dist(a[0],b[0]) for a,b in combinations(sites,2)]
     if len(set().union(*(a[3] for a in sites))|(set(mutual)-OS))>2:continue
     counts=[initial[j]+sum(a[2][v] for a in sites)+mutual.count(v) for j,v in enumerate(old)]
     if min(counts)<20:continue
     if bx:
      d=next(iter(bx));dc=sum(dist(a[0],v)==d for a in sites for v in base)+mutual.count(d)
      if dc<20:continue
     survivors+=1
    outcome_cache[signature]=(survivors,choices)
   survivors,choices=outcome_cache[signature]
   assert survivors==0
   rows.append(dict(parent=parent_id,subset=subset,marked=marked,candidates=len(data),multiset_choices=choices,survivors=survivors))
   if len(rows)%364==0:print('rows',len(rows),'elapsed',time.time()-start,flush=True)
assert len(rows)==92820
import hashlib
summary=dict(rows=len(rows),max_candidates=max(r['candidates'] for r in rows),multiset_choices=sum(r['multiset_choices'] for r in rows),survivors=0,candidate_counts_sha256=hashlib.sha256(json.dumps([r['candidates'] for r in rows],separators=(',',':')).encode()).hexdigest())
json.dump(summary,open('audit-summary.json','w')); print('PASS92820 lattice cores, maximum candidates',max(r['candidates'] for r in rows),'total multiset choices',sum(r['multiset_choices'] for r in rows),'zero survivors',flush=True)
