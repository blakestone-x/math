#!/usr/bin/env python3
"""Digest-bound, strictly mark-only high-core t2 global workload replay."""
import argparse
import hashlib
from pathlib import Path
import resource
import subprocess
import time

TYPES, BLOCKS, RAW = 42122, 32, 54264
SEED_SHA = "ef1c9af32371c5d5cfa732f5969b28ed73d79bb57780a5f1e139356a01020bc0"
PILOT_SHA = "74dbb36dc971a8491d568e3e54f299ef410119b76d7cf28aa800e5c1e4f15152"
COLUMNS = ("square","penta","old-hex","pure-hex","admitted")
MAX_PENTA = 71_465_688
MEMORY, CPU, WALL, STAGE = 100_000*1024, 25, 35, 120

def sha(b): return hashlib.sha256(b).hexdigest()

def bound():
    resource.setrlimit(resource.RLIMIT_AS,(MEMORY,MEMORY))
    resource.setrlimit(resource.RLIMIT_CPU,(CPU,CPU))

def bounds(i): return TYPES*i//BLOCKS, TYPES*(i+1)//BLOCKS

def fields_to_counts(ws):
    assert len(ws)==2*len(COLUMNS) and tuple(ws[::2])==COLUMNS
    r=tuple(map(int,ws[1::2]))
    assert 0<=r[1]<=r[0]==RAW and r[1]==sum(r[2:]) and all(x>=0 for x in r)
    return r

def pilot(path):
    raw=path.read_bytes()
    assert sha(raw)==PILOT_SHA
    out={}
    for line in raw.decode().splitlines():
        if not line.startswith("pilot type "):continue
        ws=line.split()
        assert ws[-2]=="digest"
        out[int(ws[2])]=fields_to_counts(ws[3:-2])
    assert sorted(out)==[bounds(i)[0] for i in range(BLOCKS)]
    return out

def check_block(i,blob,pil):
    lo,hi=bounds(i)
    n=hi-lo
    assert n in (1316,1317)
    lines=blob.decode().splitlines()
    assert len(lines)==n+2 and lines[0]==f"range {i} {lo} {hi} mode count"
    counts=[]
    for j,line in enumerate(lines[1:-1],lo):
        w=line.split()
        assert w[:2]==["type",str(j)]
        counts.append(fields_to_counts(w[2:]))
    assert counts[0]==pil[lo]
    m=lines[-1].split()
    assert m[:4]==["complete",str(i),str(lo),str(hi)]
    labels=("types","raw",*COLUMNS)
    assert tuple(m[4:4+2*len(labels):2])==labels
    ds=tuple(map(int,m[5:4+2*len(labels):2]))
    assert ds==(n,n*RAW,*(sum(r[k] for r in counts) for k in range(len(COLUMNS))))
    t=m[4+2*len(labels):]
    assert len(t)==15
    assert [tuple(t[k:k+2]) for k in range(0,15,3)]==[
        ("count","calls"),("literal","types"),("literal","raw"),("active","penta"),("active","hex")]
    dp,literal,raw_audit,active_penta,active_hex=map(int,(t[2],t[5],t[8],t[11],t[14]))
    assert 0<dp<=12_000_000 and ds[3]<=MAX_PENTA
    assert literal==1+(i%8==0) and raw_audit==literal*RAW
    assert active_penta==sum(r[1]!=0 for r in counts) and active_hex==sum(r[4]!=0 for r in counts)
    return (*ds,dp,literal,raw_audit,active_penta,active_hex,sha(blob))

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for f in ("binary","census","pilot","out"):p.add_argument(f,type=Path)
    a=p.parse_args()
    assert sha(a.census.read_bytes())==SEED_SHA
    pcounts=pilot(a.pilot)
    a.out.mkdir(exist_ok=True,parents=True)
    start=time.monotonic()
    result=[]
    for i in range(BLOCKS):
        final=a.out/f"count-{i:02}.txt"
        partial=a.out/f"count-{i:02}.partial"
        assert not final.exists()
        remaining=STAGE-(time.monotonic()-start)
        if remaining<=0:raise RuntimeError(f"Stage cap before block {i}; no complete index")
        with partial.open("wb") as f:
            subprocess.run([str(a.binary.resolve()),str(i),str(a.census.resolve())],
                           stdout=f,check=True,timeout=min(WALL,remaining),preexec_fn=bound)
        record=check_block(i,partial.read_bytes(),pcounts)
        result.append(record)
        partial.rename(final)
        print(f"verified high-core count block {i:02} {bounds(i)[0]}..{bounds(i)[1]} "
              f"post-pentagon {record[3]} admitted {record[6]}",flush=True)
    sums=tuple(sum(r[k] for r in result) for k in range(12))
    assert sums[:4]==(TYPES,2_285_708_208,2_285_708_208,252_188_157) and sums[3]==sum(sums[4:7])
    # The earlier generic pilot counted one edgeless square DP call
    # per seed; this square-free-only tool returns RAW directly there.
    assert sums[7]+TYPES==3_111_236
    assert sums[8:]==(36,36*RAW,41_639,40_689)
    assert sums[4:7]==(241_169_940,1_964_247,9_053_970)
    head=("block","lower","upper","types","raw",*COLUMNS,"dp","literal-types","literal-raw",
          "active-penta","active-hex","sha256")
    lines=["\t".join(head)]
    for i,r in enumerate(result):
        lines.append("\t".join(map(str,(i,*bounds(i),*r))))
    data=("\n".join(lines)+"\n").encode()
    (a.out/"blocks-count.tsv").write_bytes(data)
    print(f"complete mark-only {BLOCKS} blocks {TYPES} types raw {sums[1]} post-pentagon {sums[3]} "
          f"old-hex {sums[4]} pure-hex {sums[5]} admitted {sums[6]} active {sums[11]} "
          f"literal types {sums[8]} literal raw {sums[9]} manifest {sha(data)} wall {time.monotonic()-start:.3f} s")

if __name__=="__main__": main()
