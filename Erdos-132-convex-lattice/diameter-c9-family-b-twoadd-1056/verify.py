from pathlib import Path
import sympy as S,json,itertools,tempfile,shutil,subprocess,sys
P=Path(__file__).resolve().parent;x=S.symbols('x');de=lambda a:S.Poly.from_list(list(map(S.Rational,a)),x,domain=S.QQ)
with tempfile.TemporaryDirectory(prefix='c9-B-pairs-')as td:
 T=Path(td);shutil.copy(P/'words.json',T/'words.json')
 subprocess.run([sys.executable,str(P/'generate.py')],cwd=T,check=True,stdout=subprocess.DEVNULL)
 C=json.loads((T/'candidates.json').read_text());M=json.loads((T/'model.json').read_text())
assert len(C)==2948
F=json.loads((P/'filtered.json').read_text());assert not F['generic']
assert [r['index']for r in F['exceptional']]==[0,115,229,396,1138,2360]
fac={}
for row in F['exceptional']:
 for coeff in row['factors']:fac.setdefault(tuple(coeff),[]).append(row['index'])
assert len(fac)==9
G=[de(k)for k in fac]
assert all(g.is_irreducible for g in G)
assert all(S.gcd(g,h).degree()==0 for g,h in itertools.combinations(G,2))
V=[[de(a)for a in v]for v in M['V']]
for coeff,indices in fac.items():
 g=de(coeff);red=lambda a:S.rem(a,g);L={red(de(a))for a in M['L']};assert len(L)==7 and S.Poly(0,x,domain=S.QQ)not in L
 R=[]
 for i in indices:
  row=C[i];den=de(row['D']);assert S.gcd(den,g).degree()==0
  inv=S.invert(den,g);v=tuple(red(de(row[k])*inv)for k in['X','Y'])
  if v not in R:R.append(v)
 print('FACTOR',coeff,'rows',indices,'distinct coordinate residues',len(R))
 if len(R)==1:continue
 assert indices==[396,1138,2360] and len(R)==3
 assert coeff==('1','-16','24','32','-32')
 def dist(a,b):return red((a[0]-b[0])**2+(a[1]-b[1])**2/3)
 u=red(S.Poly(x**3/2-4*x*x+2*x+12,x,domain=S.QQ));v=red(S.Poly(2*x**3-6*x*x+16,x,domain=S.QQ))
 assert u!=v and u not in L and v not in L and not u.is_zero and not v.is_zero
 for a in R:assert {dist(a,b)for b in V}-L=={u}
 for a,b in itertools.combinations(R,2):assert dist(a,b)==v
 print('PASS all3 unordered pairs add2 distinct positive squared lengths beyond7core; u=',str(u.as_expr()),'v=',str(v.as_expr()))
print('PASS at most ONE additional point for either continuous C9 family343/344 at every admissible real parameter; total at most10. Exact equality checks cover all conjugate embeddings.')
