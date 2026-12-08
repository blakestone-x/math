import hashlib
from pathlib import Path
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv)==5, "usage: runner cores exactone-k1-opposite-selector-final.txt fresh-outdir executable"
cores,selector,out,exe=(Path(x).resolve() for x in sys.argv[1:])
def sha(x):return hashlib.sha256(x).hexdigest()
assert sha(cores.read_bytes())=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
raw=selector.read_bytes()
assert sha(raw)=="54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66"
wanted=(0,8,16,24)
expected={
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
    budget[j]=(a,e,n,act,sq,pe,mx,z[-1])
    next_start=e
assert next_start==4661 and len(budget)==32
assert exe.is_file()
out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()),"choose fresh empty folder"

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(184320*1024,184320*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))

totals=[]; seen=set()
print("block first stop rows active post-square post-pentagon old-hex pure-hex direct active-direct max-direct receipt-sha256")
for j in wanted:
    a,e,n,act,sq,pe,mx,d=budget[j]
    assert j not in seen and n<=146 and act<=128 and pe<=115667 and mx<=11011
    sub=rows[a:e]; before=b"".join(l for l,_ in sub)
    assert sha(before)==d
    src=out/f"opposite32-{j}-prehex.txt"
    with src.open("xb") as f:f.write(before)
    r=subprocess.run([str(exe),str(j),str(cores),str(src)],stdout=subprocess.PIPE,timeout=50,check=True,preexec_fn=limits)
    assert sha(r.stdout)==expected[j]
    lines=r.stdout.decode().splitlines()
    assert len(lines)==n+5
    old=pure=direct=active=md=0
    for (_,v),ln in zip(sub,lines[:n]):
        z=ln.split()
        assert len(z)==11 and z[0]=="row"
        x=tuple(map(int,z[1:-1]))
        assert x[:6]==(v[0],v[1],v[2],v[3],v[6],v[7]) and sum(x[6:])==v[7]
        assert min(x[6:])>=0
        old+=x[6]; pure+=x[7]; direct+=x[8]; active+=x[8]!=0; md=max(md,x[8])
    assert lines[n]=="geometry 1 centers 0 post-pentagon 0 old 0 pure 0 direct 0"
    assert lines[n+1]==f"geometry 2 centers {n} post-pentagon {pe} old {old} pure {pure} direct {direct}"
    assert lines[-3]==f"block {j} opposite ordinals {a} {e} rows {n} active {act} zero {n-act} geometry expansions 0 witnesses 0"
    assert lines[-2]==(f"post-square {sq} post-pentagon {pe} old-hex {old} pure-hex {pure} direct obligations {direct}"
                       f" active direct {active} max direct {md}")
    with (out/f"opposite32-{j}-hex-final.txt").open("xb") as f:f.write(r.stdout)
    data=(n,act,sq,pe,old,pure,direct,active);totals.append(data);seen.add(j)
    print(j,a,e,*data,md,sha(r.stdout))
agg=tuple(map(sum,zip(*totals)))
assert seen==set(wanted) and agg==(582,466,6408402,390677,380139,4061,6477,287)
print("covered",*agg)
print("untested opposite-center types",4661-agg[0],3878-agg[1],2909141-agg[3])
print("other k1 scope excluded",116216,110480,190408657)
print("no actual expansions, witnesses or k2")
