#!/usr/bin/env python3
"""Sequential digest-bound manifest and witness runner for 48 fixed graph blocks."""
import argparse
import hashlib
from pathlib import Path
import re
import resource
import subprocess
import time

BLOCKS, TYPES, RAW = 48, 2504, 1_107_568
SEED_SHA = "ea91c4147b857f50d9c58fab39cd50f196f32bd877d7a81bdf99bab4e5eed3de"
PILOT_SHA = "99ddb722dad198c854f812e598ea4942f5376e7d28fec5ac4e037704dcf4790b"
COLUMNS = ("square","penta","old-hex","pure-hex","admitted")
MATCH_COLUMNS = ("witnessed","union","trials","steps","fallback","exact","nodes","digest")
STAGE_SECONDS, BLOCK_SECONDS, CPU_SECONDS = 120, 35, 25
MEMORY = 100_000 * 1024

def sha(data):
    return hashlib.sha256(data).hexdigest()

def limit():
    resource.setrlimit(resource.RLIMIT_AS, (MEMORY, MEMORY))
    resource.setrlimit(resource.RLIMIT_CPU, (CPU_SECONDS, CPU_SECONDS))

def bounds(i):
    return TYPES*i//BLOCKS, TYPES*(i+1)//BLOCKS

def pairs(fields, names):
    assert len(fields)==2*len(names)
    assert tuple(fields[::2])==names
    return tuple(int(v) for v in fields[1::2])

def read_pilot(path):
    b=path.read_bytes()
    assert sha(b)==PILOT_SHA, "Unexpected independently certified pilot digest"
    rows={}
    for line in b.decode().splitlines():
        if not line.startswith("type "):
            continue
        ws=line.split()
        assert ws[-2]=="digest"
        idx=int(ws[1])
        rows[idx]=pairs(ws[2:-2],("square","penta","old-hex","pure-hex","witnessed"))
    assert sorted(rows)==[bounds(b)[0] for b in range(BLOCKS)]
    return rows

def parse_block(data, i, mode, pilot, expected_rows=None):
    lines=data.decode().splitlines()
    lo,hi=bounds(i)
    count=hi-lo
    assert lines[0]==f"range {i} {lo} {hi} mode {mode}"
    assert len(lines)==count+(2 if mode=="count" else 3)
    rows=[]
    for j,line in enumerate(lines[1:1+count],lo):
        w=line.split()
        assert w[:2]==["type",str(j)]
        if mode=="witness":
            assert w[-2]=="witness-digest" and re.fullmatch(r"[0-9a-f]{1,16}",w[-1])
            w=w[:-2]
        r=pairs(w[2:],COLUMNS)
        assert 0<=r[1]<=r[0]<=RAW
        assert r[1]==sum(r[2:])
        assert all(x>=0 for x in r)
        rows.append(r)
    assert rows[0]==pilot[lo], "Block's first type mismatches the independent pilot"
    if expected_rows is not None:
        assert rows==expected_rows
    m=lines[1+count].split()
    assert m[:4]==["complete",str(i),str(lo),str(hi)]
    labels=("types","raw",*COLUMNS)
    assert tuple(m[4:4+2*len(labels):2])==labels
    ds=tuple(int(v) for v in m[5:4+2*len(labels):2])
    totals=tuple(sum(r[k] for r in rows) for k in range(5))
    assert ds==(count,count*RAW,*totals)
    t=m[4+2*len(labels):]
    assert len(t)==9 and t[:2]==["count","calls"] and t[3:5]==["literal","types"] and t[6:8]==["literal","raw"]
    dp,literal,raw_audit=map(int,(t[2],t[5],t[8]))
    assert 0<dp<=2_000_000
    assert literal==(1+(i%8==0) if mode=="count" else 0)
    assert raw_audit==literal*RAW
    assert totals[1]<=23_331_660 and totals[-1]<=2_000_000
    if mode=="count":
        return rows,(*ds,dp,literal,raw_audit,sha(data))
    m=lines[-1].split()
    assert m[:2]==["matching",str(i)]
    assert tuple(m[2::2])==MATCH_COLUMNS
    k=tuple(int(v) for v in m[3:-1:2])
    digest=m[-1]
    assert re.fullmatch(r"[0-9a-f]{1,16}",digest)
    assert k[0]==totals[-1] and k[4]==k[5] and k[6]<=2_000_000
    return rows,(*ds,dp,literal,raw_audit,*k,digest,sha(data))

