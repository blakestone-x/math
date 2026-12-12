from pathlib import Path
import tempfile,shutil,subprocess,json,sys
from generate import solve,profilecaps,fullmasks,n
P=Path(__file__).resolve().parent
last=int(sys.argv[1])if len(sys.argv)>1 else 2
with tempfile.TemporaryDirectory(prefix='n19-lowD-stream-') as t:
 T=Path(t)
 for f in P.iterdir():
  if f.is_file():shutil.copy2(f,T/f.name)
 for m in range(1,last+1):
  R=json.loads((P/f'gen{m}.out').read_text().split(' ',3)[3]);Ulist=solve(m);assert len(R)==len(Ulist)
  ledger=[]
  for i,U in enumerate(Ulist):
   c=profilecaps(U);D=fullmasks(U,20-c);assert R[i]==[i,c,len(D)]
   if not D:continue
   label=f'm{m}-u{i}.json'+('.gz'if m>=3 else '')
   a=subprocess.check_output(['node','--max-old-space-size=512','rank-stdin.cjs',label],input=json.dumps(dict(n=n,U=U,D=D)),cwd=T,text=True)
   ledger.append(a);assert json.loads((T/(label+'.open')).read_text())==[]
   del D
  assert ''.join(ledger)==(P/f'rank{m}.out').read_text()
 a=subprocess.check_output(['python3','audit.py',*[str(m)for m in range(1,last+1)]],cwd=T,text=True)
 expected=''.join((P/'audit12.out').read_text().splitlines(keepends=True)[:last])+((P/'audit3.out').read_text()if last>=3 else '')
 assert a==expected
print(f'PASS streamed n19 h17 mD1..{last}: independent census and every rank chamber; no masks written to disk')
