import hashlib
from pathlib import Path
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv)==6, "usage: runner cores exactone-count-final.txt exactone-k0-block-bounds-final.txt fresh-outdir executable"
cores,manifest,blocks,out,exe=map(lambda x:Path(x).resolve(),sys.argv[1:])
def sha(x):return hashlib.sha256(x).hexdigest()
assert sha(cores.read_bytes())=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
m=manifest.read_bytes()
assert sha(m)=="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
raw=blocks.read_bytes()
assert sha(raw)=="3ec3205b62f2f09a4cafddad2dd137c1cb0e20626e2750ceb1704a6522671bfe"
wanted=(0,8,16,24)
expected={
    0:"00137064aae1e35da6c768765f376e8bb95b55c7065cf90f484f8e5133db8bfa",
    8:"325d8e4f67c013004e910886d189a6c3610c38414735f2da7e41fd0e77beb330",
    16:"53a07fa97e4c148db056d1e0ce3fca09fff213bc95c4f42a5e96850a8effbea0",
    24:"849db793fe4993303edae01ccb5bd964a9161fa7453342162f8993aa92719a08",
}
rows=[]; types=[0,0,0]; allpost=[0,0,0]; active=[0,0,0]; prev=-1
for line in m.splitlines(keepends=True):
    if not line.startswith(b"row "):continue
    v=tuple(map(int,line.split()[1:]))
    idx,_,_,_,q,k,sq,pe=v
    assert idx==prev+1 and q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
    prev=idx;types[k]+=1;allpost[k]+=pe;active[k]+=pe!=0
    if k==0:rows.append((line,v))
assert types==[8412,120877,141607] and active==[6921,114358,138574]
assert allpost==[4865372,193317798,340969631]
budget={}; prefix=0
for ln in raw.decode().splitlines():
    z=ln.split()
    if z[0]!="k0-32":continue
    j,a,e,n,act,sq,pe,mx=map(int,z[1:-1])
    assert j==len(budget) and a==prefix==j*len(rows)//32 and e==(j+1)*len(rows)//32
    sub=rows[a:e]
    assert (n,act,sq,pe,mx)==(len(sub),sum(v[7]!=0 for _,v in sub),sum(v[6] for _,v in sub),
                             sum(v[7] for _,v in sub),max(v[7] for _,v in sub))
    data=b"".join(line for line,_ in sub)
    assert sha(data)==z[-1] and n<=263 and act<=231 and pe<=257602 and mx<=12376
    budget[j]=(a,e,n,act,sq,pe,mx,sub,z[-1])
    prefix=e
assert prefix==len(rows) and len(budget)==32
assert all(budget[a][1]<=budget[b][0] for a,b in zip(wanted,wanted[1:]))
out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()),"choose an empty output folder for these four allowed receipts"
def limits():
    resource.setrlimit(resource.RLIMIT_AS,(184320*1024,184320*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
totals=[];checked=set()
print("block first stop rows active post-square post-pentagon old-hex pure-hex direct active-direct max-direct receipt-sha256")
for j in wanted:
    assert j not in checked
    a,e,n,act,sq,pe,mx,sub,d=budget[j]
    data=b"".join(line for line,_ in sub)
    assert sha(data)==d and n<=262 and act<=219 and pe<=187333
    src=out/f"k0-32-{j}-prehex.txt"
    with src.open("xb") as f:f.write(data)
    result=subprocess.run([str(exe),str(j),str(cores),str(src)],check=True,stdout=subprocess.PIPE,
                            timeout=50,preexec_fn=limits)
    data=result.stdout
    assert sha(data)==expected[j]
    txt=data.decode().splitlines()
    assert len(txt)==n+3
    outcomes=[0,0,0]; live=0; mdir=0
    for (_,r),line in zip(sub,txt[:n]):
        z=line.split()
        assert len(z)==11 and z[0]=="row"
        y=tuple(map(int,z[1:-1]))
        assert y[:6]==(r[0],r[1],r[2],r[3],r[6],r[7]) and sum(y[6:])==r[7]
        assert min(y[6:])>=0
        for k in range(3):outcomes[k]+=y[6+k]
        live+=y[8]!=0;mdir=max(mdir,y[8])
    old,pure,d=outcomes
    assert txt[-3]==f"block {j} k0 ordinals {a} {e} rows {n} active {act} zero {n-act} geometry expansions 0 witnesses 0"
    assert txt[-2]==(f"post-square {sq} post-pentagon {pe} old-hex {old} pure-hex {pure} direct obligations {d}"
                       f" active direct {live} max direct {mdir}")
    with (out/f"k0-32-{j}-hex-final.txt").open("xb") as f:f.write(data)
    vals=(n,act,sq,pe,old,pure,d,live); totals.append(vals);checked.add(j)
    print(j,a,e,*vals,mdir,sha(data))
agg=tuple(map(sum,zip(*totals)))
assert checked==set(wanted) and agg==(1048,861,12970048,583189,572932,3885,6372,568)
print("covered",*agg)
print("uncounted k=0",types[0]-agg[0],active[0]-agg[1],allpost[0]-agg[3])
print("uncounted k=1",types[1],active[1],allpost[1])
print("uncounted k=2",types[2],active[2],allpost[2])
print("no expanded graphs or witnesses")