def emit_index(mode, results):
    header=("block","lower","upper","types","raw",*COLUMNS,"dp","literal-types","literal-raw")
    if mode=="witness":
        header+=MATCH_COLUMNS
    header+=("sha256",)
    lines=["\t".join(header)]
    for i,record in enumerate(results):
        lines.append("\t".join(map(str,(i,*bounds(i),*record))))
    return ("\n".join(lines)+"\n").encode()

def read_count_manifest(out,pilot):
    rows,records=[],[]
    for block in range(BLOCKS):
        f=out/f"count-{block:02}.txt"
        a,b=parse_block(f.read_bytes(),block,"count",pilot)
        rows.append(a);records.append(b)
    assert (out/"blocks-count.tsv").read_bytes()==emit_index("count",records)
    return rows,records

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("mode",choices=("count","witness"))
    p.add_argument("binary",type=Path)
    p.add_argument("unrooted",type=Path)
    p.add_argument("pilot",type=Path)
    p.add_argument("out",type=Path)
    args=p.parse_args()
    now=time.monotonic()
    src=args.unrooted.resolve()
    assert sha(src.read_bytes())==SEED_SHA, "Unexpected structural catalogue digest"
    pilot=read_pilot(args.pilot)
    out=args.out.resolve();out.mkdir(parents=True,exist_ok=True)
    count_rows,count_summary=read_count_manifest(out,pilot) if args.mode=="witness" else (None,None)
    if count_summary is not None:
        assert sum(r[3] for r in count_summary)==153_500_894
        assert sum(r[2] for r in count_summary)==1_011_920_865
    result=[]
    for block in range(BLOCKS):
        final=out/f"{args.mode}-{block:02}.txt"
        tmp=out/f"{args.mode}-{block:02}.partial"
        assert not final.exists(), f"Will not overwrite completed {final}"
        cmd=[str(args.binary.resolve()),"--"+args.mode,str(block),str(src)]
        if args.mode=="witness":
            cmd.append(str(out/f"count-{block:02}.txt"))
        remaining=STAGE_SECONDS-(time.monotonic()-now)
        if remaining<=0:
            raise RuntimeError(f"Global time cap before block {block}; earlier files are distinct")
        with tmp.open("wb") as f:
            subprocess.run(cmd,stdout=f,check=True,timeout=min(remaining,BLOCK_SECONDS),preexec_fn=limit)
        rows,record=parse_block(tmp.read_bytes(),block,args.mode,pilot,count_rows[block] if count_rows else None)
        result.append(record)
        tmp.rename(final)
        print(f"verified {args.mode} block {block:02} {bounds(block)[0]}..{bounds(block)[1]} "
              f"after-pentagon {record[3]} admitted {record[6]}",flush=True)
    assert sum(r[0] for r in result)==TYPES
    assert sum(r[1] for r in result)==2_773_350_272
    assert sum(r[2] for r in result)==1_011_920_865
    assert sum(r[3] for r in result)==153_500_894
    assert sum(r[3] for r in result)==sum(sum(r[j] for j in (4,5,6)) for r in result)
    if args.mode=="count":
        assert sum(r[8] for r in result)==54 and sum(r[9] for r in result)==54*RAW
    else:
        assert sum(r[10] for r in result)==sum(r[6] for r in result)
    idx=out/f"blocks-{args.mode}.tsv"
    idx.write_bytes(emit_index(args.mode,result))
    print(f"complete {args.mode} {BLOCKS} blocks, {TYPES} types; raw {sum(r[1] for r in result)}; "
          f"square {sum(r[2] for r in result)}; after pentagons {sum(r[3] for r in result)}; "
          f"old-hex {sum(r[4] for r in result)}; pure-hex {sum(r[5] for r in result)}; "
          f"admitted {sum(r[6] for r in result)}; manifest {sha(idx.read_bytes())}; "
          f"wall {time.monotonic()-now:.3f} s")
    if args.mode=="witness":
        print(f"witnesses {sum(r[10] for r in result)}; DSU {sum(r[11] for r in result)}; "
              f"greedy trials {sum(r[12] for r in result)}; greedy steps {sum(r[13] for r in result)}; "
              f"fallback {sum(r[14] for r in result)}; exact nodes {sum(r[16] for r in result)}")

if __name__=="__main__":
    main()
