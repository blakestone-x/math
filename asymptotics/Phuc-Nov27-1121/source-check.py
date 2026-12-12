"""Check exact transcription of normalized growth/constant polynomials."""
import json
import re as regex
from pathlib import Path
from sympy import *
from verify import targets,d,u
from sanity import prefix
records=json.loads(Path('source-formulas.json').read_text())
assert records.keys()==targets.keys()
Pi,r=symbols('Pi r',positive=True)
def parse(s):
    assert regex.fullmatch(r'[0-9dsqrtPir +*/().^-]+',s)
    return sympify(s.replace('^','**'),locals={'d':d,'Pi':Pi,'r':r,'sqrt':sqrt})
for id,z in records.items():
    _,D,C=targets[id]
    assert Poly(parse(z['growth']),d).monic()==Poly(D,d).monic()
    p={'082489':4,'229049':5,'075514':3,'246455':2}.get(id,1)
    normalized=simplify(parse(z['constant'])**2*Pi**(p-z['base_pi']))
    assert not normalized.has(Pi)
    if z['root'] is None:
        assert cancel(C.subs(u,normalized))==0
    else:
        assert normalized==r*r
        P=Poly(parse(z['root']),r)
        assert all(j%2==0 for (j,),c in P.terms())
        E=sum(c*u**(j//2) for (j,),c in P.terms())
        assert Poly(E,u).monic()==Poly(C,u).monic()
    i0=int(id=='200757')
    assert list(map(int,z['prefix']))==prefix[id][i0:i0+10]
print('PASS 29 canonical growth polynomials, 29 exact constant normalizations, and 290 canonical initial terms')
