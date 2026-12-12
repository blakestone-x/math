import json,sys
from pathlib import Path
from collections import Counter
from hashlib import sha256

n=9
E=[(a,b)for a in range(n) for b in range(a+1,n)];I={e:i for i,e in enumerate(E)}
def canon(w):
    d={x:i+1 for i,x in enumerate(sorted(set(w)))}
    v=[]
    for s in (-1,1):
        for a in range(n):
            v.append(tuple(d[w[I[tuple(sorted(((s*i+a)%n,(s*j+a)%n)))]]] for i,j in E))
    return min(v)
def offset(w,k):return {v for (i,j),v in zip(E,w) if min(j-i,n-j+i)==k}
p=Path(sys.argv[1] if len(sys.argv)>1 else 'ranks.json');r=json.loads(p.read_text())
assert r['complete'] and r['visits']==2441287 and len(r['words'])==4865
W=[w for w in r['words'] if any(len(offset(w,k))>1 for k in (1,2,3,4))]
assert len(W)==4830 and len({tuple(w) for w in W})==len(W)
C=Counter(canon(w) for w in W)
assert len(C)==474
out=[dict(word=list(k),raw_count=v)for k,v in sorted(C.items())]
Path('classes.json').write_text(json.dumps(out))
print('raw',len(W),'classes',len(C),'by_used_ranks',dict(Counter(len(set(w)) for w in C)))
print('rank_sha256',sha256(p.read_bytes()).hexdigest())
print('classes_sha256',sha256(Path('classes.json').read_bytes()).hexdigest())
