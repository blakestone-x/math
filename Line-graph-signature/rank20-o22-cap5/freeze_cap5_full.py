#!/usr/bin/env python3
"""Construct the frozen ordered partition without computing a matching."""
from hashlib import sha256
from pathlib import Path
import re
import sys

SOURCE = "a43812ada341c256dab0faa049da23798317ef6285d5c778ed17a754124269cd"
PILOT_ROWS = "d9657bf3642ae89806abded32d6b33f4d6b62ed2baef27dc721497f029376328"
PILOT_RECEIPT = "e0149ee5a06e1a28d3fe6d3685878a9e35da052f94e187f4ba5c6199f5b919b2"
PICKS = tuple(306*i//4 for i in range(4))
assert PICKS==(0,76,153,229)
N, BLOCKS = 302, 76

def sha(b):
    return sha256(b).hexdigest()

def row(r):
    idx, i, j, a, b, E = r
    return "root " + " ".join(map(str, (idx, i, j, a, b))) + " " + " ".join(f"{u}-{v}" for u,v in E) + "\n"

def main(seed, pilot, receipt, out):
    src, pin, result = (x.read_bytes() for x in (seed,pilot,receipt))
    assert (sha(src),sha(pin),sha(result)) == (SOURCE,PILOT_ROWS,PILOT_RECEIPT)
    lines = src.decode('ascii').splitlines()
    assert lines[0] == "catalog 10 size 66" and len(lines) == 67
    roots = []
    for i,line in enumerate(lines[1:]):
        m = re.fullmatch(r"seed (\d+) aut (\d+) forced (\d+) : (.*)",line)
        assert m and int(m[1]) == i
        links = [tuple(map(int,e.split('-'))) for e in m[4].split()]
        assert len(links) == 15 and all(0<=u<v<10 for u,v in links)
        assert all(sum(x in e for e in links)==3 for x in range(10))
        for j,(a,b) in enumerate(links):
            E = links[:j]+links[j+1:]
            if len(set(E)) != 14:
                continue
            roots.append((len(roots),i,j,a,b,E))
    assert len(roots)==306 and len(set((x[1],x[2]) for x in roots))==306
    assert ''.join(row(roots[i]) for i in PICKS).encode('ascii') == pin
    for j,i in enumerate(PICKS):
        assert re.search(rb"(?m)^"+str(j).encode()+b" "+str(i).encode()+rb" 2002 2002 0 [1-9] [0-9a-f]{16} [0-9a-f]{64} [0-9a-f]{64}$",result)
    assert b"four roots 8008 exact5 profiles q8-pass 8008 fail 0 min-gain 1 full-DSU 8008 endpoint-perfect 12\n" in result
    retained = [r for r in roots if r[0] not in PICKS]
    assert len(retained)==N and sorted(set(PICKS)|{r[0] for r in retained}) == list(range(306))
    out.mkdir(exist_ok=False)
    receipts=[]
    full=b''
    for b in range(BLOCKS):
        lo,hi=N*b//BLOCKS,N*(b+1)//BLOCKS
        R=retained[lo:hi]
        assert 3<=len(R)<=4 and not {r[0] for r in R}.intersection(PICKS)
        stream=''.join(map(row,R)).encode('ascii')
        full+=stream
        (out/f"roots-{b:02}.txt").write_bytes(stream)
        ids=','.join(str(r[0]) for r in R)
        receipts.append(f"{b:02} {lo} {hi} {len(R)} {2002*len(R)} {ids} {sha(stream)}\n")
    (out/"retained-roots.txt").write_bytes(full)
    plan=("seed10 "+SOURCE+"\npilot-row-file "+PILOT_ROWS+"\npilot-receipt "+PILOT_RECEIPT+"\n"
          +"retained-roots "+sha(full)+"\nblock lo hi roots masks root-ids rows-sha\n"
          +''.join(receipts)).encode('ascii')
    (out/"plan.txt").write_bytes(plan)
    print("plan SHA",sha(plan),"retained row SHA",sha(full))
    print("76 contiguous filtered intervals, 302 rooted occurrences, 604604 exact-five masks; four pilot roots absent")
if __name__ == '__main__':
    assert __debug__ and len(sys.argv)==5
    main(*map(Path,sys.argv[1:]))
