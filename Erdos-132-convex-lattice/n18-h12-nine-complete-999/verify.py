from pathlib import Path
import json,subprocess,hashlib,sys
ROOT=Path(__file__).resolve().parent
FAST='--accelerated' in sys.argv

def run(a):
 r=subprocess.run(a,cwd=ROOT,check=True,text=True,capture_output=True)
 print(r.stdout,end='',flush=True);return r.stdout
run(['python3','circle-check.py']);run(['python3','masks.py']);run(['python3','independent.py'])
paths=[f'masks-12-{s}.json' for s in [3,4,5,6]]
if FAST:
 run(['g++','-O3','-shared','-std=c++17','-fPIC','fast.cpp','-o','fast.node'])
 out=run(['node','native.cjs',*paths])
else:
 out=run(['node','terminal.cjs',*paths[:3]])+run(['node','circle-terminal.cjs',paths[3]])
expected=json.loads((ROOT/'expected.json').read_text())
for s,count,groups in [(3,1276,1010),(4,3744,14808),(5,6769,43298),(6,8112,62814)]:
 assert f'{count} chambers 10 group visits {groups} unresolved 0' in out
 suffix='.native-terminal' if FAST else ('.circle-terminal' if s==6 else '.terminal')
 raw=(ROOT/(f'masks-12-{s}.json'+suffix)).read_bytes();rows=json.loads(raw);e=expected[str(s)]
 assert hashlib.sha256(raw).hexdigest()==e['sha256']
 assert (len(rows),sum(x['nodes'] for x in rows),max([x['nodes'] for x in rows]or[0]),len({tuple(x['D']) for x in rows}))==(e['cases'],e['nodes'],e['max'],e['unique'])
 assert not any(x['cut'] or x['words'] for x in rows)
 suffix='.native-open' if FAST else ('.circle-open' if s==6 else '.open')
 assert json.loads((ROOT/(f'masks-12-{s}.json'+suffix)).read_text())==[]
print('PASS h12 nine-distance n18:19901 independently matched masks;121930 grouped visits;24850 terminal cases;8591331 nodes,max24052;all complete records match frozen pure hashes;zero words/cutoffs. Scoped circle blocks require BOTH unique-diameter endpoints.')
