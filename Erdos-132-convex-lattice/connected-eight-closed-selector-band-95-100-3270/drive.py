from hashlib import sha256
from pathlib import Path
from subprocess import run, TimeoutExpired
import fcntl, gzip, json, os, re, shutil

SRC=Path("verify-p8.cpp")
BIN=Path("./native-cold-p8-95").resolve()
D=Path("cold-p8-95")
N=505714
BASE=263
FLOOR=24
LIMIT=125
SOURCE_SHA="c9b0940949508c39e32c6270d5f15eebbd98b66fce52740955feb21db498f25a"
assert sha256(SRC.read_bytes()).hexdigest()==SOURCE_SHA
assert BIN.is_file()
D.mkdir(exist_ok=True)

def accept(p, a, b):
    with gzip.open(p,"rb") as h:
        tail=None
        for line in h:tail=line
    assert tail and re.fullmatch(
        rb"tenth-band 95 100 range %d %d words 149226 kept 20335 roots 505714 examined %d depth \d+ open 0 splits \d+ algebra \d+ population \d+ path \d+ prefix \d+\n"
        %(a,b,b-a),tail), (p,tail)

def shade(a,b):
    stem=D/f"p-{a}-{b}"
    done=stem.with_suffix(".log.gz")
    split=stem.with_suffix(".split")
    err=stem.with_suffix(".err")
    if done.exists():
        assert not split.exists() and err.stat().st_size==0
        accept(done,a,b)
        return
    if not split.exists():
        attempt=stem.with_suffix(".tmp.raw")
        report=stem.with_suffix(".tmp.err")
        try:
            with attempt.open("wb") as o,report.open("wb") as e:
                run(["nice","-n","5",str(BIN),str(a),str(b)],stdout=o,stderr=e,timeout=LIMIT,check=True)
        except TimeoutExpired:
            if report.stat().st_size==0 and b-a>FLOOR:
                attempt.unlink()
                report.unlink()
                mid=(a+b)//2
                pending=stem.with_suffix(".tmp.split")
                pending.write_text(f"{mid}\n")
                os.replace(pending,split)
                print("split",a,b,mid,flush=True)
            else:
                raise
        else:
            assert report.stat().st_size==0,report
            tmp=stem.with_suffix(".tmp.gz")
            with attempt.open("rb") as h,gzip.open(tmp,"wb",compresslevel=4) as z:
                shutil.copyfileobj(h,z)
            accept(tmp,a,b)
            os.replace(report,err)
            os.replace(tmp,done)
            attempt.unlink()
            print("completed",a,b,flush=True)
            return
    mid=int(split.read_text())
    assert mid==(a+b)//2 and a<mid<b
    shade(a,mid); shade(mid,b)

with (D/"drive.lock").open("a") as lock:
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    for i in range(BASE):
        a,b=N*i//BASE,N*(i+1)//BASE
        shade(a,b)
    print("all independent base ranges complete",flush=True)
