import hashlib
from pathlib import Path
import re
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv) == 7, "usage: runner cores exacttwo-count-final.txt exacttwo-block-bounds-final.txt frozen-four-dir fresh-outdir executable"
cores, manifest, blocks, frozen, out, exe = map(lambda p: Path(p).resolve(), sys.argv[1:])
sha = lambda b: hashlib.sha256(b).hexdigest()
assert sha(cores.read_bytes()) == "75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
source_rows = manifest.read_bytes()
assert sha(source_rows) == "12406375345515f6210c99e456839c01a25f9fd44cebd920e6c8c9c7c90676ca"
block_sheet = blocks.read_bytes()
assert sha(block_sheet) == "35ad683b34bb36a68f70ad6357353b37cad2192ed20265355b6a2e1cbd7bfa4b"
assert out != frozen and frozen.is_dir() and exe.is_file()
previous = {
    0: "da03ad245eb9c887166a28296bde850f6b4e51b7fd7a0be7fa31c7cdbaf5fd30",
    16: "9f474aefe915a50385fa0cef9ce923601c77d85450825a94c214b2456a7da165",
    32: "82eb46aa06169573107fd716fedade1ed5f05b0ef223c12a7beb8ec900de5bc7",
    48: "63c5b761cf8d3569e570b5b349b9eb09c67793fa9aa7af828d14245b8e574691",
}
shared = []
disjoint_count = disjoint_square = disjoint_post = disjoint_active = 0
all_rows = 0
for line in source_rows.splitlines(keepends=True):
    if not line.startswith(b"row "):
        continue
    r = tuple(map(int,line.split()[1:]))
    idx, ord, core, centers, q, overlap, sq, pe = r
    assert idx == all_rows and q == 2 and 0 <= pe <= sq <= 3003
    assert (overlap == 0 and sq <= 1716) or (overlap == 2 and sq == 3003)
    all_rows += 1
    if overlap == 2:
        shared.append((line,r))
    else:
        disjoint_count += 1; disjoint_square += sq
        disjoint_post += pe; disjoint_active += pe!=0
assert all_rows==192209 and len(shared)==40631
assert (disjoint_count,disjoint_square,disjoint_post,disjoint_active)==(151578,144984162,50602162,134700)
assert sum(r[6] for _,r in shared)==122014893 and sum(r[7] for _,r in shared)==32094242
assert sum(r[7]!=0 for _,r in shared)==36633

budgets = {}
next_start=0
for line in block_sheet.decode().splitlines():
    z = line.split()
    if not z or z[0] != "shared64": continue
    j, a, e, size, active, square, post = map(int,z[1:-1])
    assert j==len(budgets) and j<64 and j not in budgets
    assert a==next_start==j*len(shared)//64 and e==(j+1)*len(shared)//64
    fixture=shared[a:e]
    assert (size,active,square,post)==(len(fixture),sum(r[7]!=0 for _,r in fixture),
                                        sum(r[6] for _,r in fixture),sum(r[7] for _,r in fixture))
    assert sha(b"".join(line for line,_ in fixture))==z[-1]
    assert size<=635 and active<=611 and post<=702169
    budgets[j]=(a,e,size,active,square,post,z[-1])
    next_start=e
assert len(budgets)==64 and next_start==len(shared)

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
    assert len(lines)==size+11
    totals=[0,0,0]; active_direct=max_direct=0
    pre=fold=0xcbf29ce484222325
    for (_,r), outrow in zip(shared[a:e],lines[:size]):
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
    assert lines[-3]==f"block {j} shared ordinals {a} {e} rows {size} active {act} zero {size-act} geometry expansions 0 witnesses 0"
    assert lines[-2]==(f"post-square {sq} post-pentagon {post} old-hex {old} pure-hex {pure} direct obligations {direct}"
                       f" active direct {active_direct} max direct {max_direct}")
    can=[0]*5; marks=[[0]*3 for _ in range(5)]
    for k,line in enumerate(lines[size:size+3],2):
        p=line.split()
        assert p[:3]==["eligible","theta","spokes"] and int(p[3])==k and p[4]=="types"
        can[k]=int(p[5])
    assert sum(can)==size
    for k,line in enumerate(lines[size+3:size+8]):
        p=line.split()
        assert p[:3]==["marked","theta","spokes"] and int(p[3])==k
        assert p[4::2]==["direct","old","pure"]
        marks[k]=list(map(int,p[5::2]))
    assert tuple(map(sum,zip(*marks)))==(direct,old,pure)
    h,hi,dp,dp1,pf,mf,vf=TAIL.fullmatch(lines[-1]).groups()
    h,hi,dp,dp1=map(int,(h,hi,dp,dp1))
    assert h<=act and hi>=h and dp<=30_000_000 and dp1<=100_000
    assert pf==f"{pre:x}" and mf==f"{fold:x}"
    return (size,act,sq,post,old,pure,direct,active_direct,h,hi,dp),max_direct,pf,mf,vf,sha(data),can,marks

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(153600*1024,153600*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(30,30))

