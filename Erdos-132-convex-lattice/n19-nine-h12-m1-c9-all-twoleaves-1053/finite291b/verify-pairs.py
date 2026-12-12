from pathlib import Path
import os,runpy,itertools,contextlib,io
os.chdir(Path(__file__).resolve().parent)
with contextlib.redirect_stdout(io.StringIO()): G=runpy.run_path('sat291b.py')
P,news,parents,dist,S,K=[G[k]for k in ['P','news','parents','dist','S','K']]
I={next(iter(J)):i for i,J in enumerate(parents)if len(J)==1}
assert sum(len(J)==1 for J in parents)==3 and set(I)=={2,5,8}
for a in sorted(I):
 i=I[a];print('parent',a,'coordinates',[str(K.to_sympy(x))for x in P[i]],'new',sorted(str(K.to_sympy(x))for x in news[i]))
for a,b in itertools.combinations(sorted(I),2):
 i,j=I[a],I[b];v=dist(P[i],P[j]);new=news[i]|news[j]|({v}-S)
 assert len(new)==3
 print('PAIR',a,b,'squared distance',str(K.to_sympy(v)),'new union',sorted(str(K.to_sympy(x))for x in new),'count',len(new))
print('PASS exactly3 singleton candidates; all3 pairs force9 total positive lengths. No embedding filtering used.')
