from pathlib import Path
from subprocess import run
from hashlib import sha256
from concurrent.futures import ThreadPoolExecutor
import sys

assert __debug__
assert len(sys.argv)==2
target=Path(sys.argv[1])
target.mkdir()
blocks=[(a,a+25) for a in range(10,385,25)]
assert len(blocks)==15 and sum(b-a for a,b in blocks)==375 and blocks[-1][-1]==385
assert sha256(Path("census.txt").read_bytes()).hexdigest()=="62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f"

def verify(pair):
    a,b=pair
    path=target/f"block-{a:03}-{b:03}.txt"
    err=path.with_suffix(".stderr")
    with path.open("wb") as out,err.open("wb") as errors:
        proc=run(["bash","-c","ulimit -v 90000; ulimit -t 20; exec timeout -k 1 27 ./verify_x census.txt \"$1\" \"$2\"","bounded",str(a),str(b)],stdout=out,stderr=errors,timeout=30)
    if proc.returncode:
        raise RuntimeError((a,b,proc.returncode,err.read_text()))
    assert not err.read_bytes()
    ls=path.read_text().splitlines()
    rows=[x.split() for x in ls if x.startswith("seed-count ")]
    assert len(rows)==25
    total=[0]*5
    for i,R in enumerate(rows,a):
        _,sid,count,tris,passed,bad,_,t=R
        num=list(map(int,(count,tris,passed,bad,t)))
        assert int(sid)==i and num[0]==sum(num[1:4]) and num[3]==0
        for k,x in enumerate(num):total[k]+=x
    R=ls[-1].split()
    _,count,tris,passed,bad,_,t=R
    assert list(map(int,(count,tris,passed,bad,t)))==total
    assert len(ls)==total[0]+26
    return (a,b,*total,sha256(path.read_bytes()).hexdigest())

for i in range(0,len(blocks),2):
    # Do not submit another wave unless both current blocks completed.
    with ThreadPoolExecutor(max_workers=2) as pool:
        observed=list(pool.map(verify,blocks[i:i+2]))
    for row in observed:
        print(*row,sep="\t",flush=True)
