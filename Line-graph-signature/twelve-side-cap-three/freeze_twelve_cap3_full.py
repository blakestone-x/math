#!/usr/bin/env python3
"""Construct the frozen ordered partition without computing a matching."""
from hashlib import sha256
from pathlib import Path
import re
import sys

SOURCE = "5072590993ab7e17da0056845cc3830ca372768d5eb82aaf7b3fea11871d1197"
PILOT_ROWS = "97f7774c75dc7640870a04639dbeb24ff7d24346a8e7af94de31633ebfc7e658"
PILOT_RECEIPT = "fc0aee32841937c11df9fd0a9fd9ae85e6ecb71becbfca98637eee3737a1db07"
PICKS = tuple(1668*i//4 for i in range(4))
assert PICKS==(0,417,834,1251)
N, BLOCKS = 1664, 416

def sha(b):
    return sha256(b).hexdigest()

def row(r):
    idx, i, j, a, b, E = r
    return "root " + " ".join(map(str, (idx, i, j, a, b))) + " " + " ".join(f"{u}-{v}" for u,v in E) + "\n"

def main(seed, pilot, receipt, out):
    src, pin, result = (x.read_bytes() for x in (seed,pilot,receipt))
    assert (sha(src),sha(pin),sha(result)) == (SOURCE,PILOT_ROWS,PILOT_RECEIPT)
    lines = src.decode('ascii').splitlines()
    assert lines[0] == "catalog 12 size 365" and len(lines) == 366
    roots = []
    for i,line in enumerate(lines[1:]):
        m = re.fullmatch(r"seed (\d+) aut (\d+) forced (\d+) : (.*)",line)
        assert m and int(m[1]) == i
        links = [tuple(map(int,e.split('-'))) for e in m[4].split()]
        assert len(links) == 18 and all(0<=u<v<12 for u,v in links)
        assert all(sum(x in e for e in links)==3 for x in range(12))
        for j,(a,b) in enumerate(links):
            E = links[:j]+links[j+1:]
            if len(set(E)) != 17:
                continue
            roots.append((len(roots),i,j,a,b,E))
    assert len(roots)==1668 and len(set((x[1],x[2]) for x in roots))==1668
    assert ''.join(row(roots[i]) for i in PICKS).encode('ascii') == pin
    for j,i in enumerate(PICKS):
        assert re.search(rb"(?m)^"+str(j).encode()+b" "+str(i).encode()+rb" 680 680 0 [1-9] [0-9a-f]{16} [0-9a-f]{64} [0-9a-f]{64}$",result)
    assert b"four roots 2720 exact3 profiles q7-pass 2720 fail 0 min-gain 1 full-DSU 2720 endpoint-perfect 12\n" in result
    retained = [r for r in roots if r[0] not in PICKS]
    assert len(retained)==N and sorted(set(PICKS)|{r[0] for r in retained}) == list(range(1668))
    out.mkdir(exist_ok=False)
    receipts=[]
    full=b''
    for b in range(BLOCKS):
        lo,hi=N*b//BLOCKS,N*(b+1)//BLOCKS
        R=retained[lo:hi]
        assert len(R)==4 and not {r[0] for r in R}.intersection(PICKS)
        stream=''.join(map(row,R)).encode('ascii')
        full+=stream
        (out/f"roots-{b:02}.txt").write_bytes(stream)
        ids=','.join(str(r[0]) for r in R)
        receipts.append(f"{b:02} {lo} {hi} {len(R)} {680*len(R)} {ids} {sha(stream)}\n")
    (out/"retained-roots.txt").write_bytes(full)
    plan=("seed12 "+SOURCE+"\npilot-row-file "+PILOT_ROWS+"\npilot-receipt "+PILOT_RECEIPT+"\n"
          +"retained-roots "+sha(full)+"\nblock lo hi roots masks root-ids rows-sha\n"
          +''.join(receipts)).encode('ascii')
    (out/"plan.txt").write_bytes(plan)
    print("plan SHA",sha(plan),"retained row SHA",sha(full))
    print("416 contiguous filtered intervals, 1664 rooted occurrences, 1131520 exact-three masks; four pilot roots absent")
if __name__ == '__main__':
    assert __debug__ and len(sys.argv)==5
    main(*map(Path,sys.argv[1:]))
