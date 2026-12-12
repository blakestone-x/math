"""Single-cone test on batch 1290 --residual. Python 3.10+, assertions on."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys

def parse(s):
    return tuple(tuple(map(int,p)) for p in s.split())

def pair(u,v):
    return tuple(sorted((u,v)))

def marked(C,E,G,M):
    for x,y in E:
        for z,w in ((x,y),(y,x)):
            for b,q in M:
                for b1,q1 in ((b,q),(q,b)):
                    if z not in C[b1] or w not in C[q1]:continue
                    for p,c in enumerate(C):
                        if z not in c or pair(p,q1) not in G:continue
                        for f,d in enumerate(C):
                            if w not in d or pair(b1,f) not in G:continue
                            if len({p,b1,q1,f})!=4:continue
                            if pair(b1,p) in G+M or pair(q1,f) in G+M:continue
                            if pair(p,f) in G:continue
                            return 1+int(pair(p,f) in M),(p,b1,q1,f,z,w)

data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.count(' | ')==4)
assert sha256(data.encode()).hexdigest()=='90c277d7655471aa46ab7d1bc9f25bd84b8b2a535d3646f026d0fa6fd8663ea7'
counts=Counter()
for line in data.splitlines():
    ix,h,e,g,m=line.split(' | ')
    lists,E,G,M=map(parse,(h[4:],e,g,m))
    C=tuple(map(set,lists))
    k,witness=marked(C,E,G,M)
    H=[{sum(d)-i for d in G if i in d} for i in range(7)]
    assert sorted(map(len,H))==[1]*6+[2]
    s,=[i for i,hits in enumerate(H) if len(hits)==2]
    a,f=sorted(H[s])
    assert (a,f) not in G+M
    J=C[a]&C[f]
    if J:
        assert len(J)==1 and max(len(C[a]),len(C[f]))==2
    counts[(12-int(h[0]),k),bool(J)]+=1
    if '--ledger' in sys.argv:print(ix,witness,(s,a,f),sorted(J))
    if not J and '--residual' in sys.argv:print(line)
print('(smooth, selected marks): input, excluded, left')
for key in sorted({k for k,j in counts}):
    x,y=counts[key,True],counts[key,False]
    print(key,x+y,x,y)
n=sum(v for (k,j),v in counts.items() if j)
print('total',sum(counts.values()),n,sum(counts.values())-n)
assert n==112 and sum(counts.values())==256
