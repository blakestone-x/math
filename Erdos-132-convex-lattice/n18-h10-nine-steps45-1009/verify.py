import subprocess,sys,json
from pathlib import Path
from restore import restore
restore()

def run(*args):subprocess.run(args,check=True)
expected={}
for step,nt,nv,nw,nd in [(4,150,1071979,309,52),(5,200,10631810,2240,314)]:
 path=f'masks-10-{step}.json.'+('native-terminal' if step==4 else 'million-terminal')
 T=json.loads(Path(path).read_text())
 assert len(T)==nt and sum(t['nodes']for t in T)==nv and not any(t['cut']for t in T)
 assert sum(len(t['words'])for t in T)==nw
 assert len({tuple(w)for t in T for w in t['words']})==nd
 expected[step]=T
 print('PASS complete saved rank receipt',step,nt,nv,nw,nd,flush=True)
for script in ['verify-masks.py','verify-certificates.py','verify-certificates5.py','verify-families.py','verify-normalforms.py','golden-extension-permissive.py','golden-extension5.py']:
 run(sys.executable,script)
for step,index in [(4,0),(4,5),(5,4),(5,18)]:run(sys.executable,'twenty-extension.py',str(step),str(index))
if '--search' in sys.argv:
 run('g++','-O3','-std=c++17','-fPIC','-shared','fast.cpp','-o','fast.node')
 run('node','million.cjs','masks-10-4.json','masks-10-5.json')
 for step in [4,5]:
  assert json.loads(Path(f'masks-10-{step}.json.million-terminal').read_text())==expected[step]
if '--pure' in sys.argv:
 run('node','pure-million.cjs','masks-10-4.json','masks-10-5.json')
 for step in [4,5]:assert json.loads(Path(f'masks-10-{step}.json.circle-terminal').read_text())==expected[step]
print('PASS both h10 steps4/5, conditional on the stated strict-lens and degree-six dependencies',flush=True)
