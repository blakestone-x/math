from pathlib import Path
import subprocess,json,sys
from generate import solve,profilecaps,n,edge
P=Path(__file__).resolve().parent
def canon(U):return min(tuple(sorted(edge(a+s*x,a+s*y) for x,y in U))for a in range(n)for s in [1,-1])
for m in map(int,sys.argv[1:]):
 types=solve(m);rows=json.loads((P/f'gen{m}.out').read_text().split(' ',3)[3]);A={canon(U):(row[1],row[2]) for U,row in zip(types,rows)}
 J=json.loads(subprocess.check_output(['node','independent.cjs',str(m)],cwd=P,text=True))
 for r in J:assert A.pop(canon(r['U']))==(r['off'],r['count'])
 assert not A
 print(m,len(J),sum(r['count']for r in J),'PASS independent dihedral type/profile/mask count',flush=True)
