import hashlib,json,sys
from pathlib import Path
def sha(x):return hashlib.sha256(x).hexdigest()
d=Path(sys.argv[1]);scope=sys.argv[2];assert scope in ('high','two','low')
data=(d/'census.txt').read_bytes()
assert sha(data)=='1c6c79cc94201f4758e7e985945a171280e7e622c546af10f6c491f2d469f683'
meta=[];nextid=0;chunk=[];weight=0;exact=0;zero=0;indexed=[]
def flush():
 global chunk,weight,nextid
 if not chunk:return
 j=len(meta)+1; out=[]
 for z,n,F,C,E in chunk:
   out.append(' '.join(map(str,[nextid+len(out),z,n,F,0,*C,*[a for e in E for a in e.split('-')]])))
 b=('\n'.join(out)+'\n').encode()
 Path(f'scope-clean-{j}.txt').write_bytes(b)
 meta.append([j,nextid,nextid+len(chunk),weight,sha(b)])
 nextid+=len(chunk);chunk=[];weight=0
for l in data.decode().splitlines():
 s=l.split()
 z,cycles,p,n,F,*rest=map(int,s[:35])
 C=rest;E=s[35:];assert len(C)==len(E)==30 and cycles>=1
 if not (p>=3 if scope=='high' else p==2 if scope=='two' else p<=1):continue
 indexed.append(z);exact+=n
 if not n: zero+=1;continue
 if n>890000:raise SystemExit('need a fixed-position split for seed '+str(z))
 if len(chunk)>=540 or weight+n>890000:flush()
 chunk.append((z,n,F,C,E));weight+=n
flush()
assert nextid==len(indexed)-zero and sum(r[3] for r in meta)==exact and indexed==sorted(set(indexed))
print(json.dumps(dict(tier=scope,types=len(indexed),zero=zero,active=nextid,exact=exact,selectors=meta),separators=(',',':')))
