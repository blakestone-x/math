"Reconstruct all 32 unclosed diameter tree inputs after batch 978."
import json
from pathlib import Path
from itertools import combinations
ROOT=Path(__file__).resolve().parent
allrows=json.loads((ROOT/'one-masks-8.json').read_text())
scope=(set(range(91))-
 {i for i,r in enumerate(allrows) if r[4]==0}-
 {16,18,31}-
 {0,2,6,7,12,14,58}-
 {22,23,27,28,33,35,40,41,42,43,44,52,53,54,55,56,73,77,79,82,83,84}-
 {1,10,17,24,30,46,72,76,80})
assert scope=={19,21,25,26,32,34,47,48,51,59,60,62,63,64,65,66,68,69,74,78,85,20,29,57,70,71,75,86,87,88,89,90}
s=(ROOT/'pairs-input.py').read_text().split('if __name__')[0]
k='if not q:return int(all(v<=selected for e,v in needs.items() if e in selected))'
assert s.count(k)==1
H={}
exec(s.replace(k,'if not q:\n   if all(v<=selected for e,v in needs.items() if e in selected):STORE.append(sorted(selected))\n   return 1'),H)
def masks(i):
 U,T,mix,old,N=allrows[i];U=list(map(tuple,U))
 S=sorted(set(v for e in U for v in e));A=next(iter(set(range(10))-set(S)))
 Nb=lambda E,s:{v for e in E if s in e for v in e if v!=s}
 B=[(a,b) for a,b in zip(S,S[1:]+S[:1]) if tuple(sorted((a,b))) in H['profilecaps'](U) and all(len(Nb(U,c))<=2 for c in Nb(U,a)&Nb(U,b))]
 assert len(B)==T
 H['STORE']=[];H['masks'](U,mix);assert len(H['STORE'])==N
 for W in H['STORE']:
  if len(W)>8: continue
  if any(len(Nb(W,a)&Nb(W,b))>1 for a,b in combinations(range(10),2)):continue
  must=set(S)-Nb(W,A)
  C=[(a,b) for a,b in B if not (Nb(W,a)&Nb(W,b))]
  if any(len(must-{v for e in F for v in e})<=7-k for k in range(max(0,11-len(W)),min(7,len(C))+1) for F in combinations(C,k)):
   yield [i,U,W]
if __name__=='__main__':
 d={i:list(masks(i)) for i in sorted(scope)}
 assert sum(len(r) for r in d.values())==5732
 Path('all-rows.json').write_text(json.dumps(d,separators=(',',':'))+'\n')
 print({i:len(r) for i,r in d.items()})
