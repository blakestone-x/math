from pathlib import Path
import json,subprocess
ROOT=Path(__file__).resolve().parent

def run(a):
 r=subprocess.run(a,cwd=ROOT,check=True,text=True,capture_output=True)
 print(r.stdout,end='',flush=True);return r.stdout
run(['python3','masks.py']);run(['python3','independent.py'])
paths=[f'masks-13-{s}.json' for s in [4,5,6]]
out=run(['node','terminal.cjs',*paths])
for s,count,groups,cases,nodes,maximum,unique in [(4,3245,1584,0,0,0,0),(5,7825,25370,392,15132,139,186),(6,12172,68362,7966,442142,4051,2239)]:
 assert f'{count} chambers 10 group visits {groups} unresolved 0' in out
 r=json.loads((ROOT/f'masks-13-{s}.json.terminal').read_text())
 assert (len(r),sum(x['nodes'] for x in r),max([x['nodes'] for x in r]or[0]),len({tuple(x['D']) for x in r}))==(cases,nodes,maximum,unique)
 assert not any(x['cut'] or x['words'] for x in r)
 assert json.loads((ROOT/f'masks-13-{s}.json.open').read_text())==[]
print('PASS h13 nine-distance n18:23242 independently matched masks;95316 grouped visits;8358 exact terminal cases exhaust in457274 nodes,max4051;zero complete rank words or cutoff exits.')
