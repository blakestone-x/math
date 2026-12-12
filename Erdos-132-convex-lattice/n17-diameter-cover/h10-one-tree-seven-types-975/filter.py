import json
G={};exec(open('pairs-input.py').read().split('if __name__')[0].replace('if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))','if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),G)
target={}
for i,U,W in json.load(open('rows.json')):target.setdefault(i,(U,[]))[1].append(W)
for i,(U,T,cap,o,n) in enumerate(json.load(open('one-masks-8.json'))):
 if i not in target:continue
 assert n==29
 U=list(map(tuple,U));H=sorted(set(sum((list(e) for e in U),[])));N=lambda x:{v for e in U if x in e for v in e if v!=x}
 caps=G['profilecaps'](U)
 B=[(a,b) for a,b in zip(H,H[1:]+H[:1]) if tuple(sorted((a,b))) in caps and all(len(N(c))<=2 for c in N(a)&N(b))]
 assert len(B)==T
 G['STORE']=[];G['masks'](U,cap);assert len(G['STORE'])==n
 from itertools import combinations
 landed=[]
 for W in G['STORE']:
  Nw=lambda x:{v for e in W if x in e for v in e if v!=x}
  if any(len(Nw(x)&Nw(y))>1 for x,y in combinations(range(10),2)):continue
  A=next(iter(set(range(10))-set(H))); must=set(H)-Nw(A)
  C=[(s,t) for s,t in B if not Nw(s)&Nw(t)]
  for k in range(max(0,11-len(W)),min(7,len(C))+1):
   good=False
   for fixed in combinations(C,k):
    need=must-set(v for e in fixed for v in e)
    if len(need)>7-k:continue
    good=True;break
   if good:break
  else:continue
  landed.append([list(e) for e in W])
 if i in target: assert [[*e] for e in U]==target[i][0] and sorted(landed)==sorted(target[i][1]) and len(landed)==8, (i,landed)
 print(i,n,len(landed))
