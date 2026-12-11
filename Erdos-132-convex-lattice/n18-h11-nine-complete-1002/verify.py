from pathlib import Path
import json,subprocess,hashlib,sys
ROOT=Path(__file__).resolve().parent
FAST='--accelerated' in sys.argv

def run(args):
 r=subprocess.run(args,cwd=ROOT,check=True,text=True,capture_output=True)
 print(r.stdout,end='',flush=True);return r.stdout
run(['python3','circle-check.py']);run(['python3','masks.py']);run(['python3','independent.py'])
paths=[f'masks-11-{s}.json' for s in range(2,6)]
if FAST:run(['g++','-O3','-shared','-std=c++17','-fPIC','fast.cpp','-o','fast.node'])
out=run(['node','native.cjs' if FAST else 'terminal.cjs',*paths])
frozen_words=json.loads((ROOT/'ptolemy-words.json').read_text());expected=json.loads((ROOT/'expected.json').read_text());suffix='.native-terminal' if FAST else '.pure-terminal'
for s,count,groups in [(2,34,70),(3,124,170),(4,285,1610),(5,415,3298)]:
 assert f'{count} chambers 10 group visits {groups} ' in out
 raw=(ROOT/(f'masks-11-{s}.json'+suffix)).read_bytes();rows=json.loads(raw);e=expected[str(s)]
 assert hashlib.sha256(raw).hexdigest()==e['sha256']
 assert (len(rows),sum(x['nodes']for x in rows),max([x['nodes']for x in rows]or[0]),len({tuple(x['D'])for x in rows}),sum(len(x['words'])for x in rows))==(e['cases'],e['nodes'],e['max'],e['unique'],e['words'])
 assert not any(x['cut']for x in rows)
 # Open engine records are exactly the complete words handled below.
 opened=json.loads((ROOT/(f'masks-11-{s}.json'+('.native-open' if FAST else '.pure-open'))).read_text())
 assert opened==[{'c':x['c'],'D':x['D']} for x in rows if x['words']]
 if s==3:assert not any(x['words']for x in rows)
 if s in [4,5]:assert {tuple(w)for x in rows for w in x['words']}=={tuple(w)for x in frozen_words if x['sector']==s for w in x['words']}
run(['python3','arc-terminal.py',paths[0]+suffix])
run(['python3','ptolemy.py',paths[2]+suffix,paths[3]+suffix])
print('PASS n18 h11 exactly-nine:858 independently matched full masks,5148 grouped visits;all rank branches exhaust;all terminal words excluded by exact arc or Ptolemy arguments. No unresolved case remains.')
