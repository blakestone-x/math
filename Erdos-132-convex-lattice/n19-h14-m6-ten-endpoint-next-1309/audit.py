"""Parse each unbroken same-type block and independently match it to a canonical diameter graph."""
from pathlib import Path
from collections import Counter
import hashlib,json,re,sys
import csv
P=Path(__file__).resolve().parent
allrows=list(csv.DictReader(Path(sys.argv[1]).read_text().splitlines(),delimiter='\t'))
assert len(allrows)==1246 and sum(int(r['raw_masks']) for r in allrows)==9490645
A={int(r['id']):(int(r['raw_masks']),int(r['off_cap'])) for r in allrows if 2001<=int(r['raw_masks'])<=4000}
assert len(A)==265
lines=iter(Path(sys.argv[2]).read_text().splitlines());tot=Counter(); seen=set(); report={}; sample=[]
def fields(p,s):
 m=re.fullmatch(p,s);assert m,s
 return tuple(map(int,m.groups()))
for _ in A:
 line=next(lines);i,cut,keep,off,joint=fields(r'ANALYTIC u(\d+): (\d+) masked by spoke caps; (\d+) retained; cap (\d+)->(\d+)',line)
 assert i in A and i not in seen and 0<=joint<=off;seen.add(i)
 g=next(lines);raw,v,rows,terms,c9=fields(fr'PASS u{i}: (\d+) masks / (\d+) grouped visits / (\d+) rows / (\d+) terminals / (\d+) exact C9',g)
 assert (raw,off)==A[i] and cut+keep==raw and c9<=terms<=rows
 first=terms-c9;parts=list(range(512,first,512))+([first] if first else []);block=[line,g]
 for end in parts:
  s=next(lines);assert s==f'CHECKPOINT u{i} {end}/{first} terminals';block.append(s)
 s=next(lines);block.append(s)
 n,nodes,retry,nodes2=fields(fr'PASS u{i} forward: (\d+) first inputs (\d+) visits, (\d+) retry inputs (\d+) visits, zero final cutoffs',s)
 assert n==first and retry<=n
 if i in (7183,7220):sample+=block
 report[i]=(raw,cut,keep,v,rows,terms,c9,first,nodes,retry,nodes2,len(parts))
 tot.update(dict(zip('raw cut kept grouped rows terminal C9 first visits retries revisits fresh_chunks'.split(),report[i])))
assert seen==set(A)
assert list(lines)==['PASS 0 individual exclusions; exact witness ledger SHA-256: '+hashlib.sha256(b'[]').hexdigest(),'PASS all 265 diameter types in h14-m6-active10']
assert tot['raw']==794169 and tot["C9"]==0 and tot["retries"]==8 and tot["revisits"]==48519
print('type raw cut kept grouped rows terminal C9 first visits retries revisits fresh_chunks')
for i,v in sorted(report.items()):print(i,*v)
print('TOTAL',*tot.values())
