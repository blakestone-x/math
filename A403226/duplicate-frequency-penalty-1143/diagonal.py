"""Independent part-frequency recursion for the diagonal, no symbolic packages."""
import sys
from pathlib import Path
from hashlib import sha256

C=60
ans=[1]*(C+1)  # all twos, including the empty partition.
def visit(j,N,R,S,seen):
    if j>C-N-R:
        if seen:
            n=N+R
            u=n-S
            if u>0 and not (seen>>u)&1:ans[n]+=1
        return
    visit(j+1,N,R,S,seen)
    for m in range(1,(C-N-R)//j+1):
        repeat=(seen>>m)&1
        r=R+(m if repeat else 0)
        if N+j*m+r>C:continue
        visit(j+1,N+j*m,r,S+(0 if repeat else m),seen|(1<<m))
visit(1,0,0,0,0)
rows=''.join(f'{i} {v}\n' for i,v in enumerate(ans))
digest=sha256(rows.encode()).hexdigest()
assert digest=="84c19888d49244bfdd7c465a4582a885690d6cc1c9d7771cf2c4ff49e32ba34a"
if len(sys.argv)>1:
    line=[x for x in Path(sys.argv[1]).read_text().splitlines() if x and x[0].isdigit()]
    actual=[tuple(map(int,L.split())) for L in line[:C+1]]
    assert list(enumerate(ans))==actual
print('A403226 exact diagonal 0..60 SHA-256:',digest)
print('A403226(54..60):',ans[54:])
