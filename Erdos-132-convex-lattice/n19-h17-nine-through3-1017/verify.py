from pathlib import Path
import tempfile,shutil,subprocess,json
P=Path(__file__).resolve().parent
with tempfile.TemporaryDirectory(prefix='n19-lowD-verify-') as t:
 T=Path(t)
 for f in P.iterdir():
  if f.is_file():shutil.copy2(f,T/f.name)
 for m in [1,2]:
  a=subprocess.check_output(['python3','generate.py',str(m)],cwd=T,text=True)
  assert a==(P/f'gen{m}.out').read_text()
  files=sorted(T.glob(f'm{m}-u*.json'),key=lambda f:int(f.stem.split('u')[1]))
  a=subprocess.check_output(['node','rank.cjs',*[f.name for f in files]],cwd=T,text=True)
  assert a==(P/f'rank{m}.out').read_text()
  for f in files:assert json.loads(Path(str(f)+'.open').read_text())==[]
 a=subprocess.check_output(['python3','audit.py','1','2'],cwd=T,text=True)
 assert a==(P/'audit12.out').read_text()
print('PASS n19 h17 mD=1 or2: independent full census; all rank chambers excluded')
