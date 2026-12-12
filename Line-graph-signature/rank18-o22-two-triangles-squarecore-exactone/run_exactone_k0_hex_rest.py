import hashlib
from pathlib import Path
import re
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv) == 7, "usage: runner cores exactone-count-final.txt exactone-k0-block-bounds-final.txt frozen-four-dir fresh-outdir executable"
cores, manifest, blocks, frozen, out, exe = map(lambda p: Path(p).resolve(), sys.argv[1:])
sha = lambda b: hashlib.sha256(b).hexdigest()
assert sha(cores.read_bytes()) == "75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
source_rows = manifest.read_bytes()
assert sha(source_rows) == "7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
block_sheet = blocks.read_bytes()
assert sha(block_sheet) == "3ec3205b62f2f09a4cafddad2dd137c1cb0e20626e2750ceb1704a6522671bfe"
assert out != frozen and frozen.is_dir() and exe.is_file()
previous = {
    0:"00137064aae1e35da6c768765f376e8bb95b55c7065cf90f484f8e5133db8bfa",
    8:"325d8e4f67c013004e910886d189a6c3610c38414735f2da7e41fd0e77beb330",
    16:"53a07fa97e4c148db056d1e0ce3fca09fff213bc95c4f42a5e96850a8effbea0",
    24:"849db793fe4993303edae01ccb5bd964a9161fa7453342162f8993aa92719a08",
}
rows=[]
types=[0,0,0]; allpost=[0,0,0]; activeByClass=[0,0,0]; prev=-1
for line in source_rows.splitlines(keepends=True):
    if not line.startswith(b"row "):continue
    v=tuple(map(int,line.split()[1:]))
    idx,_,_,_,q,k,sq,pe=v
    assert idx==prev+1 and q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
    prev=idx;types[k]+=1;allpost[k]+=pe;activeByClass[k]+=pe!=0
    if k==0:rows.append((line,v))
assert types==[8412,120877,141607] and activeByClass==[6921,114358,138574]
assert allpost==[4865372,193317798,340969631]
assert sum(r[6] for _,r in rows)==104106912
budgets = {}
next_start=0
for line in block_sheet.decode().splitlines():
    z = line.split()
    if not z or z[0] != "k0-32": continue
    j, a, e, size, active, square, post, ceiling = map(int,z[1:-1])
    assert j==len(budgets) and j<32 and j not in budgets
    assert a==next_start==j*len(rows)//32 and e==(j+1)*len(rows)//32
    fixture=rows[a:e]
    assert (size,active,square,post)==(len(fixture),sum(r[7]!=0 for _,r in fixture),
                                        sum(r[6] for _,r in fixture),sum(r[7] for _,r in fixture))
    assert sha(b"".join(line for line,_ in fixture))==z[-1]
    assert size<=263 and active<=231 and post<=257602 and ceiling==max(r[7] for _,r in fixture)<=12376
    budgets[j]=(a,e,size,active,square,post,z[-1])
    next_start=e
assert len(budgets)==32 and next_start==len(rows)

out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()), "choose an unused empty output directory"
TAIL=re.compile(r"clean hex active (\d+) clean incidence (\d+) symbolic calls (\d+) max calls/type (\d+) pre-fold ([0-9a-f]+) manifest-fold ([0-9a-f]+) verdict-fold ([0-9a-f]+)")


def fnv(old, nums):
    for n in nums:
        for _ in range(8):
            old = ((old ^ (n & 255)) * 0x100000001b3) & ((1<<64)-1)
            n >>= 8
    return old


