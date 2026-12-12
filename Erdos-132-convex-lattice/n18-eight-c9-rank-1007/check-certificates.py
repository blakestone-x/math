from gaps import determinant
from fractions import Fraction
from pathlib import Path
import json
from collections import defaultdict
C=json.loads(Path('classes.json').read_text());done=set();counts={}
for label,degree in [('cubic',3),('reconstructed',3),('quartic',4)]:
    count=0
    for name in sorted(Path('.').glob(label+'-*.json')):
        for row in json.loads(name.read_text()):
            i=row['index'];w=C[i]['word'];p=defaultdict(Fraction)
            for descriptor,f in row['proof']:
                f=Fraction(f)
                if degree==3:Q=descriptor;j=None
                else:Q,j=descriptor
                for m,c in determinant(w,Q).items():
                    if j is not None:m=tuple(sorted(m+(j,)))
                    p[m]+=f*c
            assert p and min(p.values())>=0 and max(p.values())>0,(name,i)
            assert i not in done,(name,i);done.add(i);count+=1
    counts[label]=count
left=sorted(set(range(len(C)))-done)
print('exact witness counts',counts,'union closed',len(done),'residual classes',left)
assert len(done)==466 and left==[59,134,291,293,325,343,344,361]
