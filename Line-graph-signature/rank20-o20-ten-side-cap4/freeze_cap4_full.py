#!/usr/bin/env python3
"""Construct the frozen ordered partition without computing a matching."""
from hashlib import sha256
from pathlib import Path
import re
import sys

SOURCE = "a43812ada341c256dab0faa049da23798317ef6285d5c778ed17a754124269cd"
PILOT_ROWS = "d099b10f47b6398d22150bb2840e219087b68333fd2f70e8a8a523649cedfabc"
PILOT_RECEIPT = "62e032768f802b3845ec86879547eb39e4e5796a02dc89f31eace425d7eb5917"
PICKS = tuple(306*i//8 for i in range(8))
N, BLOCKS = 298, 32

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
    for i in PICKS:
        assert re.search(rb"(?m)^root "+str(i).encode()+rb" seed \d+ completion-link \d+ masks 1001 q7 1001 ",result)
    retained = [r for r in roots if r[0] not in PICKS]
    assert len(retained)==N and sorted(set(PICKS)|{r[0] for r in retained}) == list(range(306))
    out.mkdir(exist_ok=False)
    receipts=[]
    full=b''
    for b in range(BLOCKS):
        lo,hi=N*b//BLOCKS,N*(b+1)//BLOCKS
        R=retained[lo:hi]
        assert 9<=len(R)<=10 and not {r[0] for r in R}.intersection(PICKS)
        stream=''.join(map(row,R)).encode('ascii')
        full+=stream
        (out/f"roots-{b:02}.txt").write_bytes(stream)
        ids=','.join(str(r[0]) for r in R)
        receipts.append(f"{b:02} {lo} {hi} {len(R)} {1001*len(R)} {ids} {sha(stream)}\n")
    (out/"retained-roots.txt").write_bytes(full)
    plan=("seed10 "+SOURCE+"\npilot-row-file "+PILOT_ROWS+"\npilot-receipt "+PILOT_RECEIPT+"\n"
          +"retained-roots "+sha(full)+"\nblock lo hi roots masks root-ids rows-sha\n"
          +''.join(receipts)).encode('ascii')
    (out/"plan.txt").write_bytes(plan)
    print("plan SHA",sha(plan),"retained row SHA",sha(full))
    print("32 contiguous filtered intervals, 298 rooted occurrences, 298298 exact-four masks; eight pilot roots absent")
if __name__ == '__main__':
    assert __debug__ and len(sys.argv)==5
    main(*map(Path,sys.argv[1:]))
