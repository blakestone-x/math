"""Find the three single-full extensions on the post-apex residual."""
from ast import literal_eval
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys

def pair(i,j):
    return tuple(sorted((i,j)))

def find(C,E,G,M):
    for b in range(7):
        for sign in (-1,1):
            order=[(b+sign*i)%7 for i in range(7)]
            _,p,c,a,f,q,d=order
            if set(G)!={pair(b,f),pair(b,a),pair(p,q),pair(c,d)}:continue
            for t,extra in enumerate(([pair(p,d),pair(a,d)],
                                      [pair(b,c),pair(q,c)],
                                      [pair(q,c),pair(a,d)])):
                if set(M)!={pair(b,q),pair(f,p),*extra}:continue
                for x in C[b]&C[p]:
                    for y in C[q]&C[f]:
                        if pair(x,y) not in E:continue
                        if {i for i in range(7) if x in C[i]}!={b,p}:continue
                        if {i for i in range(7) if y in C[i]}!={f,q}:continue
                        return t,(*order,x,y)

data=Path(sys.argv[1]).read_bytes()
assert sha256(data).hexdigest()=='54d9b9ea4e96be011756c30756d37f6d98a29ba5c4b5d03450093b22a9a4b3da'
counts=Counter()
for line in data.decode().splitlines():
    if ' | ' not in line:continue
    left,right=line.split(' | ')
    b,t,body=left.split(' ',2)
    C,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
    T=find(tuple(map(set,C)),E,G,M)
    assert bool(T)==(literal_eval(right)==(2,))
    counts[int(b),T[0] if T else 3]+=1
    if '--ledger' in sys.argv:print(line,T)
    if not T and '--residual' in sys.argv:print(line)
print('b, input, Pd-Ad, BC-QC, QC-Ad, left')
for b in [8,9,10]:
    v=[counts[b,t] for t in range(4)]
    print(b,sum(v),*v)
n=[sum(counts[b,t] for b in [8,9,10]) for t in range(4)]
print('total',sum(n),*n)
assert n==[10,2,10,13]