found={}
for j in sorted(previous):
    data=(frozen/f"shared64-{j}-hex-final.txt").read_bytes()
    assert sha(data)==previous[j]
    found[j]=receipt(j,data)

remainder=[j for j in range(64) if j not in previous]
assert len(remainder)==60 and set(remainder).isdisjoint(previous)
for j in remainder:
    assert j not in found
    a,e,_,_,_,_,d=budgets[j]
    prior=b"".join(line for line,_ in shared[a:e])
    assert sha(prior)==d
    pre=out/f"shared64-{j}-prehex.txt"
    with pre.open("xb") as f: f.write(prior)
    try:
        result=subprocess.run([str(exe),str(j),str(cores),str(pre)],check=True,
                              stdout=subprocess.PIPE,timeout=40,preexec_fn=limits)
    except (subprocess.TimeoutExpired, subprocess.CalledProcessError):
        print(f"Stopped at shard {j}; not a complete result",file=sys.stderr)
        raise
    accepted=receipt(j,result.stdout)
    with (out/f"shared64-{j}-hex-final.txt").open("xb") as f:
        f.write(result.stdout)
    found[j]=accepted
    if j%16==15: print(f"verified through shard {j}",file=sys.stderr)

assert sorted(found)==list(range(64))
assert sum(budgets[j][2] for j in remainder)==38092 and sum(budgets[j][5] for j in remainder)==30244633
tot=tuple(sum(r[0][i] for r in found.values()) for i in range(11))
assert tot==(40631,36633,122014893,32094242,26022801,1570536,4500905,31193,29364,51173,655890)
assert max(r[1] for r in found.values())==3003
assert max(r[0][6] for r in found.values())==146562 and max(r[0][7] for r in found.values())==539
assert sum(tot[4:7])==tot[3]
eligible=[sum(r[6][k] for r in found.values()) for k in range(5)]
marked=[[sum(r[7][k][i] for r in found.values()) for i in range(3)] for k in range(5)]
assert sum(eligible)==len(shared) and tuple(map(sum,zip(*marked)))==(tot[6],tot[4],tot[5])
assert eligible==[0,0,2386,18810,19435]
assert marked==[[299851,2589585,341982],[1413783,10030310,674349],[1878134,10113692,439902],
                [823478,3075991,108569],[85659,213223,5734]]
print("block first stop rows active post-square post-pentagon old-hex pure-hex direct active-direct hex-types hex-incidences symbolic-calls max-direct pre-fold manifest-fold verdict-fold receipt-sha256")
for j in sorted(found):
    vals, *tail = found[j][:6]
    print(j,*budgets[j][:2],*vals,*tail)
print("total",*tot,"maximum-direct",max(r[1] for r in found.values()))
print("raw cardinality, not scanned",len(shared)*54264)
print("types with no direct obligations",len(shared)-tot[7])
for k in range(2,5):
    print("total eligible theta spokes",k,"types",eligible[k])
for k in range(5):
    print("total marked theta spokes",k,"direct old pure",*marked[k])
print("disjoint outside this hex scope (counted separately)",disjoint_count,disjoint_active,disjoint_post)
print("64 intervals: 4 frozen receipts + 60 sequential shared count-only executions, 0 expansions and 0 witnesses")
