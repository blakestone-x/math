from itertools import combinations
from random import Random
from collections import Counter
def closure(S,adj):
    while True:
        out=S
        b=S
        while b:
            z=b&-b;b-=z
            w=adj[z.bit_length()-1]&~S
            if w and not w&(w-1):out|=w
        if out==S:return S
        S=out
def template(m,h,mask):
    edge=[(a,b,0) for a,b in combinations(range(m),2)]
    edge += [(a,b,d) for d in range(1,h+1) for a in range(m) for b in range(m)]
    return [e for j,e in enumerate(edge) if mask>>j&1]
def graph(m,n,edges):
    a=[0]*(m*n);types=[[] for _ in range(m)]
    for u,v,d in edges:
        types[u].append((v,d));types[v].append((u,-d))
        for k in range(n):
            i=k*m+u;j=((k+d)%n)*m+v
            assert i!=j
            a[i]|=1<<j;a[j]|=1<<i
    return a,types
def localfort(m,n,types,F):
    if not F:return False
    col=[(F>>(i*m))&((1<<m)-1) for i in range(n)]
    for i in range(n):
        for a in range(m):
            if not col[i]>>a&1:
                c=sum(col[(i+d)%n]>>b&1 for b,d in types[a])
                if c==1:return False
    return True
def run(m,n,edges):
    adj,types=graph(m,n,edges);N=m*n;full=(1<<N)-1
    fort=bytearray(1<<N);cnt=0
    for F in range(1,1<<N):
        f=localfort(m,n,types,F)
        d=all((a&F).bit_count()!=1 for i,a in enumerate(adj) if not F>>i&1)
        assert f==d
        fort[F]=f;cnt+=f
    for i in range(N):
        bit=1<<i
        for k in range(1<<N):
            if k&bit:fort[k]|=fort[k^bit]
    count=Counter()
    for S in range(1<<N):
        forced=closure(S,adj)==full
        assert forced==not_bool(fort[full^S])
        if forced:count[S.bit_count()]+=1
    return min(count),sum(count.values()),cnt,1<<N
def not_bool(x):return not x
rng=Random(13244)
fixtures=seeds=forts=forcing=0
for m,h,ms,ns in [(2,1,range(32),range(3,7)),(2,2,rng.sample(range(512),32),range(5,7))]:
    for mask in ms:
        for n in ns:
            z,c,f,total=run(m,n,template(m,h,mask));fixtures+=1;seeds+=total;forts+=f;forcing+=c
for n in range(3,6):
    z,c,f,total=run(3,n,[(0,1,0),(0,2,0),(0,0,1)])
    assert z==n
    fixtures+=1;seeds+=total;forts+=f;forcing+=c
print('PASS',fixtures,'quotients',seeds,'seed masks / same count fort masks',forts,'actual nonempty forts',forcing,'forcing sets, pendant-twins exact Z(n)=n fixtures 3')
