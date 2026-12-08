import hashlib
from pathlib import Path
import re
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv)==8, (
    "usage: runner cores complete-count-aggregate frozen-four-counts remaining-counts "
    "frozen-four-witnesses fresh-outdir executable"
)
cores, aggregate, fourcounts, restcounts, fourwitness, out, exe = map(lambda x: Path(x).resolve(),sys.argv[1:])
sha=lambda b: hashlib.sha256(b).hexdigest()
assert sha(cores.read_bytes())=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
full=aggregate.read_bytes()
assert sha(full)=="3c735729f616ce466ecdc2a9ca729db18916daffe64da0c32438c4542b40c93d"
assert out not in (fourcounts,restcounts,fourwitness) and exe.is_file()
PREVIOUS={
    0:"e635f1e1bf7e592e9fc57e94b3efb7f32347e9bc8165005360a60aed5d31fd05",
    8:"d6795c9b80da905555dc2bf5f52f3fb6dea5770afd5667b48b338e34421d4a56",
    16:"d6b6234a22e8be4afb1246755c05e618554ba18de2d561ce1a9f23fe6d9beae1",
    24:"5961a955b96751406bf4d00cb2039cfd62f02b934bf4a675c2016c816f66f8c0",
}
BLOCK=re.compile(r"block (\d+) ordinals (\d+) (\d+) rows (\d+) zero rows (\d+) actual expansions (\d+)")
COUNT=re.compile(r"post-square (\d+) post-pentagon (\d+) literal geometric masks (\d+) old-hex (\d+) pure-hex (\d+) direct (\d+) direct active (\d+)")
RESULT=re.compile(r"witnessed (\d+) DSU (\d+) greedy trials (\d+) greedy steps (\d+) fallback (\d+) exact nodes (\d+) witness digest ([0-9a-f]+)")
FOLD=re.compile(r"literal raw (\d+) DP calls (\d+) row digest ([0-9a-f]+) verdict digest ([0-9a-f]+)")
AUDIT=re.compile(r"literal type (\d+) active index (\d+) raw (\d+)")

bounds={}
next_start=0
for line in full.decode().splitlines():
    q=line.split()
    if not(q[0].isdigit() and q[1].isdigit()):continue
    j,a,e,n,active,sq,pe,old,pure,direct,ad=map(int,q[:11])
    assert j==len(bounds) and j<32 and j not in bounds
    assert a==next_start==j*4661//32 and e==(j+1)*4661//32 and n==e-a and n<=146
    assert sum((old,pure,direct))==pe and active<=137 and pe<=151612 and direct<=2890
    assert sq==11011*n
    c=(fourcounts if j in PREVIOUS else restcounts)/f"opposite32-{j}-hex-final.txt"
    data=c.read_bytes()
    assert sha(data)==q[-1]
    rows=[z.split() for z in data.decode().splitlines() if z.startswith("row ")]
    assert len(rows)==n and all(len(z)==11 for z in rows)
    vals=[tuple(map(int,z[1:-1])) for z in rows]
    live=[v[0] for v in vals if v[5]]
    assert (len(live),sum(v[4] for v in vals),sum(v[5] for v in vals),sum(v[6] for v in vals),
            sum(v[7] for v in vals),sum(v[8] for v in vals),sum(v[8]!=0 for v in vals))==(active,sq,pe,old,pure,direct,ad)
    assert all(0<=v[5]<=v[4]==11011 and 0<=v[8]<=424 and sum(v[6:])==v[5] for v in vals)
    assert all(x[0]<y[0] and x[1]<y[1] and x[2]<=y[2] for x,y in zip(vals,vals[1:]))
    if j: assert bounds[j-1][12]<vals[0][0] # original exact-two row IDs cannot overlap either
    bounds[j]=(a,e,n,active,sq,pe,old,pure,direct,ad,live,c,vals[-1][0],q[-2])
    next_start=e
assert len(bounds)==32 and next_start==4661
assert sum(x[3] for x in bounds.values())==3878
assert sum(x[5] for x in bounds.values())==2909141 and sum(x[8] for x in bounds.values())==43485

out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()),"choose an unused output directory"


def receipt(j,data):
    a,e,n,act,sq,pe,old,pure,direct,ad,live,_,_,verdict=bounds[j]
    lines=data.decode().splitlines()
    assert len(lines)==6
    for i in range(2):
        k=i*act//2
        assert tuple(map(int,AUDIT.fullmatch(lines[i]).groups()))==(live[k],k,54264)
    assert tuple(map(int,BLOCK.fullmatch(lines[2]).groups()))==(j,a,e,n,n-act,act)
    assert tuple(map(int,COUNT.fullmatch(lines[3]).groups()))==(sq,pe,pe,old,pure,direct,ad)
    rec=RESULT.fullmatch(lines[4]).groups()
    checked,dsu,tries,steps,fallback,nodes=map(int,rec[:6])
    assert checked==direct and dsu>=ad and tries>=checked and steps>=8*checked
    assert nodes<=2_000_000 and bool(fallback)==bool(nodes)
    end=FOLD.fullmatch(lines[5]).groups()
    raw,dp=map(int,end[:2])
    assert raw==108528 and dp<=4_000_000 and end[3]==verdict
    return (n,act,sq,pe,old,pure,direct,dsu,tries,steps,fallback,nodes,raw),rec[-1],end[2],end[3],sha(data)


def limits():
    resource.setrlimit(resource.RLIMIT_AS,(184320*1024,184320*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))


found={}
for j,d in sorted(PREVIOUS.items()):
    data=(fourwitness/f"opposite32-{j}-witness-final.txt").read_bytes()
    assert sha(data)==d and j not in found
    found[j]=receipt(j,data)
remainder=[j for j in range(32) if j not in PREVIOUS]
assert len(remainder)==28 and set(remainder).isdisjoint(PREVIOUS)
for j in remainder:
    assert j not in found
    src=bounds[j][11]
    try:
        response=subprocess.run([str(exe),str(j),str(cores),str(src)], stdout=subprocess.PIPE,
                                check=True, timeout=50, preexec_fn=limits)
    except (subprocess.TimeoutExpired,subprocess.CalledProcessError):
        print(f"Stopped at block {j}; no completion claim",file=sys.stderr)
        raise
    r=receipt(j,response.stdout)
    with (out/f"opposite32-{j}-witness-final.txt").open("xb") as f:
        f.write(response.stdout)
    found[j]=r
    if j%8==7: print(f"verified through opposite block {j}",file=sys.stderr)

assert sorted(found)==list(range(32))
assert sum(bounds[j][2] for j in remainder)==4079
assert sum(bounds[j][5] for j in remainder)==2518464 and sum(bounds[j][8] for j in remainder)==37008
allc=tuple(sum(r[0][k] for r in found.values()) for k in range(13))
assert allc==(4661,3878,51322271,2909141,2832371,33285,43485,2145,43486,1112747,0,0,3472896)
assert allc[-1]==32*2*54264 and sum(r[9] for r in bounds.values())==2145
print("block first stop rows expansions post-square post-pentagon old-hex pure-hex witnessed DSU greedy-trials greedy-steps fallback exact-nodes raw-audit witness-fold row-fold verdict-fold receipt-sha256")
for j in sorted(found):
    vals,*digests=found[j]
    print(j,*bounds[j][:2],*vals,*digests)
print("total",*allc)
print("partition 32 opposite-center k1 blocks; 4 immutable witness receipts plus 28 sequential executions; no one-center or k2")
