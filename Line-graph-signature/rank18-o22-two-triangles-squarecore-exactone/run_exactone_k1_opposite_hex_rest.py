import hashlib
from pathlib import Path
import re
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv)==6, "usage: runner cores exactone-k1-opposite-selector-final.txt frozen-four-dir fresh-outdir executable"
cores,selector,frozen,out,exe=map(lambda x:Path(x).resolve(),sys.argv[1:])
def sha(x):return hashlib.sha256(x).hexdigest()
assert sha(cores.read_bytes())=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
raw=selector.read_bytes()
assert sha(raw)=="54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66"
FROZEN={
    0:"caae3e92b248f9ab4d4253d9014be825b24e327450daba6d2d0d18c6a0f95c02",
    8:"71c700be4b2cd52ef3a8baaf5f01ad9e48a5db2d12759e76c800cd6752e29ce5",
    16:"71faa747e2db78201aa7496a3360ae61b3b2efc246a407108bccac8df2d33bf0",
    24:"a02b2cb80af2a04ea2759ac06e12c56d99047083ff7f6213fba594f347134960",
}
rows=[]
for line in raw.splitlines(keepends=True):
    if not line.startswith(b"row "):continue
    r=tuple(map(int,line.split()[1:]))
    assert r[4]==1 and r[5]==1 and r[6]==11011 and 0<=r[7]<=11011
    rows.append((line,r))
assert len(rows)==4661 and sum(r[7] for _,r in rows)==2909141 and sum(r[7]>0 for _,r in rows)==3878
assert sha(b"".join(line for line,_ in rows))=="c1612f4da20d0cdd9e869ae33e7f935fb539b5a72efef59bd96558e336322277"
budget={}; next_start=0
for ln in raw.decode().splitlines():
    z=ln.split()
    if z[0]!="opposite32":continue
    j,a,e,n,act,sq,pe,mx=map(int,z[1:-1])
    assert j==len(budget) and a==next_start==j*4661//32 and e==(j+1)*4661//32
    sub=rows[a:e]
    assert (n,act,sq,pe,mx)==(len(sub),sum(r[7]>0 for _,r in sub),sum(r[6] for _,r in sub),
                      sum(r[7] for _,r in sub),max(r[7] for _,r in sub))
    assert sha(b"".join(l for l,_ in sub))==z[-1]
    assert n<=146 and act<=137 and pe<=151612 and mx<=11011
    budget[j]=(a,e,n,act,sq,pe,mx,z[-1])
    next_start=e
assert next_start==4661 and len(budget)==32
assert exe.is_file() and out!=frozen and frozen.is_dir()
out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()),"choose fresh empty folder"

TAIL=re.compile(r"clean hex active (\d+) clean incidence (\d+) symbolic calls (\d+) max calls/type (\d+) pre-fold ([0-9a-f]+) manifest-fold ([0-9a-f]+) verdict-fold ([0-9a-f]+)")

def fnv(a,seq):
    for x in seq:
        for _ in range(8):
            a=((a^(x&255))*0x100000001b3)&((1<<64)-1)
            x>>=8
    return a

def check(j,data):
    a,e,n,act,sq,pe,mx,d=budget[j]
    sub=rows[a:e]
    lines=data.decode().splitlines()
    assert len(lines)==n+5
    old=pure=direct=active=md=0
    pref=man=0xcbf29ce484222325
    for (_,v),line in zip(sub,lines[:n]):
        z=line.split()
        assert len(z)==11 and z[0]=="row"
        x=tuple(map(int,z[1:-1]));f=int(z[-1],16)
        assert x[:6]==(v[0],v[1],v[2],v[3],v[6],v[7]) and sum(x[6:])==v[7]
        assert min(x[6:])>=0
        if not v[7]:assert f==0xcbf29ce484222325
        old+=x[6];pure+=x[7];direct+=x[8];active+=x[8]!=0;md=max(md,x[8])
        pref=fnv(pref,v);man=fnv(man,(*x,f))
    assert lines[n]=="geometry 1 centers 0 post-pentagon 0 old 0 pure 0 direct 0"
    assert lines[n+1]==f"geometry 2 centers {n} post-pentagon {pe} old {old} pure {pure} direct {direct}"
    assert lines[-3]==f"block {j} opposite ordinals {a} {e} rows {n} active {act} zero {n-act} geometry expansions 0 witnesses 0"
    assert lines[-2]==(f"post-square {sq} post-pentagon {pe} old-hex {old} pure-hex {pure} direct obligations {direct}"
                       f" active direct {active} max direct {md}")
    h,hi,dp,dp1,pf,mf,vf=TAIL.fullmatch(lines[-1]).groups()
    h,hi,dp,dp1=map(int,(h,hi,dp,dp1))
    assert h<=act and hi>=h and dp<=1_000_000 and dp1<=100_000
    assert pf==f"{pref:x}" and mf==f"{man:x}"
    return (n,act,sq,pe,old,pure,direct,active,h,hi,dp),md,pf,mf,vf,sha(data)

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(184320*1024,184320*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))

verified={}
for j,sha_expected in FROZEN.items():
    data=(frozen/f"opposite32-{j}-hex-final.txt").read_bytes()
    assert sha(data)==sha_expected and j not in verified
    verified[j]=check(j,data)
todo=[j for j in range(32) if j not in FROZEN]
assert len(todo)==28 and set(todo).isdisjoint(FROZEN)
for j in todo:
    assert j not in verified
    a,e,n,act,sq,pe,mx,d=budget[j]
    data=b"".join(l for l,_ in rows[a:e]);assert sha(data)==d
    path=out/f"opposite32-{j}-prehex.txt"
    with path.open("xb") as f:f.write(data)
    try:
        rs=subprocess.run([str(exe),str(j),str(cores),str(path)],stdout=subprocess.PIPE,timeout=50,check=True,preexec_fn=limits)
    except (subprocess.TimeoutExpired,subprocess.CalledProcessError):
        print(f"Stopped at block {j}; not a complete partition",file=sys.stderr);raise
    v=check(j,rs.stdout)
    with (out/f"opposite32-{j}-hex-final.txt").open("xb") as f:f.write(rs.stdout)
    verified[j]=v
assert sorted(verified)==list(range(32))
assert sum(budget[j][2] for j in todo)==4079 and sum(budget[j][5] for j in todo)==2518464
total=tuple(sum(r[0][i] for r in verified.values()) for i in range(11))
assert total==(4661,3878,51322271,2909141,2832371,33285,43485,2145,3450,7903,267010)
assert sum(total[4:7])==total[3] and max(r[1] for r in verified.values())==424
assert max(r[0][6] for r in verified.values())==2890 and max(r[0][7] for r in verified.values())==81
print("block first stop rows active post-square post-pentagon old-hex pure-hex direct active-direct hex-types hex-incidences symbolic-calls max-direct pre-fold manifest-fold verdict-fold receipt-sha256")
for j in range(32):
    stats,*other=verified[j]
    print(j,*budget[j][:2],*stats,*other)
print("total",*total,"maximum-direct",max(r[1] for r in verified.values()))
print("raw cardinality, not scanned",4661*54264)
print("types with no direct obligations",4661-total[7])
print("other k1 outside scope",116216,110480,190408657)
print("32 intervals: 4 frozen receipts + 28 sequential opposite-center count-only executions, 0 expansions and 0 witnesses")
