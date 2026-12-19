"""Optional regeneration of the approximate centers used by disk_check.py."""
import json
from pathlib import Path
from poles_check import prediction, mp, folder, system

if not __debug__:
    raise RuntimeError("Enable assertions.")

mp.dps=90
points=[]
rows=sum([json.loads((folder/file).read_text()) for file in ('boxes.json','boxes9-20.json')],[])
for row in rows:
    n=row['n']
    _,(_,_,D,E,*_),_=system(n)
    c=[mp.mpf(v)/10**82 for v in row['x']]+[1]
    poly=[c[D[j]] if j in D else -1j*c[E[j]] for j in reversed(range(n+1))]
    roots=[]
    for j in range(1,(n+1)//2+1):
        w=1j*mp.exp(prediction(n,j))
        z=mp.findroot(lambda x:mp.polyval(poly,x),(1+w)/(1-w),solver='newton')
        roots.append([int(mp.nint(q*10**30)) for q in (z.real,z.imag)])
    points.append(roots)
Path(__file__).with_name('pole_centers.json').write_text(json.dumps(points,indent=1)+'\n')
