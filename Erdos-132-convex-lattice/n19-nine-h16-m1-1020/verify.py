from pathlib import Path
import tempfile,subprocess,json,shutil
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent
U=solve(1);assert {tuple(map(tuple,u))for u in U}=={((0,7),),((0,8),)}
J=json.loads(subprocess.check_output(['node',str(P/'independent.cjs'),'1'],text=True));assert J==json.loads((P/'independent.json').read_text())
assert {tuple(map(tuple,r['U'])):(r['off'],r['count'])for r in J}=={((0,7),):(3,278),((0,8),):(3,247)}
with tempfile.TemporaryDirectory(prefix='n19-h16-m1-')as t:
 T=Path(t);shutil.copy2(P/'rank-stdin.cjs',T/'rank-stdin.cjs');ledger=[]
 for s,c in [(7,278),(8,247)]:
  D=fullmasks([(0,s)],17);assert len(D)==c
  name=f'step{s}.json';text=subprocess.check_output(['node','rank-stdin.cjs',name],cwd=T,input=json.dumps(dict(n=n,U=[[0,s]],D=D)),text=True)
  ledger.append(text);assert json.loads((T/(name+'.open')).read_text())==[]
 assert ''.join(ledger)==(P/'rank.out').read_text()
print('PASS h16 mD1:two exact diameter types;525 full d-masks;420 grouped visits;all20 chambers excluded')
