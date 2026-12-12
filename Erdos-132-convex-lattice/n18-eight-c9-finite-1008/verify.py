from pathlib import Path
import subprocess,sys,json,itertools,re
from concurrent.futures import ThreadPoolExecutor
W=json.loads(Path('finite-classes.json').read_text())['325']['word']
E=list(itertools.combinations(range(9),2));I={e:i for i,e in enumerate(E)}
length=lambda i,j:W[I[tuple(sorted((i,j)))]]
P=[4,0,5,1,6,2,7,3]
assert [set(length(P[j],P[j+k]) for j in range(8-k)) for k in range(1,8)]==[{8},{1},{7},{3},{5},{5},{3}]
ks=[]
for k in range(1,11):
 p=[i for i,_ in sorted(zip(P,[j*k%11 for j in range(8)]),key=lambda r:r[1])]
 x=p.index(0);p=p[x:]+p[:x]
 if p==list(range(8)) or p==[0,7,6,5,4,3,2,1]:ks.append(k)
assert ks==[5,6]
print('PASS class325 path labels and canonical circular order',ks,flush=True)
def run(f):
    o=subprocess.check_output([sys.executable,f+'.py'],text=True)
    old=Path(f+'.out').read_text()
    if f in {'model','sat325'}:
        assert o==old,(f,o)
    else:
        def summary(x):
            return tuple(re.search(pattern,x,re.M).group(0) for pattern in (
                r'^sixpalette .*$',r'^trials [0-9]+ candidates [0-9]+$',
                r'^candidate additions [0-9]+$',r'^maxadd [0-9]+'))
        assert summary(o)==summary(old),(f,o)
    return f
with ThreadPoolExecutor(max_workers=5) as pool:
    for f in pool.map(run,['model','sat59','sat291','sat291b','sat325']):
        print('PASS',f,flush=True)
