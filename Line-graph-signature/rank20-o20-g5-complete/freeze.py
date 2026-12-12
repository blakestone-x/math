import functools,hashlib,json,math,sys
from pathlib import Path
def sha(x):return hashlib.sha256(x).hexdigest()
a=Path(sys.argv[1]); raw=(a/'gate-rows.ndjson').read_bytes(); c=(a/'census.txt').read_bytes()
assert sha(raw)=='3ce58c57439e4a81237c353988fdcd235ec0aaf18c7a4558863543f8f4cd3c77'
assert sha(c)=='43fcb55e8353957f86d5d28b9c09e3b992fd793bfbe0a6eef8de8a4d9fe8a283'
edges={int(l.split()[1]):l.split()[3:] for l in c.decode().splitlines() if l.startswith('SEED ')}
R=[json.loads(l) for l in raw.splitlines()]; old={6,21,78,132,133,138,635,645,1764}
scope=[r for r in R if r[1]==5 and r[4]<=2]
fmax=(1<<30)-1; limit=890000
allrows=[]
for r in scope:
    z,_,_,_,clean,banned,C,_,want=r
    assert banned==0
    if z in old:continue
    @functools.lru_cache(None)
    def count(F,k):
        if not k:return 1
        if F.bit_count()<k:return 0
        nb,i=max(((F&C[i]).bit_count(),i) for i in range(30) if F>>i&1)
        if not nb:return math.comb(F.bit_count(),k)
        G=F^(1<<i); return count(G,k)+count(G&~C[i],k-1)
    def go(F,P,k,n):
        if not n:return
        if n<=limit:
            allrows.append((z,n,F,P,C,edges[z]));return
        assert k>=1
        got=0
        for i in range(30):
            if F>>i&1:
                G=F&((1<<i)-1)&~C[i]
                w=count(G,k-1)
                got+=w;go(G,P|(1<<i),k-1,w)
        assert got==n
    assert count(fmax,9)==want
    go(fmax,0,9,want)
target=sum(x[8] for x in scope if x[0] not in old);assert sum(x[1] for x in allrows)==target
meta=[];nextid=0;chunk=[];weight=0
def flush():
 global chunk,weight,nextid
 if not chunk:return
 k=len(meta)+1; info=[]
 for z,n,F,P,C,E in chunk:
  info.append(' '.join(map(str,[nextid+len(info),z,n,F,P,*C,*[a for e in E for a in e.split('-')]])))
 data=('\n'.join(info)+'\n').encode()
 Path(f'scope-clean-{k}.txt').write_bytes(data)
 meta.append([k,nextid,nextid+len(chunk),weight,sha(data)])
 nextid+=len(chunk);chunk=[];weight=0
for t in allrows:
 if len(chunk)>=115 or weight+t[1]>limit:flush()
 chunk.append(t);weight+=t[1]
flush()
assert nextid==len(allrows) and sum(r[3] for r in meta)==target
print(json.dumps(dict(gatedFamily=len(scope),pilot=[r[0] for r in scope if r[0] in old],newSeeds=len({r[0] for r in allrows}),allMasks=sum(r[8] for r in scope),newMasks=target,selectors=meta),separators=(',',':')))