def receipt(j,data):
    a,e,size,act,sq,post,_=budgets[j]
    lines=data.decode().splitlines()
    assert len(lines)==size+3
    totals=[0,0,0]; active_direct=max_direct=0
    pre=fold=0xcbf29ce484222325
    for (_,r), outrow in zip(rows[a:e],lines[:size]):
        q=outrow.split()
        assert len(q)==11 and q[0]=="row"
        x=tuple(map(int,q[1:-1]))
        d=int(q[-1],16)
        assert 0<=d<1<<64
        assert x[:6]==(r[0],r[1],r[2],r[3],r[6],r[7])
        assert min(x[6:9])>=0 and sum(x[6:9])==r[7]
        if r[7]==0: assert d==0xcbf29ce484222325
        for k in range(3): totals[k]+=x[6+k]
        active_direct+=x[8]!=0
        max_direct=max(max_direct,x[8])
        pre=fnv(pre,r)
        fold=fnv(fold,(*x,d))
    old,pure,direct=totals
    assert old+pure+direct==post
    assert lines[-3]==f"block {j} k0 ordinals {a} {e} rows {size} active {act} zero {size-act} geometry expansions 0 witnesses 0"
    assert lines[-2]==(f"post-square {sq} post-pentagon {post} old-hex {old} pure-hex {pure} direct obligations {direct}"
                       f" active direct {active_direct} max direct {max_direct}")
    h,hi,dp,dp1,pf,mf,vf=TAIL.fullmatch(lines[-1]).groups()
    h,hi,dp,dp1=map(int,(h,hi,dp,dp1))
    assert h<=act and hi>=h and dp<=60_000_000 and dp1<=100_000
    assert pf==f"{pre:x}" and mf==f"{fold:x}"
    return (size,act,sq,post,old,pure,direct,active_direct,h,hi,dp),max_direct,pf,mf,vf,sha(data)

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(184320*1024,184320*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))

found={}
for j in sorted(previous):
    data=(frozen/f"k0-32-{j}-hex-final.txt").read_bytes()
    assert sha(data)==previous[j]
    found[j]=receipt(j,data)

remainder=[j for j in range(32) if j not in previous]
assert len(remainder)==28 and set(remainder).isdisjoint(previous)
for j in remainder:
    assert j not in found
    a,e,_,_,_,_,d=budgets[j]
    prior=b"".join(line for line,_ in rows[a:e])
    assert sha(prior)==d
    pre=out/f"k0-32-{j}-prehex.txt"
    with pre.open("xb") as f: f.write(prior)
    try:
        result=subprocess.run([str(exe),str(j),str(cores),str(pre)],check=True,
                              stdout=subprocess.PIPE,timeout=50,preexec_fn=limits)
    except (subprocess.TimeoutExpired, subprocess.CalledProcessError):
        print(f"Stopped at shard {j}; not a complete result",file=sys.stderr)
        raise
    accepted=receipt(j,result.stdout)
    with (out/f"k0-32-{j}-hex-final.txt").open("xb") as f:
        f.write(result.stdout)
    found[j]=accepted
    if j%16==15: print(f"verified through shard {j}",file=sys.stderr)

assert sorted(found)==list(range(32))
assert sum(budgets[j][2] for j in remainder)==7364 and sum(budgets[j][5] for j in remainder)==4282183
tot=tuple(sum(r[0][i] for r in found.values()) for i in range(11))
assert tot==(8412,6921,104106912,4865372,4773708,34380,57284,4704,6454,17384,395800)
assert sum(tot[4:7])==tot[3] and max(r[1] for r in found.values())==487
print("block first stop rows active post-square post-pentagon old-hex pure-hex direct active-direct hex-types hex-incidences symbolic-calls max-direct pre-fold manifest-fold verdict-fold receipt-sha256")
for j in sorted(found):
    vals, *rest = found[j]
    print(j,*budgets[j][:2],*vals,*rest)
print("total",*tot,"maximum-direct",max(r[1] for r in found.values()))
print("raw cardinality, not scanned",len(rows)*54264)
print("types with no direct obligations",len(rows)-tot[7])
print("k=1 outside hex scope",types[1],activeByClass[1],allpost[1])
print("k=2 outside hex scope",types[2],activeByClass[2],allpost[2])
print("32 intervals: 4 frozen receipts + 28 sequential k=0 count-only executions, 0 expansions and 0 witnesses")
