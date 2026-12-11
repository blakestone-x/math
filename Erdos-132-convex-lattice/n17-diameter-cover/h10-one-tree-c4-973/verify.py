import json,subprocess,sys
from pathlib import Path
def run(*cmd):return subprocess.check_output(cmd,text=True)
assert run(sys.executable,'filter.py')==Path('filter-replay.txt').read_text()
ref=Path('rank-replay.txt').read_text().splitlines()
for j,(i,U,W) in enumerate(json.loads(Path('three-masks.json').read_text())):
 got=run('node','rank.cjs',str(j),'127').splitlines()
 assert got==[ref[3*j].split(' ',2)[2],ref[3*j+1]]
 results=[json.loads(s.split(' ',1)[1]) for s in got]
 assert {c['c'] for c in results}=={0,1} and all(c['complete'] and c['leaves']==0 for c in results)
 print(i, [c['visits'] for c in results], 'no rank words')
