from ast import literal_eval
from collections import Counter
from itertools import permutations
from pathlib import Path
from hashlib import sha256
import sys

def pair(i,j):
    return tuple(sorted((i,j)))

def find(C,E,G,M):
    for p,b,q,f,c,s in permutations(range(7),6):
        if any(pair(i,j) not in G for i,j in [(p,q),(b,f),(c,s)]):continue
        if any(pair(i,j) not in M for i,j in [(p,f),(b,q),(c,f),(b,s)]):continue
        if any(pair(i,j) in G+M for i,j in [(p,b),(q,f),(b,c),(s,f),(p,c),(s,q),(c,q),(s,p)]):continue
        i,j=pair(b,f)
        if (i<p<j)==(i<c<j):continue
        for x in C[b]&C[p]:
            for y in C[q]&C[f]:
                if pair(x,y) not in E:continue
                for w in C[b]&C[c]:
                    if len({x,y,w})==3:return (p,b,q,f,c,s,x,y,w)

data=''.join(line+'\n' for line in Path(sys.argv[1]).read_text().splitlines() if ' | ' in line)
print('digest:',sha256(data.encode()).hexdigest())
assert sha256(data.encode()).hexdigest()=='f0fcecd1744d5a2807529f77db478bdb088ff85b126c9662a0077f1fb9bcea77'
counts=Counter()
for i,line in enumerate(data.splitlines(),1):
    first,tag=line.split(' | ')
    _,_,body=first.split(' ',2)
    C,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
    witness=find(tuple(map(set,C)),E,G,M)
    assert witness
    print(i,tag,witness)
    counts[tag]+=1
print('covered:',sorted(counts.items()))
assert counts=={'vacant':6,'u1 occupied':2}
