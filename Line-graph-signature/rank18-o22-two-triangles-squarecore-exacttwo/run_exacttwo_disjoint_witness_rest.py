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
assert sha(full)=="061d2f74bbced6112a1b810a9086ad2fc2a28d30a6040bdf45a2451d2d9d44e8"
assert out not in (fourcounts,restcounts,fourwitness) and exe.is_file()
PREVIOUS={
    0:"d27e264d93dcbd5d7469c842c3c093398aea6420d700b2a0f3810271106dc9d3",
    32:"8ad783d9536d63524737b275d811ae9c66954479e99d620099141bc5df52e246",
    64:"5b77598b56a5502b06743ef35dbc6efe1ba081bae9227d49fad270e273966c8b",
    96:"d760bae882dbbddc77c175e712d4266528d1d70ab04c1347ea9ed78c8fef75ea",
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
    assert j==len(bounds) and j<128 and j not in bounds
    assert a==next_start==j*151578//128 and e==(j+1)*151578//128 and n==e-a
    assert sum((old,pure,direct))==pe and active<=1132 and pe<=560606 and direct<=174401
    assert sq<=1716*n
    c=(fourcounts if j in PREVIOUS else restcounts)/f"disjoint128-{j}-hex-final.txt"
    data=c.read_bytes()
    assert sha(data)==q[-1]
    rows=[z.split() for z in data.decode().splitlines() if z.startswith("row ")]
    assert len(rows)==n and all(len(z)==11 for z in rows)
    vals=[tuple(map(int,z[1:-1])) for z in rows]
    live=[v[0] for v in vals if v[5]]
    assert (len(live),sum(v[4] for v in vals),sum(v[5] for v in vals),sum(v[6] for v in vals),
            sum(v[7] for v in vals),sum(v[8] for v in vals),sum(v[8]!=0 for v in vals))==(active,sq,pe,old,pure,direct,ad)
    assert all(0<=v[5]<=v[4]<=1716 and 0<=v[8]<=1176 and sum(v[6:])==v[5] for v in vals)
    assert all(x[0]<y[0] and x[1]<y[1] and x[2]<=y[2] for x,y in zip(vals,vals[1:]))
    if j: assert bounds[j-1][12]<vals[0][0] # original exact-two row IDs cannot overlap either
    bounds[j]=(a,e,n,active,sq,pe,old,pure,direct,ad,live,c,vals[-1][0],q[-2])
    next_start=e
assert len(bounds)==128 and next_start==151578
assert sum(x[3] for x in bounds.values())==134700
assert sum(x[5] for x in bounds.values())==50602162 and sum(x[8] for x in bounds.values())==12843156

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
    resource.setrlimit(resource.RLIMIT_AS,(158720*1024,158720*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(60,60))


found={}
for j,d in sorted(PREVIOUS.items()):
    data=(fourwitness/f"disjoint128-{j}-witness-final.txt").read_bytes()
    assert sha(data)==d and j not in found
    found[j]=receipt(j,data)
remainder=[j for j in range(128) if j not in PREVIOUS]
assert len(remainder)==124 and set(remainder).isdisjoint(PREVIOUS)
for j in remainder:
    assert j not in found
    src=bounds[j][11]
    try:
        response=subprocess.run([str(exe),str(j),str(cores),str(src)], stdout=subprocess.PIPE,
                                check=True, timeout=70, preexec_fn=limits)
    except (subprocess.TimeoutExpired,subprocess.CalledProcessError):
        print(f"Stopped at block {j}; no completion claim",file=sys.stderr)
        raise
    r=receipt(j,response.stdout)
    with (out/f"disjoint128-{j}-witness-final.txt").open("xb") as f:
        f.write(response.stdout)
    found[j]=r
    if j%8==7: print(f"verified through disjoint block {j}",file=sys.stderr)

assert sorted(found)==list(range(128))
assert sum(bounds[j][2] for j in remainder)==146842
assert sum(bounds[j][5] for j in remainder)==49348085 and sum(bounds[j][8] for j in remainder)==12469299
allc=tuple(sum(r[0][k] for r in found.values()) for k in range(13))
assert allc[:7]==(151578,134700,144984162,50602162,34574455,3184551,12843156)
assert allc[-1]==128*2*54264 and sum(r[9] for r in bounds.values())==114965
print("block first stop rows expansions post-square post-pentagon old-hex pure-hex witnessed DSU greedy-trials greedy-steps fallback exact-nodes raw-audit witness-fold row-fold verdict-fold receipt-sha256")
for j in sorted(found):
    vals,*digests=found[j]
    print(j,*bounds[j][:2],*vals,*digests)
print("total",*allc)
print("partition 128 disjoint-square blocks; 4 immutable witness receipts plus 124 sequential executions; no other strata")
