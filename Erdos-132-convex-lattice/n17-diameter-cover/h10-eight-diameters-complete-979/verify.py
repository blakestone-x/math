"""Optional fast native hot loops; pure JavaScript is the default checker."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from collections import Counter
import argparse,json,os,re,subprocess,sys

ap=argparse.ArgumentParser()
ap.add_argument('--accelerated',action='store_true')
ap.add_argument('--only',type=int,nargs='+')
a=ap.parse_args()
if a.accelerated:
 subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
expected=json.loads(Path('ledger.json').read_text())
from inclusion import masks,scope
assert sorted(map(int,expected))==sorted(scope)
def run(i):
 R=list(masks(i))
 assert len(R)==expected[str(i)]['counts'][0]
 p=Path(f'verify-rows-{i}.json')
 p.write_text(json.dumps(R,separators=(',',':'))+'\n')
 s=subprocess.check_output(['node','fast-rank.cjs' if a.accelerated else 'rank.cjs',str(p)],text=True)
 assert len(re.findall(r'^START ',s,re.M))==len(R)
 v=[json.loads(l[l.index('{'):]) for l in s.splitlines() if re.match(r'^\d+ \{',l)]
 assert len(v)==2*len(R) and all(v[k:k+2][0]['c']==0 and v[k:k+2][1]['c']==1 for k in range(0,len(v),2))
 W=[l.split()[-1] for l in s.splitlines() if l.startswith('ASSIGN')]
 out=[len(R),sum(o['visits'] for o in v),max(o['visits'] for o in v),sum(o['leaves'] for o in v),sum(not o['complete'] for o in v)]
 exp=expected[str(i)]
 assert out==exp['counts'] and sorted(W)==sorted(exp['words']) and not out[-1],(i,out)
 print(i,out,flush=True)
 p.unlink()
 return W
with ThreadPoolExecutor(max_workers=3) as ex:
 out=sum(ex.map(run,a.only or sorted(scope)),[])
 if a.only: sys.exit(0)
r=Path('residual.in').read_text()
assert set(''.join(x.split()) for x in r.splitlines()[1:])==set(out) and len(out)==43
subprocess.run(['c++','-std=c++17','-O3','gram-pivot.cpp','-o','gram-pivot'],check=True)
p=subprocess.check_output(['./gram-pivot','0','1009','1'],input=r,text=True)
rank=[int(l.split()[1]) for l in p.splitlines()]
assert len(rank)==36 and rank[3]==116 and rank[13]==119 and rank.count(120)==34
sat=json.loads(subprocess.check_output([sys.executable,'saturated.py'],input=json.dumps({'labels':[list(map(int,r.splitlines()[14].split()))],'chambers':[]}),text=True))
assert len(sat)==1 and sat[0]['closed'] and sat[0]['rank']==119 and sat[0]['dimension']==1
assert sat[0]['degenerate']==[[1,0,0,0,0,0,0,0]]
print('34 full cubic spans and one binary-saturated deficient span verified.')
Path('residual.pivots').write_text(p)
subprocess.run([sys.executable,'solve-one.py'],check=True)
subprocess.run([sys.executable,'quad-occ.py'],check=True)
print('Verified the 32 remaining tree types; no seventeen-point extension exists.')
