import hashlib,json,sys
from pathlib import Path
def check(x):assert x
def digest(a):return hashlib.sha256(a).hexdigest()
source=Path(sys.argv[1]); raw=(source/'gate-rows.ndjson').read_bytes();census=(source/'census.txt').read_bytes()
check(digest(raw)=='3ce58c57439e4a81237c353988fdcd235ec0aaf18c7a4558863543f8f4cd3c77')
check(digest(census)=='43fcb55e8353957f86d5d28b9c09e3b992fd793bfbe0a6eef8de8a4d9fe8a283')
edges={int(l.split()[1]):l.split()[3:] for l in census.decode().splitlines() if l.startswith('SEED ')}
R=[json.loads(l) for l in raw.splitlines()]; old={6,21,78,132,133,138,635,645,1764}
scope=[r for r in R if r[1]==5 and r[4]>=5]
prior=[r[0] for r in scope if r[0] in old and r[8]]
target=[r for r in scope if r[8] and r[0] not in old]
meta=[];nextid=0;chunk=[];weight=0
def flush():
 global chunk,weight,nextid
 if not chunk:return
 j=len(meta)+1;out=[]
 for r in chunk:
  z=r[0];out.append(' '.join(map(str,[nextid+len(out),z,r[8],*r[6],*[a for e in edges[z] for a in e.split('-')]])))
 data=('\n'.join(out)+'\n').encode(); Path(f'scope-clean-{j}.txt').write_bytes(data)
 meta.append([j,nextid,nextid+len(chunk),weight,digest(data)])
 nextid+=len(chunk);chunk=[];weight=0
for r in target:
 if len(chunk)>=260 or weight+r[8]>260000:flush()
 assert r[8]<=260000
 chunk.append(r);weight+=r[8]
flush()
assert nextid==len(target) and sum(m[3] for m in meta)==sum(r[8] for r in target)
info=dict(gatedFamily=len(scope),zero=sum(r[8]==0 for r in scope),pilot=prior,newSeeds=len(target),allMasks=sum(r[8] for r in scope),newMasks=sum(r[8] for r in target),selectors=meta)
print(json.dumps(info,separators=(',',':')))
