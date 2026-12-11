import sympy as S,json,tempfile,subprocess,shutil
from pathlib import Path
P=Path(__file__).resolve().parent;x=S.symbols('x')
de=lambda a:S.Poly.from_list([S.Rational(v)for v in a],x,domain=S.QQ)
# Reconstruct exact candidate indices from the published deterministic generator.
with tempfile.TemporaryDirectory(prefix='c9-leaf-B-')as td:
 T=Path(td);shutil.copy2(P/'wordsB.json',T/'words.json')
 subprocess.run(['python3',str(P/'generateB.py')],cwd=T,check=True)
 C=json.loads((T/'candidates.json').read_text());M=json.loads((T/'model.json').read_text())
assert len(C)==2948
F=json.loads((P/'filteredB.json').read_text());assert not F['generic']
assert [r['index']for r in F['exceptional']]==[0,115,229,396,1138,2360]
V=[[de(a)for a in v]for v in M['V']];D=(V[0][0]-V[4][0])**2+(V[0][1]-V[4][1])**2/3
assert de(C[0]['X']).is_zero and de(C[0]['Y']).is_zero
count=0
for row in F['exceptional']:
 if row['index']==0:continue
 X,Y,Z=map(de,[C[row['index']][k]for k in ['X','Y','D']]);G=S.Poly(1,x,domain=S.QQ)
 for coeff in row['factors']:G*=de(coeff)
 assert S.gcd(G,Z).degree()==0
 for a,b in V:
  delta=(X-a*Z)**2+(Y-b*Z)**2/3-D*Z**2
  assert S.gcd(G,delta).degree()==0
  count+=1
assert count==45
print('PASS B families343/344: five noncenter residual rows,45 diameter-incidence gcds all constant; origin separately excluded by strict hull.')
