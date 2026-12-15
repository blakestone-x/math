#!/usr/bin/env python3
"""Build/replay immutable P9 proof ranges or check existing native logs.

'verify' regenerates the radial word and ordered root inputs independently of
the C++ DFS, and checks every archived range and the canonical streams.
"""
import argparse
from collections import Counter
import fcntl
from hashlib import sha256
from itertools import combinations_with_replacement
import json
from pathlib import Path
import re
import subprocess
import sys

if not __debug__:
    raise SystemExit("Do not disable Python assertions")

HERE=Path(__file__).resolve().parent
UNIT=1024000
GRID=65536
COLS=("splits","algebra","population","path","prefix")
RANGE_KEYS=("index","lo","hi","sha256","depth",*COLS)
SUMMARY_KEYS=("band_tenths","shards","words","kept","roots","depth","open",
              *COLS,"word_sha256","root_sha256")
SRC_SHA={
    "verify-base.cpp":"ee8d0896155b1a705c36b7e149cd9b71a1d818b34d0f8d2b75f175a060d72db5",
    "verify-p9.cpp":"536c5934f36ad38e993d2109b81575f1ba985b9751518e8d39138f3a6cf1c7a5",
}
RANGES=re.compile(
    rb"tenth-band (\d+) (\d+) range (\d+) (\d+) words (\d+) kept (\d+) roots (\d+)"
    rb" examined (\d+) depth (\d+) open (\d+) splits (\d+) algebra (\d+)"
    rb" population (\d+) path (\d+) prefix (\d+)\n"
)

def hash_file(path):
    h=sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024*1024), b""):
            h.update(chunk)
    return h.hexdigest()

def canonical(summary):
    a,b=summary["band_tenths"]
    return (f"band{a} words {summary['kept']} roots {summary['roots']} "
            f"max-depth {summary['depth']} open {summary['open']}\n"
            f"word-sha256 {summary['word_sha256']}\n"
            f"root-sha256 {summary['root_sha256']}\n"
            "splits algebra population path prefix: "
            +" ".join(str(summary[k]) for k in COLS)+"\n").encode("ascii")

def literal_bands():
    bands=json.loads((HERE/"bands.json").read_bytes())
    assert [(b["band_tenths"],b["shards"],b["roots"]) for b in bands]==[
        ([85,90],337,810612),([90,95],307,737594),
        ([95,100],233,505714),([100,108],227,447447)]
    assert sum(b["roots"] for b in bands)==2501367
    canonical_expected=b""
    out={}
    for band in bands:
        key=band["band_tenths"][0]
        assert band["source"]==("verify-base.cpp" if key==100 else "verify-p9.cpp")
        assert band["range_file"]==f"ranges-{key}.tsv"
        n,parts=band["roots"],band["shards"]
        raw=(HERE/band["range_file"]).read_bytes()
        assert sha256(raw).hexdigest()==band["range_file_sha256"]
        lines=raw.decode("ascii").splitlines()
        assert lines[0].split("\t")==list(RANGE_KEYS)
        rr=[]
        for line in lines[1:]:
            fields=line.split("\t")
            assert len(fields)==len(RANGE_KEYS)
            rr.append({k:v if k=="sha256" else int(v) for k,v in zip(RANGE_KEYS,fields)})
        # Recover and check the original full JSON digest from the compact
        # range table, preserving field order and the original final LF.
        assert sha256((json.dumps(rr,indent=2)+"\n").encode()).hexdigest()==band["range_sha256"]
        assert len(rr)==parts
        total=Counter()
        for i,r in enumerate(rr):
            lo,hi=n*i//parts,n*(i+1)//parts
            assert (r["index"],r["lo"],r["hi"])==(i,lo,hi) and lo<hi
            assert re.fullmatch(r"[0-9a-f]{64}",r["sha256"])
            assert 0<=r["depth"]<=100 and min(r[k] for k in COLS)>=0
            assert hi-lo+r["splits"]==sum(r[k] for k in COLS[1:])
            total.update({k:r[k] for k in COLS})
        assert dict(total)=={k:band[k] for k in COLS}
        assert max(r["depth"] for r in rr)==band["depth"] and band["open"]==0
        canonical_expected+=canonical(band)
        assert sha256(canonical(band)).hexdigest()==band["replay_sha256"]
        summary={k:band[k] for k in SUMMARY_KEYS}
        assert sha256((json.dumps(summary,indent=2)+"\n").encode()).hexdigest()==band["summary_sha256"]
        out[key]=(band,rr)
    assert canonical_expected==(HERE/"replay.txt").read_bytes()
    return out

