"""Read the 16-spoke portion of the batch 1311 residual output only."""
from ast import literal_eval
from collections import Counter
from hashlib import sha256
from itertools import product
from pathlib import Path
import sys

def pair(i,j):
    return tuple(sorted((i,j)))

def find(C,E,G,M):
    for b in range(7):
        for sign in (-1,1):
            order=[(b+sign*i)%7 for i in range(7)]
            _,p,c,a,f,q,d=order
            required={pair(b,f),pair(b,a),pair(p,q),pair(c,d)}
            if not required<=set(G):continue
            if set(G)-required-{pair(p,d),pair(q,c)}:continue
            if set(M)!={pair(b,q),pair(f,p),pair(b,c),pair(a,d)}:continue
            supports=[{p,b},{q,f},{a,c},{b,d}]
            for x,y,z,w in product(*(set.intersection(*(C[i] for i in T)) for T in supports)):
                if len({x,y,z,w})!=4:continue
                if not {pair(x,y),pair(z,w)}<=set(E):continue
                if [{i for i in range(7) if site in C[i]} for site in (x,y,z,w)]!=supports:continue
                return (*order,x,y,z,w)

text=Path(sys.argv[1]).read_text().split('totals',1)[0]
rows=[x for x in text.splitlines() if ' | ' in x]
data=''.join(x+'\n' for x in rows)
assert sha256(data.encode()).hexdigest()=='d5637ebf0feebd599df158dee507e8be19831a93cd12379183db15fe98116bc5'
counts=Counter()
for line in rows:
    left,right=line.split(' | ')
    b,t,body=left.split(' ',2)
    C,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
    T=find(tuple(map(set,C)),E,G,M)
    if T:assert literal_eval(right)==(2,)
    counts[int(b),bool(T)]+=1
    if '--ledger' in sys.argv:print(line,T)
    if not T and '--residual' in sys.argv:print(line)
print('b, input, excluded shared apex, left')
for b in [8,9,10]:
    a,r=counts[b,True],counts[b,False]
    print(b,a+r,a,r)
n=sum(v for (b,t),v in counts.items() if t)
print('total',len(rows),n,len(rows)-n)
assert len(rows)==63 and n==28
