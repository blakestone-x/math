from pathlib import Path
from ast import literal_eval
from collections import Counter
import subprocess,sys
base=Path(__file__).resolve().parent
r={}
for line in subprocess.check_output([sys.executable,'-I','-B',str(base/'scan.py'),'--ledger'],text=True).splitlines()[:-1]:
    kind,g,m,ws=line.split(maxsplit=3)
    r[g,m]=kind,literal_eval(ws)
extra=set()
for kind in ('reciprocal-five-and-six-diameters','bare-reciprocal','half-reciprocal'):
    d=base.parent/f'n19-h9-seven-active-{kind}-1607'
    for line in (d/'receipt.txt').read_text().splitlines():
        z=line.split()
        if z[0].isdigit() and len(z)==3: extra.add(tuple(z[1:]))
assert len(r)==50 and len(extra)==12 and sum(bool(v[1]) for v in r.values())==12
assert extra<=r.keys() and not any(r[k][1] for k in extra)
classes=Counter()
for (g,m),(kind,ws) in r.items():
    if (g,m) in extra or ws:continue
    C=set(g); E={m[i:i+2] for i in range(0,len(m),2)}
    classes[len(g)//2,sum(set(e)<=C for e in E),any(not(set(e)&C) for e in E),kind]+=1
assert classes=={(4,5,False,'four'):26}
print(classes)
