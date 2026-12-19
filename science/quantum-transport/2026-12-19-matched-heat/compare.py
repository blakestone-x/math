"""Compare independent 50-digit quadrature with rational interval certificates."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import sys,json
base=Path(sys.argv[1])
sys.path.insert(0,str(base.resolve()))
from verify_heat import run
rows=json.loads((base/'designs.json').read_text(),parse_float=F,parse_int=F)
tests=json.loads(Path(sys.argv[2]).read_text())
n=0
for row,cases in zip(rows,tests,strict=True):
    args=[()] if len(cases)==1 else product(*[[row['Tmin'],1]]*2,*[[0,row['Kmax']]]*3)
    for a,values in zip(args,cases,strict=True):
        intervals=run(row,*a)
        for i,(s,box) in enumerate(zip(values[:-1],intervals,strict=True)):
            assert box.lo<=F(s)<=box.hi,(row['name'],a,i,s,float(box.lo-F(s)),float(box.hi-F(s)))
            n+=1
assert n==360
print(n,'independent terminal and control values lie inside the rational certificate intervals')
