from pathlib import Path
import json,subprocess
ROOT=Path(__file__).resolve().parent

def run(a):
 r=subprocess.run(a,cwd=ROOT,check=True,text=True,capture_output=True)
 print(r.stdout,end='',flush=True);return r.stdout
run(['python3','masks.py']);run(['python3','independent.py'])
paths=[f'masks-14-{s}.json' for s in [5,6,7]]
out=run(['node','terminal.cjs',*paths])
for s,count,groups,cases,nodes,maximum,unique in [(5,5711,1906,0,0,0,0),(6,11754,32468,263,47119,619,121),(7,15427,56122,2924,468006,1743,902)]:
 assert f'{count} chambers 10 group visits {groups} unresolved 0' in out
 r=json.loads((ROOT/f'masks-14-{s}.json.terminal').read_text())
 assert (len(r),sum(x['nodes'] for x in r),max([x['nodes'] for x in r]or[0]),len({tuple(x['D']) for x in r}))==(cases,nodes,maximum,unique)
 assert not any(x['cut'] or x['words'] for x in r)
 assert json.loads((ROOT/f'masks-14-{s}.json.open').read_text())==[]
run(['node','audit-rank.cjs',*paths[1:]])
for s in [6,7]:
 a=json.loads((ROOT/f'masks-14-{s}.json.audit-terminal').read_text());r=json.loads((ROOT/f'masks-14-{s}.json.terminal').read_text())
 assert {(x['c'],tuple(x['D'])) for x in a}=={(x['c'],tuple(x['D'])) for x in r}
 assert not any(x['cut'] or x['words'] for x in a)
 print('Alternate traversal',s,len(a),sum(x['nodes'] for x in a),max(x['nodes'] for x in a),flush=True)
print('PASS h14 nine-distance n18:32892 independently matched masks;90496 grouped visits;3187 exact terminal cases exhaust in515125 nodes,max1743;alternate traversals agree on all cases;zero complete rank words or cutoff exits.')
