from pathlib import Path
from fractions import Fraction as F
import os,contextlib,io
os.chdir(Path(__file__).resolve().parent)
def f(q):return 208*q*q-128*q+1
assert f(F(0))>0 and f(F(1,100))<0
assert f(F(3,5))<0 and f(F(5,8))>0
assert F(1,100)<F(4,13)<F(3,5)
# Strict monotonicity on each side of the quadratic vertex gives both roots.
for e in[0,1]:
 code=Path('sat291b.py').read_text().split('cand=set();trials=0')[0].replace('CRootOf(f,1)',f'CRootOf(f,{e})');G={}
 with contextlib.redirect_stdout(io.StringIO()):exec(compile(code,'sat291b.py','exec'),G)
 K,q,vals=G['K'],G['q'],G['vals']
 assert sorted(vals)==[1,2,3,4,5,6]
 assert vals[5]==3*K.one and vals[6]==(4*K.one-4*q)/3
 assert K.to_sympy(q).is_positive
 assert K.to_sympy(vals[6]-vals[5]).is_negative
 print('PASS embedding',e,'rank5=3;rank6=(4-4q)/3;rank6-rank5=-(5+4q)/3<0')
print('PASS both roots isolated in(0,1/100),(3/5,5/8); complete36-pair word matched; canonical highest rank6 strictly below rank5 in both embeddings.')
