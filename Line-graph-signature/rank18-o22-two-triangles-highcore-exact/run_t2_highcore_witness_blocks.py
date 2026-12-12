#!/usr/bin/env python3
"""Digest-bound direct witness replay from all 32 completed high-core mark manifests."""
import argparse
from pathlib import Path
import re
import subprocess
import time
import run_t2_highcore_mark_blocks as C

INDEX_SHA = "b19ac537a442eade1cb8b59cfa61656fa582a75a57a95784bc490d9a28ff9311"
CW = ("witnessed","union","trials","steps","fallback","exact","nodes","digest")
MAX_PENTA, MAX_DIRECT = 29_214_754, 480_936

def counts(out, pilot):
    t=(out/"blocks-count.tsv").read_bytes()
    assert C.sha(t)==INDEX_SHA, "Unexpected independent count manifest"
    idx=t.decode().splitlines()
    assert len(idx)==C.BLOCKS+1
    rows=[]
    for i in range(C.BLOCKS):
        f=out/f"count-{i:02}.txt"
        data=f.read_bytes()
        exact=C.check_block(i,data,pilot)
        assert idx[i+1]=="\t".join(map(str,(i,*C.bounds(i),*exact)))
        assert exact[3]<=MAX_PENTA and exact[6]<=MAX_DIRECT
        rows.append(exact)
    assert sum(r[6] for r in rows)==9_053_970
    return rows

def check(i, data, prior, summary):
    lo,hi=C.bounds(i)
    L=hi-lo
    ws,ps=data.decode().splitlines(),prior.decode().splitlines()
    assert ws[0]==f"range {i} {lo} {hi} mode witness" and len(ws)==L+3
    for ln,ref in zip(ws[1:L+1],ps[1:L+1]):
        ri,tag,value=ln.rsplit(" ",2)
        assert ri==ref and tag=="witness-digest" and re.fullmatch(r"[0-9a-f]{1,16}",value)
    observed=ws[-2].split()
    planned=ps[-1].split()
    a=planned.index("literal")
    assert observed==planned[:a]+["literal","types","0","literal","raw","0"]+planned[a+6:]
    z=ws[-1].split()
    assert z[:2]==["matching",str(i)] and tuple(z[2::2])==CW
    vals=tuple(map(int,z[3:-1:2]))
    assert vals[0]==summary[6] and vals[4]==vals[5] and vals[6]<=2_000_000
    assert re.fullmatch(r"[0-9a-f]{1,16}",z[-1])
    return (*summary[:8],*vals,z[-1],C.sha(prior),C.sha(data))

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for s in ("binary","census","pilot","countdir","out"):p.add_argument(s,type=Path)
    a=p.parse_args()
    assert C.sha(a.census.read_bytes())==C.SEED_SHA
    pcounts=C.pilot(a.pilot)
    index=counts(a.countdir,pcounts)
    a.out.mkdir(exist_ok=True,parents=True)
    result=[]
    start=time.monotonic()
    for i in range(C.BLOCKS):
        prior=a.countdir/f"count-{i:02}.txt"
        final=a.out/f"witness-{i:02}.txt"
        part=a.out/f"witness-{i:02}.partial"
        assert not final.exists()
        remaining=C.STAGE-(time.monotonic()-start)
        if remaining<=0:raise RuntimeError(f"stage time cap before block {i}")
        with part.open("wb") as f:
            subprocess.run([str(a.binary.resolve()),str(i),str(a.census.resolve()),str(prior.resolve())],
                           stdout=f,check=True,timeout=min(C.WALL,remaining),preexec_fn=C.bound)
        r=check(i,part.read_bytes(),prior.read_bytes(),index[i])
        result.append(r)
        part.rename(final)
        print(f"verified witness block {i:02} {C.bounds(i)[0]}..{C.bounds(i)[1]} "
              f"after pentagons {r[3]} direct {r[8]}",flush=True)
    z=tuple(sum(r[k] for r in result) for k in range(15))
    assert z[0]==C.TYPES and z[6]==z[8]==9_053_970 and z[3]==252_188_157 and z[12]==z[13]
    head=("block","lower","upper","types","raw",*C.COLUMNS,"dp",*CW,"count-sha256","witness-sha256")
    lines=["\t".join(head)]
    for i,r in enumerate(result):lines.append("\t".join(map(str,(i,*C.bounds(i),*r))))
    data=("\n".join(lines)+"\n").encode()
    (a.out/"blocks-witness.tsv").write_bytes(data)
    print(f"complete witness {C.BLOCKS} blocks {z[0]} types raw {z[1]} post-pentagon {z[3]} "
          f"old-hex {z[4]} pure-hex {z[5]} witnessed {z[8]} DSU {z[9]} trials {z[10]} "
          f"steps {z[11]} fallback {z[12]} nodes {z[14]} manifest {C.sha(data)} "
          f"wall {time.monotonic()-start:.3f} s")

if __name__=="__main__":main()
