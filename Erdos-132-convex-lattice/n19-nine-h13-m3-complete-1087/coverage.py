"""Exact disjoint coverage of all necessary h13, mD3 types; audits receipts."""
from generate import solve
from base_contact import cap
from pathlib import Path
from collections import Counter, defaultdict
import json,re
P=Path(__file__).resolve().parent
rows=solve(3)
assert len(rows)==218
def label(U):
 V=set(sum(U,()))
 if len(V)==3 or any(all(v in e for e in U) for v in V):return "1077"
 adjacent=any((v+1)%13 in V for v in V)
 if len(V)==4:return "1078"
 if not adjacent:return "1080" if len(V)==5 else "1077"
 b=cap(U)[0]
 return ({7:"1081",8:"1084",9:"1086",10:"refined"} if len(V)==5
         else {7:"1082",8:"match8",9:"match9",10:"match10"})[b]
group=defaultdict(list)
for i,U in enumerate(rows):group[label(U)].append(i)
expected={"1077":12,"1078":33,"1080":19,"1081":19,"1082":9,"1084":35,"1086":26,
          "refined":15,"match8":28,"match9":19,"match10":3}
assert {k:len(v) for k,v in group.items()}==expected
assert json.loads((P/'coverage.json').read_text())==group
prior=json.loads((P/'prior-coverage.json').read_text())
assert len(prior['receipts'])==7
for r in prior['receipts']:
 assert r['idx']==group[r['n']] and r['rank']+r['empty']==len(r['idx'])
for k,files in {
  "refined": ["forward-refined.txt"],
  "match8":["forward-match8-early.txt","forward-match8-late.txt"],
  "match9":["forward-match9.txt"],
  "match10":["forward-match10.txt"]
}.items():
 T='\n'.join((P/f).read_text() for f in files)
 raw=[list(map(int,q)) for q in re.findall(r'PASS u(\d+): (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9',T)]
 rank=[list(map(int,q)) for q in re.findall(r'PASS u(\d+) forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs',T)]
 zero=list(map(int,re.findall(r'PASS u(\d+): zero masks',T)))
 assert sorted([r[0] for r in raw]+zero)==group[k]
 assert [r[0] for r in raw]==[r[0] for r in rank]
 assert all(q[4]==q[5]+r[1] for q,r in zip(raw,rank))
 a,b,c,d,e=[sum(q[i] for q in raw) for i in range(1,6)];f,g,h,j=[sum(q[i] for q in rank) for i in range(1,5)]
 print(k,len(group[k]),a,b,c,d,e,f,g,h,j)
print('PASS all 218 cyclic types assigned once: 153 prior + 65 new completed forward receipts')
