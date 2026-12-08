from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from hashlib import sha256
from subprocess import run
from math import comb
import re
import sys

assert __debug__
assert len(sys.argv) in (2,5)
work=Path(sys.argv[1])
work.mkdir(exist_ok=True)
rows=[(o,i,p) for o,s in ((20,1),(22,4)) for i in range(s) for p in range(8)]
if len(sys.argv)==5:
    rows=[tuple(map(int,sys.argv[2:]))]
    assert rows[0] in [(o,i,p) for o,s in ((20,1),(22,4)) for i in range(s) for p in range(8)]

def attempt(argv,limit,mem):
    proc=run(["bash","-c",f"ulimit -v {mem}; ulimit -t {limit}; exec timeout -k 1 {limit+8} \"$@\"", "bounded", *argv],capture_output=True,timeout=limit+11)
    if proc.returncode:
        raise RuntimeError((argv,proc.returncode,proc.stdout.decode(),proc.stderr.decode()))
    return proc.stdout.decode().strip()

def trial(scope):
    o,i,p=scope
    label=f"{o}-{i}-{p}"
    cert=work/f"cert-{label}.txt"
    stem=(str(o),str(i),str(p))
    v=attempt([f"./cubes{o}",f"seeds{o}.txt",*stem[1:],str(cert)],75,175000)
    a=attempt(["./audit",f"seeds{o}.txt",str(cert),*stem],55,125000)
    vm=re.fullmatch(rf"seed {o} {i} {p} raw=(\d+) covered=(\d+) cubes=(\d+) words=(\d+) fallback=(\d+)",v)
    am=re.fullmatch(rf"audit {o} {i} {p} covered=(\d+) cubes=(\d+) memberships=(\d+)",a)
    assert vm and am, (v,a)
    raw,covered,cubes,words,fb=map(int,vm.groups())
    covered2,cubes2,volume=map(int,am.groups())
    assert raw==covered==covered2==comb(3*o//2-3,21-o//2-p.bit_count()) and cubes==cubes2
    h=sha256(cert.read_bytes()).hexdigest()
    return (o,i,p,raw,cubes,volume,words,fb,h)

with ThreadPoolExecutor(max_workers=4) as pool:
    for row in pool.map(trial, rows):
        print(*row,sep="\t",flush=True)
