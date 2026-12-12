"""Compare against the supplied independent chord generator, not counts alone."""
import json,subprocess,sys
from pathlib import Path
p=Path(__file__).resolve().parent
sys.path.insert(0,str(Path(sys.argv[1]).resolve()))
from generate import solve,n
m=int(sys.argv[2])
def key(E):
    return ';'.join(sorted('%d,%d'%tuple(sorted((a,b))) for a,b in E))
def canon(E):
    return min(key([((a+s*u)%n,(a+s*v)%n) for u,v in E])
               for a in range(n) for s in (-1,1))
rows=solve(m)
reference={canon(U) for U in rows}
other=set(json.loads(subprocess.check_output(['node',str(p/'decode.cjs'),str(n),str(m)],text=True)))
assert reference==other and len(rows)==len(other)
print('PASS exact canonical edge sets',n,m,len(other))
