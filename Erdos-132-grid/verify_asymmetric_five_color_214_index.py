"""Verify output of the nonlifting AP3 projection against the 214-fiber index."""
import collections,json,sys
from pathlib import Path
I=json.loads(Path("asymmetric-five-color-214-index.json").read_text())
D={
 ('A',1):((952,0,0,7),(27048,5432,5432,49),(488364,17339,0,0),(10176314,58974,0,0)),
 ('A',3):((728,0,0,6),(20384,4816,4816,43),(361178,14635,0,0),(7580213,50903,0,0)),
 ('A',6):((616,0,0,2),(21952,6048,6048,60),(398390,19601,0,0),(9101838,72737,0,0)),
 ('B',1):((560,0,0,5),(18648,2856,2856,30),(301708,8293,0,0),(6407979,28172,0,0)),
 ('B',4):((280,0,0,2),(15008,3024,3024,27),(248937,7883,0,0),(5570804,26322,0,0))}
roots=collections.defaultdict(set);seen=set()
for line in sys.stdin:
 x=json.loads(line);k=(x['family'],x['sample2']);r=x['rank']
 assert (k,r) not in seen
 seen.add((k,r))
 g=x['guards'];assert (x['seen'],x['ordered'],x['capacity'],len(g))==D[k][r]
 roots[k].update(map(tuple,g))
assert seen=={(k,r) for k in D for r in range(4)}
for e in I['chambers']:
 k=e['family'],e['sample2']
 assert roots[k]==set(map(tuple,e['roots']))
 print(json.dumps({'family':k[0],'sample2':k[1],'roots':len(roots[k]),'rational':sum(not x[2] for x in roots[k])}))
assert sum(map(len,roots.values()))==214
