from pathlib import Path
import sys,json,base64,zlib,hashlib,subprocess,os
M=json.loads(Path('packed.json').read_text())
B=base64.b64decode(''.join(Path(p).read_text().strip()for p in M['parts']),validate=True)
raw=zlib.decompress(B);assert hashlib.sha256(raw).hexdigest()==M['sha256']
R=json.loads(raw);assert set(R)=={str(m) for m in range(6,14)}
env=dict(os.environ)
for name in ('BUDGET','SECTOR'):env.pop(name,None)
native='--native' in sys.argv;pure='--pure' in sys.argv;assert not(native and pure)
if native:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
for m in range(6,14):
 p=Path(f'm{m}.out');p2=Path(f'm{m}.pure.out');p2.write_text(p.read_text())
 Path(f'retries-{m}-pure.json').write_text(R[str(m)])
 if native or pure:
  assert subprocess.check_output(['node','combined.cjs' if native else 'pure.cjs','1','0',str(m)],text=True,env=env)==p.read_text()
  assert subprocess.check_output([sys.executable,'retry.py',str(m),'native' if native else 'pure'],text=True,env=env) is not None
  assert Path(f'retries-{m}-{"native" if native else "pure"}.json').read_text()==R[str(m)]
 if '--independent' in sys.argv:
  assert subprocess.check_output([sys.executable,'independent.py',str(m)],text=True)==Path(f'm{m}.audit.out').read_text()
for p in ('audit','word-proof'):
 z=subprocess.check_output([sys.executable,p+'.py'],text=True)
 assert z==Path(p+'.out').read_text(),p
 print(z,end='')
print('PASS h13: all 127 words force a common circle, with no cutoff.')
