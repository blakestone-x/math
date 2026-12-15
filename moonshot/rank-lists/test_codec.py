from codec import encode,decode
from itertools import combinations
from random import Random
from functools import lru_cache
def remove(w,J):
    for j in sorted(J,reverse=True):w=w[:j]+w[j+1:]
    return w
for n in range(2,12):
    traces={}
    for i in range(2**n):
        x=format(i,'0%db'%n)
        s=encode(x)
        for t in range(3):
            for y in set(remove(s,J) for J in combinations(range(len(s)),t)):
                traces.setdefault(y,[]).append(x)
    for y,expected in traces.items():
        actual=decode(y,n)
        assert expected==actual,(n,y,expected,actual)
    print(n,len(traces),sum(len(L)==2 for L in traces.values()),flush=True)
rng=Random(123)
for n in [31,1024,16384]:
    num=0
    for x in ['0'*n,'1'*n,('01'*n)[:n],('10'*n)[:n]]+[''.join(rng.choices('01',k=n)) for _ in range(8)]:
        w=encode(x)
        for t in range(3):
            for rep in range(3):
                J=rng.sample(range(n),t)+rng.sample(range(n,len(w)),2-t)
                assert x in decode(remove(w,J),n)
                num+=1
    print('stress',n,num,flush=True)
