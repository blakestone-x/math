#!/usr/bin/env python3
"""Cold P8 common-only 90–95 reproduction. No mutable expected values or short timeouts."""
from itertools import combinations_with_replacement
from collections import Counter
from hashlib import sha256
from pathlib import Path
import argparse
import fcntl
import gzip
import json
import os
import re
import shutil
import subprocess
import sys

if not __debug__:
    raise SystemExit("Assertions are mandatory")

SOURCE_SHA="501aefba88d38891e94cf37bbd39272ffbce44158444cabde26f17017d57565b"
WORD_SHA="4b097ee77afd3c640eb672a69c013146faf945ad83d2d1d134a69024220c33df"
RASTER_SHA="cb1e08633f4545a787e9fd82c25630e4a72ce3faf2ec78d4536e260619100851"
COLS=("splits","algebra","population","path","prefix")
GRID,UNIT=65536,1024000
N,KEPT,RAW,PARTS=737594,25380,149226,320
RASTER=[(N*i//PARTS,N*(i+1)//PARTS) for i in range(PARTS)]
assert sha256("".join(f"{a} {b}\n" for a,b in RASTER).encode()).hexdigest()==RASTER_SHA
SRC="verify-common-only.cpp"
BIN="cold90-native"
ENVREC="cold90-build.json"
RE=re.compile(rb"tenth-band (\d+) (\d+) range (\d+) (\d+) words (\d+) kept (\d+) roots (\d+) examined (\d+) depth (\d+) open (\d+) splits (\d+) algebra (\d+) population (\d+) path (\d+) prefix (\d+)\n")

def surv(w,floor):
    upper=[UNIT]
    for i,j in enumerate(w[1:],1):
        u=1932*UNIT//1000 if i==1 else 2*upper[-1]
        if j!=i:u=min(u,upper[j]+UNIT)
        upper.append(u)
    lower=[0]*9+[floor-119*UNIT//100,floor,floor+86*UNIT//100]
    for i in reversed(range(1,12)):
        lower[i-1]=max(lower[i-1],lower[i]//2)
        if w[i]!=i:lower[w[i]]=max(lower[w[i]],lower[i]-UNIT)
    for i in range(1,12): lower[i]=max(lower[i-1],lower[i])
    if any(a>b for a,b in zip(lower,upper)):return None
    cells=[[j for j in range(w[i],i) if not (i<11 and j>=w[-1])] for i in range(12)]
    caps={-1:0}
    for i in range(12):
        candidates=[caps[i-1]+2*len(cells[i])]
        for j in range(i):
            if 5*lower[j]<4*(floor+UNIT):continue
            cross=sum(k<j for t in range(j,i+1) for k in cells[t])
            candidates.append(caps[j-1]+2*cross+(i+1-j)**2//2)
        if 20*upper[i]<17*floor:
            h=sum(x+upper[i]>=floor+86*UNIT//100 for x in upper)
            candidates.append(h*h-2)
        caps[i]=min(candidates)
    return (lower,upper) if caps[11]>=23 else None

def radix():
    """Independent flat weak combinations, not the C++ recursion."""
    original=kept=0
    words=bytearray()
    roots=[]
    for tail in combinations_with_replacement(range(11),11):
        if any(j>i for i,j in enumerate(tail,1)):continue
        original+=1
        w=(0,*tail)
        if sum(range(12))-sum(w)<12:continue
        assert surv(w,335*UNIT//10) is None
        lr=surv(w,9*UNIT)
        if lr is None:continue
        a,b=lr
        kept+=1
        words.extend(("w "+" ".join(map(str,(kept,original,len(roots),*w)))+"\n").encode())
        roots.extend((i,j) for i in range(10) if a[i]*GRID//UNIT<=GRID<=-(-b[i]*GRID//UNIT)
                     for j in range(11))
    assert (original,kept,len(roots))==(RAW,KEPT,N)
    assert sha256(words).hexdigest()==WORD_SHA
    return bytes(words),roots

def sha(path):
    h=sha256()
    with path.open("rb") as f:
        for q in iter(lambda:f.read(1048576),b""):h.update(q)
    return h.hexdigest()

def atom(path,text):
    t=path.with_suffix(path.suffix+".tmp")
    with t.open("w",encoding="utf-8",newline="\n") as f:
        f.write(text)
        f.flush()
        os.fsync(f.fileno())
    os.replace(t,path)
    sync_dir(path.parent)

def sync_dir(path):
    fd=os.open(path,os.O_DIRECTORY)
    try:os.fsync(fd)
    finally:os.close(fd)

def qualify(path,err,a,b,words,roots,root_hash=None):
    assert err.is_file() and err.stat().st_size==0,err
    raw=sha256()
    got=bytearray()
    pos=a
    total=Counter()
    tail=None
    with gzip.open(path,"rb") as f:
        for line in f:
            assert line.endswith(b"\n") and tail is None,(path,line)
            raw.update(line)
            if line.startswith(b"w "):
                got.extend(line)
            elif line.startswith(b"r "):
                assert pos<b
                ix,qi,xi,op,*counts=map(int,line.split()[1:])
                assert (ix,qi,xi)==(pos,*roots[pos]) and op==0,(path,line)
                assert len(counts)==5 and min(counts)>=0 and 1+counts[0]==sum(counts[1:]),line
                assert qi==0 or counts==[0,0,0,1,0],line
                total.update(dict(zip(COLS,counts)))
                if root_hash is not None:root_hash.update(line)
                pos+=1
            else:
                tail=RE.fullmatch(line)
                assert tail is not None,(path,line)
    assert got==words and pos==b and tail is not None,path
    t=tuple(map(int,tail.groups()))
    assert t[:8]==(90,95,a,b,RAW,KEPT,N,b-a) and 0<=t[8]<=100 and t[9]==0,(path,t)
    assert dict(zip(COLS,t[10:]))==dict(total),path
    return dict(lo=a,hi=b,sha256=raw.hexdigest(),depth=t[8],**dict(total))

def paths(d,a,b):
    stem=d/f"p-{a}-{b}"
    return stem.with_suffix(".log.gz"),stem.with_suffix(".err")

def expect(path,digest):
    assert re.fullmatch("[0-9a-f]{64}",digest) and sha(path)==digest,"Missing or changed author freeze"
    frozen=json.loads(path.read_bytes())
    assert frozen["source_sha256"]==SOURCE_SHA
    s=frozen["summary"]
    assert (s["band_tenths"],s["words"],s["kept"],s["roots"],s["shards"],s["open"],s["word_sha256"])==([90,95],RAW,KEPT,N,PARTS,0,WORD_SHA)
    assert 0<=s["depth"]<=100 and min(s[k] for k in COLS)>=0
    assert N+s["splits"]==sum(s[k] for k in COLS[1:])
    assert re.fullmatch("[0-9a-f]{64}",s["root_sha256"])
    if "ranges" in frozen:
        assert [(x["lo"],x["hi"]) for x in frozen["ranges"]]==RASTER
        assert max(x["depth"] for x in frozen["ranges"])==s["depth"]
        assert all(sum(x[k] for x in frozen["ranges"])==s[k] for k in COLS)
    return frozen

def build(d,cxx):
    source=d/SRC
    binary=(d/BIN).resolve()
    assert sha(source)==SOURCE_SHA
    cxx=str(Path(shutil.which(cxx)).resolve())
    flags=["-std=c++20","-O3","-fsanitize=undefined","-fno-sanitize-recover=undefined",
           "-DLO10=90","-DHI10=95"]
    version=subprocess.check_output([cxx,"--version"],text=True).splitlines()[0]
    compile=[cxx,*flags,str(source.resolve()),"-o",str(binary)]
    subprocess.run(compile,check=True)
    syms=subprocess.check_output(["nm","-D",str(binary)],text=True)
    assert "__assert_fail" in syms and "__ubsan_handle_" in syms
    atom(d/ENVREC,json.dumps(dict(source_sha256=SOURCE_SHA,binary_sha256=sha(binary),
                                 compiler=version,flags=flags),indent=2)+"\n")

def run(d,frozen,expected_sha):
    source=d/SRC
    binary=(d/BIN).resolve()
    assert sha(source)==SOURCE_SHA
    record=json.loads((d/ENVREC).read_bytes())
    assert record["source_sha256"]==SOURCE_SHA and record["binary_sha256"]==sha(binary)
    words,roots=radix()
    logs=d/"cold90"
    logs.mkdir(exist_ok=True)
    with (logs/"lane.lock").open("a") as lk:
        fcntl.flock(lk,fcntl.LOCK_EX|fcntl.LOCK_NB)
        pin=logs/"author-expected.sha256"
        if not pin.exists():atom(pin,expected_sha+"\n")
        assert pin.read_text()==expected_sha+"\n"
        for i,(a,b) in enumerate(RASTER):
            out,err=paths(logs,a,b)
            if out.exists():
                result=qualify(out,err,a,b,words,roots)
                if "ranges" in frozen:assert result==frozen["ranges"][i]
                continue
            tmp=out.with_suffix(".partial")
            etmp=err.with_suffix(".partial.err")
            with etmp.open("wb") as e,tmp.open("wb") as f:
                with gzip.GzipFile(fileobj=f,filename="",mtime=0,mode="wb",compresslevel=3) as z:
                    with subprocess.Popen([str(binary),str(a),str(b)],stdout=subprocess.PIPE,stderr=e) as p:
                        shutil.copyfileobj(p.stdout,z,length=1048576)
                        code=p.wait()
                f.flush()
                os.fsync(f.fileno())
                e.flush()
                os.fsync(e.fileno())
            assert code==0 and etmp.stat().st_size==0,(a,b,code,etmp)
            result=qualify(tmp,etmp,a,b,words,roots)
            if "ranges" in frozen:assert result==frozen["ranges"][i],(i,result)
            os.replace(etmp,err)
            os.replace(tmp,out)
            sync_dir(logs)
            print("completed",i,a,b,result["depth"],flush=True)

def verify(d,frozen,expected_sha):
    logs=d/"cold90"
    assert (logs/"author-expected.sha256").read_text()==expected_sha+"\n"
    actual={p.name for p in logs.glob("p-*.log.gz")}
    assert actual=={paths(logs,a,b)[0].name for a,b in RASTER}
    words,roots=radix()
    root_hash=sha256()
    results=[]
    all_counts=Counter()
    for a,b in RASTER:
        out,err=paths(logs,a,b)
        result=qualify(out,err,a,b,words,roots,root_hash)
        results.append(result)
        all_counts.update({k:result[k] for k in COLS})
    summary=dict(band_tenths=[90,95],shards=PARTS,words=RAW,kept=KEPT,roots=N,
                 depth=max(r["depth"] for r in results),open=0,**dict(all_counts),
                 word_sha256=WORD_SHA,root_sha256=root_hash.hexdigest())
    assert summary==frozen["summary"],(summary,frozen["summary"])
    if "ranges" in frozen:assert results==frozen["ranges"]
    atom(d/"independent-summary.json",json.dumps(summary,indent=2)+"\n")
    atom(d/"independent-ranges.json",json.dumps(results,indent=2)+"\n")
    print(json.dumps(summary,indent=2))

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("mode",choices=("radix","build","run","verify"))
    p.add_argument("--work",type=Path,default=Path("."))
    p.add_argument("--cxx",default="g++")
    p.add_argument("--expected",type=Path)
    p.add_argument("--expected-sha")
    a=p.parse_args()
    if a.mode=="radix":
        w,r=radix()
        print(RAW,KEPT,len(r),sha256(w).hexdigest(),RASTER_SHA)
    elif a.mode=="build":
        build(a.work,a.cxx)
    else:
        if a.expected is None or a.expected_sha is None:
            p.error("run and verify require --expected and --expected-sha")
        frozen=expect(a.expected,a.expected_sha)
        (run if a.mode=="run" else verify)(a.work,frozen,a.expected_sha)

if __name__=="__main__":main()
