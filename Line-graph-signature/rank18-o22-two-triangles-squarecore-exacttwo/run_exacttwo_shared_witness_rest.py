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
assert sha(full)=="7f3637a04a5da2046b934f559acf3e428b53b5d2675b5ee38dae7e60086192fb"
assert out not in (fourcounts,restcounts,fourwitness) and exe.is_file()
PREVIOUS={
    0:"2df60caadba4f59062e3a0bda821274dbb9bbf2db4651402d47b7313bfc73568",
    16:"48b38469b0e3890ce012c546bcc7ce93b8745125a724352b6e6c569f4e95f4cf",
    32:"96b90933ae055473f363765a6dbccf9ed2f4eec33ed8c846b68b866163dfd51f",
    48:"3821f43484966ef5bbecc9084f19a132cdf7f954432547e4a3760bf46486ab41",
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
    assert j==len(bounds) and j<64 and j not in bounds
    assert a==next_start==j*40631//64 and e==(j+1)*40631//64 and n==e-a
    assert sum((old,pure,direct))==pe and active<=611 and pe<=702169 and direct<=146562
    assert sq==3003*n
    c=(fourcounts if j in PREVIOUS else restcounts)/f"shared64-{j}-hex-final.txt"
    data=c.read_bytes()
    assert sha(data)==q[-1]
    rows=[z.split() for z in data.decode().splitlines() if z.startswith("row ")]
    assert len(rows)==n and all(len(z)==11 for z in rows)
    vals=[tuple(map(int,z[1:-1])) for z in rows]
    live=[v[0] for v in vals if v[5]]
    assert (len(live),sum(v[4] for v in vals),sum(v[5] for v in vals),sum(v[6] for v in vals),
            sum(v[7] for v in vals),sum(v[8] for v in vals),sum(v[8]!=0 for v in vals))==(active,sq,pe,old,pure,direct,ad)
    assert all(v[4]==3003 and 0<=v[5]<=3003 and sum(v[6:])==v[5] for v in vals)
    assert all(x[0]<y[0] and x[1]<y[1] and x[2]<=y[2] for x,y in zip(vals,vals[1:]))
    if j: assert bounds[j-1][12]<vals[0][0] # original exact-two row IDs cannot overlap either
    bounds[j]=(a,e,n,active,sq,pe,old,pure,direct,ad,live,c,vals[-1][0],q[-2])
    next_start=e
assert len(bounds)==64 and next_start==40631
assert sum(x[3] for x in bounds.values())==36633
assert sum(x[5] for x in bounds.values())==32094242 and sum(x[8] for x in bounds.values())==4500905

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
    data=(fourwitness/f"shared64-{j}-witness-final.txt").read_bytes()
    assert sha(data)==d and j not in found
    found[j]=receipt(j,data)
remainder=[j for j in range(64) if j not in PREVIOUS]
assert len(remainder)==60 and set(remainder).isdisjoint(PREVIOUS)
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
    with (out/f"shared64-{j}-witness-final.txt").open("xb") as f:
        f.write(response.stdout)
    found[j]=r
    if j%8==7: print(f"verified through shared block {j}",file=sys.stderr)

assert sorted(found)==list(range(64))
assert sum(bounds[j][2] for j in remainder)==38092
assert sum(bounds[j][5] for j in remainder)==30244633 and sum(bounds[j][8] for j in remainder)==4244693
allc=tuple(sum(r[0][k] for r in found.values()) for k in range(13))
assert allc==(40631,36633,122014893,32094242,26022801,1570536,4500905,32257,4501144,120329175,0,0,6945792)
assert allc[-1]==64*2*54264 and sum(r[9] for r in bounds.values())==31193
print("block first stop rows expansions post-square post-pentagon old-hex pure-hex witnessed DSU greedy-trials greedy-steps fallback exact-nodes raw-audit witness-fold row-fold verdict-fold receipt-sha256")
for j in sorted(found):
    vals,*digests=found[j]
    print(j,*bounds[j][:2],*vals,*digests)
print("total",*allc)
print("partition 64 shared-edge blocks; 4 immutable witness receipts plus 60 sequential executions; no disjoint witnesses")