def survive(w,Mmin):
    # Directed upper and lower envelopes of the radial word inequalities.
    upper=[UNIT]
    for i,j in enumerate(w[1:],1):
        x=(1932*UNIT//1000 if i==1 else 2*upper[-1])
        if j!=i:
            x=min(x,upper[j]+UNIT)
        upper.append(x)
    lower=[0]*9+[Mmin-119*UNIT//100,Mmin,Mmin+86*UNIT//100]
    for i in reversed(range(1,12)):
        lower[i-1]=max(lower[i-1],lower[i]//2)
        if w[i]!=i:
            lower[w[i]]=max(lower[w[i]],lower[i]-UNIT)
    for i in range(1,12):
        lower[i]=max(lower[i-1],lower[i])
    if any(x>y for x,y in zip(lower,upper)):
        return None

    cells=[[j for j in range(w[i],i) if not (i<11 and j>=w[-1])]
           for i in range(12)]
    cap={-1:0}
    for i in range(12):
        bounds=[cap[i-1]+2*len(cells[i])]
        for j in range(i):
            if 5*lower[j]<4*(Mmin+UNIT):
                continue
            crossing=sum(k<j for h in range(j,i+1) for k in cells[h])
            bounds.append(cap[j-1]+2*crossing+(i+1-j)**2//2)
        if 20*upper[i]<17*Mmin:
            sphere=sum(x+upper[i]>=Mmin+86*UNIT//100 for x in upper)
            bounds.append(sphere**2-2)
        cap[i]=min(bounds)
    if cap[11]<23:
        return None
    return lower,upper

def radix(band):
    # Flat weak-combination enumeration, not the C++ recursive enumerator.
    Mmin=band["band_tenths"][0]*UNIT//10
    words=bytearray()
    points=[]
    n=0
    kept=0
    for tail in combinations_with_replacement(range(11),11):
        if any(v>i for i,v in enumerate(tail,1)):
            continue
        w=(0,*tail)
        n+=1
        if sum(range(12))-sum(w)<12:
            continue
        assert survive(w,335*UNIT//10) is None
        envelopes=survive(w,Mmin)
        if envelopes is None:
            continue
        lower,upper=envelopes
        kept+=1
        words.extend(("w "+" ".join(map(str,(kept,n,len(points),*w)))+"\n").encode("ascii"))
        for qi in range(10):
            low=(lower[qi]*GRID)//UNIT
            high=-(-(upper[qi]*GRID)//UNIT)
            if low<=GRID<=high:
                for xi in range(11):
                    points.append((qi,xi))
    assert (n,kept,len(points))==(band["words"],band["kept"],band["roots"])
    assert sha256(words).hexdigest()==band["word_sha256"]
    return words,points

def verify_one(path,band,r,expected_words,points,root_hash):
    assert path.with_suffix(".err").stat().st_size==0, path
    idx=r["lo"]
    assert r["lo"]<r["hi"]<=len(points)
    words=bytearray()
    tally=Counter()
    tail=None
    content_hash=sha256()
    with path.open("rb") as f:
        for line in f:
            assert tail is None, path
            content_hash.update(line)
            if line.startswith(b"w "):
                words.extend(line)
            elif line.startswith(b"r "):
                assert line.endswith(b"\n") and idx<r["hi"], path
                ident,qi,xi,unresolved,*nums=map(int,line.split()[1:])
                assert (ident,qi,xi)==(idx,*points[idx]) and unresolved==0, path
                assert len(nums)==len(COLS) and min(nums)>=0, path
                assert 1+nums[0]==sum(nums[1:]), path
                tally.update(dict(zip(COLS,nums)))
                root_hash.update(line)
                idx+=1
            else:
                tail=RANGES.fullmatch(line)
                assert tail is not None, path
    assert words==expected_words and idx==r["hi"] and tail is not None
    fields=tuple(map(int,tail.groups()))
    counters=dict(zip(COLS,fields[10:]))
    assert fields[:10]==(*band["band_tenths"],r["lo"],r["hi"],band["words"],
                         band["kept"],band["roots"],r["hi"]-r["lo"],r["depth"],0), path
    assert counters==dict(tally)=={k:r[k] for k in COLS}, path
    assert content_hash.hexdigest()==r["sha256"], path

def build(band,work):
    source=work/band["source"]
    assert hash_file(source)==SRC_SHA[source.name]
    lo,hi=band["band_tenths"]
    binary=(work/f"native-{lo}").resolve()
    cmd=[CXX,"-std=c++20","-O3","-fsanitize=undefined","-fno-sanitize-recover=undefined",
         f"-DLO10={lo}",f"-DHI10={hi}",str(source.resolve()),"-o",str(binary)]
    subprocess.run(cmd,check=True)
    # Keep hashes so 'run' cannot silently reuse a different binary or source.
    record=dict(source_sha256=SRC_SHA[source.name],binary_sha256=hash_file(binary))
    (work/f"build-{lo}.json").write_text(json.dumps(record,indent=2)+"\n")

def run_shards(band,rows,work,parts):
    lo=band["band_tenths"][0]
    binary=(work/f"native-{lo}").resolve()
    source=work/band["source"]
    record=json.loads((work/f"build-{lo}.json").read_bytes())
    assert record==dict(source_sha256=hash_file(source),binary_sha256=hash_file(binary))
    assert record["source_sha256"]==SRC_SHA[source.name]
    directory=work/f"band-{lo}"
    directory.mkdir(parents=True,exist_ok=True)
    with (directory/"replay.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        for idx in (range(len(rows)) if parts is None else parts):
            assert 0<=idx<len(rows)
            r=rows[idx]
            out=directory/f"part-{idx:03d}.log"
            err=out.with_suffix(".err")
            if out.exists():
                assert hash_file(out)==r["sha256"] and err.stat().st_size==0, out
                continue
            tmp=out.with_suffix(".partial")
            with tmp.open("wb") as o,err.open("wb") as e:
                subprocess.run([str(binary),str(r["lo"]),str(r["hi"])],
                               stdout=o,stderr=e,check=True)
            assert hash_file(tmp)==r["sha256"] and err.stat().st_size==0, tmp
            tmp.replace(out)
            print(lo,idx,r["lo"],r["hi"],file=sys.stderr,flush=True)

def verify_band(band,rows,work):
    lo=band["band_tenths"][0]
    directory=work/f"band-{lo}"
    expected={f"part-{i:03d}.log" for i in range(len(rows))}
    actual={p.name for p in directory.glob("part-*.log")}
    assert expected==actual, f"Missing or extra completed ranges for {lo}"
    words,points=radix(band)
    root_hash=sha256()
    for r in rows:
        verify_one(directory/f"part-{r['index']:03d}.log",band,r,words,points,root_hash)
    assert root_hash.hexdigest()==band["root_sha256"]
    sys.stdout.buffer.write(canonical(band))

CXX="g++"
def main():
    global CXX
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("action",choices=("manifests","radix","build","run","verify"))
    p.add_argument("band",choices=("all","85","90","95","100"),nargs="?",default="all")
    p.add_argument("--work",type=Path,default=Path("work"))
    p.add_argument("--part",type=int,action="append")
    p.add_argument("--cxx",default="g++")
    args=p.parse_args()
    CXX=args.cxx
    if args.part is not None and (args.action!="run" or args.band=="all"):
        p.error("--part requires run and a single band")
    bands=literal_bands()
    wanted=list(bands) if args.band=="all" else [int(args.band)]
    for k in wanted:
        band,rr=bands[k]
        if args.action=="manifests":
            sys.stdout.buffer.write(canonical(band))
        elif args.action=="radix":
            radix(band)
            print(k, band["words"], band["kept"], band["roots"], band["word_sha256"])
        elif args.action=="build":
            build(band,args.work)
        elif args.action=="run":
            run_shards(band,rr,args.work,args.part)
        else:
            verify_band(band,rr,args.work)

if __name__=="__main__":
    main()
