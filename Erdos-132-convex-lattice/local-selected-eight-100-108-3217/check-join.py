"""Streaming verifier for complete original/gzipped shards; no canonical rows discarded."""
import gzip, hashlib, re, sys
from pathlib import Path
record=re.compile(rb"tenth-band (\d+) (\d+) range (\d+) (\d+) words (\d+) kept (\d+) roots (\d+) examined (\d+) depth (\d+) open (\d+) splits (\d+) algebra (\d+) population (\d+) path (\d+) prefix (\d+)\n")
by_start=re.compile(r"(\d+)\.log(?:\.gz)?$")
tag,*args=sys.argv[1:]
lo,hi,total,kept=map(int,args[:4]); names=args[4:]
if not names: raise SystemExit("no shards")
start=depth=0
W=None
R=hashlib.sha256(); totals=[0]*5
for name in sorted(names,key=lambda k:int(by_start.search(k)[1])):
    path=Path(name)
    assert int(by_start.search(name)[1])==start,(name,start)
    err=Path(name.split(".log")[0]+".err")
    if err.exists(): assert err.stat().st_size==0,name
    roots=words=0; chk=[0]*5
    wh=hashlib.sha256()
    with (gzip.open(path,'rb') if name.endswith('.gz') else path.open('rb')) as h:
        for row in h:
            assert row.endswith(b'\n'),name
            if row.startswith(b"w "):
                wh.update(row); words+=1
            elif row.startswith(b"r "):
                f=row.split()
                assert len(f)==10 and int(f[1])==start+roots and int(f[4])==0,(name,row)
                R.update(row); roots+=1
                for j in range(5): chk[j]+=int(f[5+j])
            else:
                m=record.fullmatch(row)
                assert m and not h.read(1),name
                b0,b1,a,b,w,k,t,seen,d,o,*nums=map(int,m.groups())
                assert (b0,b1,a,b,w,k,t,seen,o)==(lo,hi,start,start+roots,149226,kept,total,roots,0),name
                assert roots>0 and start+roots<=total and words==kept and chk==nums,name
                assert roots+nums[0]==sum(nums[1:]),name
                start+=roots; depth=max(depth,d)
                for j in range(5): totals[j]+=nums[j]
                dword=wh.hexdigest()
                if W is None: W=dword
                assert W==dword,name
                break
        else: raise SystemExit(f"no final summary: {name}")
assert start==total,(start,total)
print(tag,"words",kept,"roots",total,"max-depth",depth,"open",0)
print("word-sha256",W)
print("root-sha256",R.hexdigest())
print("splits algebra population path prefix:",*totals)
