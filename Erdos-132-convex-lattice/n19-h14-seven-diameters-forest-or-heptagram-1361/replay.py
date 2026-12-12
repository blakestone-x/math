"""Python 3.10+ and Node. Full original seven-edge/low-endpoint and high-degree proof replay."""
from pathlib import Path
import argparse,base64,csv,hashlib,json,lzma,subprocess,sys,tempfile
from collections import Counter
P=Path(__file__).resolve().parent
a=argparse.ArgumentParser();a.add_argument('--base',type=Path,default=P.parent/'n19-h14-m6-eight-and-twelve-endpoint-1248'/'twelve');a.add_argument('--census-only',action='store_true');a.add_argument('--full',action='store_true');a.add_argument('--extract',type=Path);a=a.parse_args()
def H(b):return hashlib.sha256(b).hexdigest()
for l in (P/'SHA256SUMS').read_text().splitlines():
 h,f=l.split(None,1);assert H((P/f).read_bytes())==h
with tempfile.TemporaryDirectory() as d:
 T=Path(d)
 for l in (P/'DEPENDENCIES.sha256').read_text().splitlines():
  h,f=l.split(None,1);b=(a.base/f).read_bytes();assert H(b)==h;(T/f).write_bytes(b)
 def patch(f,changes):
  q=T/f;s=q.read_text()
  for x,y in changes:assert s.count(x)==1;s=s.replace(x,y)
  q.write_text(s)
 patch('independent.cjs',[('if(v.size!==12)return [];','if(v.size!==7 && ![...v].some(x=>r.U.filter(e=>e.includes(x)).length>=5))return [];')])
 patch('verify-durable.py',[('solve(6)','solve(7)'),('len(rows)==9409','len(rows)==18969'),('h14-m6-active12','h14-m7-seven-or-five'),('len(set(sum(U,())))==12','len(set(sum(U,())))==7 or max(sum(U,()).count(x) for x in set(sum(U,())))>=5'),('len(shape_indices)==7','len(shape_indices)==318'),('len(counts)==7','len(counts)==318')])
 sys.path.insert(0,str(T));from generate import solve
 def canon(U):return min(tuple(sorted(tuple(sorted(((s*x+k)%14,(s*y+k)%14))) for x,y in U)) for s in (-1,1) for k in range(14))
 R=solve(7);J=json.loads(subprocess.check_output(['node','independent.cjs','--types','7'],cwd=T));assert len(R)==len(J)==18969 and {canon(U) for U in R}=={canon(U) for U in J}
 print('PASS all 18,969 cyclic diameter orbits',flush=True)
 b=subprocess.check_output(['node','independent.cjs','7'],cwd=T);(T/'masks.json').write_bytes(b)
 files=json.loads(lzma.decompress(base64.b64decode(''.join(q.read_text().strip() for q in sorted(P.glob('payload-*.b64'))),validate=True)))
 if a.extract:a.extract.mkdir(exist_ok=False)
 expected={}
 for f,h,s in files:
  assert Path(f).name==f and H(s.encode())==h;expected[f]=s.encode()
  if a.extract:(a.extract/f).write_bytes(s.encode())
 assert b==expected['masks.json']
 rows={canon(r['U']):r for r in json.loads(b)};assert len(rows)==318
 counts=Counter();sector=Counter()
 for i,U in enumerate(R):
  deg=Counter(x for e in U for x in e);o,d=len(deg),max(deg.values());counts[o,d]+=1
  if o==7 or d>=5:
   r=rows[canon(U)];sector[o,d]+=r['count']
 assert min(k[0] for k in counts)==7 and sum(sector.values())==53712
 print('PASS all 318 selected independent raw mask counts',flush=True)
 sys.path.insert(0,str(P));from checkblocks import blocks
 known=blocks(expected['receipt.txt'].decode())
 picked={i for i,U in enumerate(R) if len(set(sum(U,())))==7 or max(Counter(sum(U,())).values())>=5}
 assert picked-known.keys()=={18967} and len(known)==317
 assert R[18967]==((0,6),(0,8),(2,8),(2,10),(4,10),(4,12),(6,12))
 for i,(block,metrics) in known.items():
  assert rows[canon(R[i])]['count']==metrics[0]
 assert tuple(map(sum,zip(*(v[1] for v in known.values()))))==(52241,26677,25564,31678,7003,3319,0,3319,567760,51,237775,94)
 keylines=['id\tdecision\tcanonical_diameter_edges\traw_masks']
 for i in sorted(picked):
  K=canon(R[i]);es=','.join(f'{a}-{b}' for a,b in K)
  keylines.append(f"{i}\t{'excluded' if i in known else 'unresolved'}\t{es}\t{rows[K]['count']}")
 keys='\n'.join(keylines)+'\n';assert keys.encode()==expected['keys.tsv']
 print('PASS 317 exact complete blocks; sole excluded-from-proof index is 18967',flush=True)
 if not a.census_only:
  ids=sorted(known) if a.full else [0,8247]
  b=subprocess.check_output([sys.executable,'-B','verify-durable.py','--indices',','.join(map(str,ids))],cwd=T)
  z=blocks(b.decode());assert set(z)==set(ids) and all(z[i]==known[i] for i in ids)
  assert b.endswith(f'PASS all {len(ids)} diameter types in h14-m7-seven-or-five\n'.encode())
  print('PASS empty-cache exact replay of',len(ids),'types',flush=True)
