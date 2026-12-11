from pathlib import Path
import json,subprocess,itertools,tempfile,os,shutil,sys
from generate import fullmasks
P=Path(__file__).resolve().parent
import base64,gzip,hashlib
H=json.loads((P/'compressed-ledgers.json').read_text())
def read(f):
 if f not in H:return (P/f).read_text()
 r=H[f]
 b=b''.join((P/p).read_bytes().strip() for p in r['parts'])
 x=gzip.decompress(base64.b64decode(b,validate=True))
 assert hashlib.sha256(x).hexdigest()==r['sha256']
 return x.decode('utf-8')

M=fullmasks(((0,6),),13);assert len(M)==767
C9=json.loads(read('c9-cases.json'));C11=json.loads((P/'c11-cases.json').read_text());assert len(C9)==30 and len(C11)==2
keys=set()
for c in C9+C11:
 i=c['full_mask_index'];assert i not in keys;keys.add(i)
 assert M[i]==[tuple(e)for e in c['D']]and c['U']==[[0,6]]and c['n']==12
 E={tuple(e)for e in c['D']}
 if c in C9:
  for w in c['witnesses']:
   V=w['cycle_hull'];cy=w['cycle'];ex=w['extra'];gone=w['deleted']
   assert gone in[0,6]and len(V)==9 and V==sorted(set(V))and len(cy)==9 and set(cy)==set(V)
   assert sorted(V+ex)==sorted(set(range(12))-{gone})and len(ex)==2
   ce={tuple(sorted((a,b)))for a,b in zip(cy,cy[1:]+cy[:1])}
   assert len(ce)==9 and ce=={e for e in E if set(e)<=set(V)}
   assert all(min((V.index(a)-V.index(b))%9,(V.index(b)-V.index(a))%9)==4 for a,b in ce)
 else:
  cy=c['cycle'];gone=c['deleted'];V=sorted(set(range(12))-{gone})
  assert gone in[0,6]and len(cy)==11 and set(cy)==set(V)
  assert all(tuple(sorted((a,b)))in E for a,b in zip(cy,cy[1:]+cy[:1]))
  assert all(min((V.index(a)-V.index(b))%11,(V.index(b)-V.index(a))%11)==5 for a,b in zip(cy,cy[1:]+cy[:1]))
print('PASS raw767 census;30C9+2C11 exact analytic witnesses')
s=(P/'rank-circle.cjs').read_text();base=(P/'base-rank-terminal.cjs').read_text()
def strip(t):
 a=t.index('function circle(L,H)');b=t.index('\nlet C=',a);return t[:a]+t[b:]
assert strip(s)==strip(base)
assert (P/'rank-circle-reverse.cjs').read_text()==s.replace('for(let r=L[k];r<=H[k];r++)','for(let r=H[k];r>=L[k];r--)')
with tempfile.TemporaryDirectory(prefix='balanced-h12-')as td:
 T=Path(td)
 txt=subprocess.check_output(['node','--max-old-space-size=512',str(P/'rank-masks.cjs'),'step6'],cwd=T,input=json.dumps(dict(n=12,U=[[0,6]],D=M)),text=True)
 assert txt==(P/'grouped.txt').read_text()
 rows=json.loads((T/'step6.open').read_text());assert rows==json.loads(read('step6.open'))and len(rows)==1780
 terminals=sorted({tuple(sorted(r['D']))for r in rows});assert len(terminals)==408
 pairs=list(itertools.combinations(range(12),2));coverage=[];paths=[];(T/'terminals').mkdir()
 for k,t in enumerate(terminals):
  d=[pairs[i]for i in t];raw=M.index(d);analytic=raw in keys
  coverage.append(dict(terminal=k,raw=raw,D=[list(e)for e in d],analytic=analytic))
  if not analytic:
   name=f'terminals/mask{k}.json';paths.append(name);(T/name).write_text(json.dumps(dict(n=12,U=[[0,6]],D=d,off=7)))
 assert coverage==json.loads(read('coverage.json'))and len(paths)==376
 assert sum(r['analytic']for r in coverage)==32
 print('PASS fresh5650groupvisits1780rows408terminals=32analytic+376rank')
 for engine,out in [('rank-circle.cjs','rank.txt'),('rank-circle-reverse.cjs','reverse.txt')]:
  txt=read(out) if '--compact' in sys.argv else subprocess.check_output(['node','--max-old-space-size=512',str(P/engine),*paths],cwd=T,env=dict(os.environ,BUDGET='20000'),text=True)
  assert txt==read(out)
  R=[json.loads(x)for x in txt.splitlines()];assert len(R)==376 and [r['path']for r in R]==paths
  assert all(r['closed']==10 and r['opens']==[]for r in R)
  assert sum(r['nodes'] for r in R)==871609
  print('PASS',('saved receipt' if '--compact' in sys.argv else 'fresh'),engine,'3760chambers',sum(r['nodes']for r in R),'visits; no opens')
print('PASS complete balanced h12 uniqueD06 sector, conditional on explicitly pinned geometric component theorems. No wider diameter multiplicity claim.')
