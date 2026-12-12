"""Identify the equilateral and marked base in the 58 five-pair labels."""
from ast import literal_eval
from itertools import combinations
from hashlib import sha256
from pathlib import Path
from collections import Counter
import sys

def pair(i,j):return tuple(sorted((i,j)))

def match(C,E,G,M):
 for step in (1,-1):
    P,B,U,A,Q,F,V=tuple(i*step%7 for i in range(7))
    if set(G)!={pair(P,Q),pair(B,F),pair(P,A),pair(U,V)}:continue
    if set(M)!={pair(P,F),pair(P,U),pair(F,U),pair(B,Q),pair(A,V)}:continue
    for X in C[P]&C[B]:
        for Y in C[Q]&C[F]:
            if pair(X,Y) not in E:continue
            for Z in C[B]&C[U]:
                if len({X,Y,Z})==3:return P,B,U,A,Q,F,V,X,Y,Z

rows=Path(sys.argv[1]).read_text()
assert sha256(rows.encode()).hexdigest()=='dd2851049c36dde273166047c05b77fcb1b89ad0c42ca0bde5722ac8e5c47674'
K=Counter()
for line in rows.splitlines():
 if ' | ' not in line:continue
 head,l=line.split(' | ')
 n,t,body=head.split(' ',2)
 C,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
 witness=match(tuple(map(set,C)),E,G,M)
 assert bool(witness)==(literal_eval(l)==(2,))
 K[int(n),bool(witness)]+=1
 if '--ledger' in sys.argv:print(line,witness)
 if not witness:print(line)
print('nonsmooth count, excluded; rows',sorted(K.items()))
assert sum(K.values())==58 and sum(v for (n,a),v in K.items() if a)==56

