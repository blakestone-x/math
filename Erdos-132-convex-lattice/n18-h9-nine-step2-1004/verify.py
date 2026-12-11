from pathlib import Path
import subprocess,json,hashlib,sys
ROOT=Path(__file__).resolve().parent;FAST='--accelerated'in sys.argv

def run(a):
 r=subprocess.run(a,cwd=ROOT,text=True,capture_output=True,check=True);print(r.stdout,end='',flush=True);return r.stdout
run(['python3','degree-exact.py']);run(['python3','degree-modular.py']);run(['python3','masks.py']);run(['python3','independent.py'])
if FAST:run(['g++','-O3','-shared','-std=c++17','-fPIC','fast.cpp','-o','fast.node'])
out=run(['node','native.cjs'if FAST else'terminal.cjs','masks-9-2.json'])
assert '10 chambers 10 group visits 94 unresolved 14'in out
suffix='.native-terminal'if FAST else'.pure-terminal';raw=(ROOT/('masks-9-2.json'+suffix)).read_bytes();rows=json.loads(raw)
assert hashlib.sha256(raw).hexdigest()=='8a3e0251fc4a485d84cbef9d79f8b7d7c1d5e7ec597d1fe8e006ef10f58852a5'
assert (len(rows),sum(r['nodes']for r in rows),max(r['nodes']for r in rows),sum(len(r['words'])for r in rows),len({tuple(r['D'])for r in rows}))==(22,2114,406,358,4)
assert not any(r['cut']for r in rows)
run(['python3','terminal-proof.py','masks-9-2.json'+suffix])
print('PASS h9 exactly-nine step2: all10 masks and87 distinct words excluded; no cutoff or unresolved geometry remains. Steps3/4 are not included.')
