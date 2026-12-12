import json
from pathlib import Path
from generate import solve,edge
def canon(U):
 return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U)) for a in range(15) for s in (-1,1))
M={canon(o['U']):o['count'] for o in json.loads(Path('masks.json').read_text())}
C=[]
for i,U in enumerate(solve(7)):
 if len(set(sum(U,())))==8:C.append((M[canon(U)],i))
assert len(C)==879
C.sort()
for j in range(4):
 Path(f'wake0242-{j}.ids').write_text(','.join(str(i) for _,i in C[j::4]))
print(len(C),sum(x for x,_ in C),max(C))
