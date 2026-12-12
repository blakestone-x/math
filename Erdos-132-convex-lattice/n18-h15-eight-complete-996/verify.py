from pathlib import Path
import subprocess,json,zlib,base64,sys,os
P=Path(__file__).resolve().parent;os.chdir(P)
env=dict(os.environ);env.pop('SECTOR',None);env.pop('BUDGET',None)
for m in range(5,16):
 s=Path(f'm{m}.out').read_text()
 assert subprocess.check_output(['node','pure.cjs','1','0',str(m)],text=True,env=env)==s
 d=base64.b64decode(s.splitlines()[1][8:]);Q=json.loads(zlib.decompress(d,-15))
 for i,r in enumerate(Q):
  a=subprocess.check_output(['node','labels-pure.cjs',str(m)],input=json.dumps(r),text=True,env=env)
  assert json.loads(a)==json.loads(Path(f'retry-{m}-{i}.json').read_text())
for script,expected in [('audit.py','audit.out'),('word-proof.py','word-proof.out'),('saturation.py','saturation.out')]:
 assert subprocess.check_output([sys.executable,script],text=True)==Path(expected).read_text()
print('PASS complete n18 h15 exactly-eight: pure replay, input denominators, terminal words, and saturation')
