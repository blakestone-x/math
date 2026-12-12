import hashlib
from pathlib import Path
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv)==6, "usage: runner cores exactone-count-final.txt exactone-k1-block-bounds-final.txt fresh-outdir executable"
cores,manifest,blocks,out,exe=map(lambda x:Path(x).resolve(),sys.argv[1:])
def sha(x):return hashlib.sha256(x).hexdigest()
assert sha(cores.read_bytes())=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
m=manifest.read_bytes()
assert sha(m)=="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
raw=blocks.read_bytes()
assert sha(raw)=="fbed696a75c3aab88cc4248083f1aeca3b5b6e413461daf80000df5b7da0d52f"
wanted=(0,256,512,768)
expected={
    0:"785d78db86b8c8fc3548029ccb9d754d1df1ac72c1eaa7177c3f56b9da5ca66d",
    256:"16fd263ba8315703a9b3a5b3ef3487db0d905834f0ce39a5923a1dc1766d723c",
    512:"75b12f1ac324de8a34a109e6efc063fab65956e397a26e02150d1bba00b835d7",
    768:"32b7f9107bb60a203caeba74f3aa409287bed33793b812e331a6f8e43500d67e",
}
rows=[]; types=[0,0,0]; allpost=[0,0,0]; active=[0,0,0]; prev=-1
for line in m.splitlines(keepends=True):
    if not line.startswith(b"row "):continue
    v=tuple(map(int,line.split()[1:]))
    idx,_,_,_,q,k,sq,pe=v
    assert idx==prev+1 and q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
    prev=idx;types[k]+=1;allpost[k]+=pe;active[k]+=pe!=0
    if k==1:rows.append((line,v))
assert types==[8412,120877,141607] and active==[6921,114358,138574]
assert allpost==[4865372,193317798,340969631]
budget={}; prefix=0
for ln in raw.decode().splitlines():
    z=ln.split()
    if z[0]!="k1-1024":continue
    j,a,e,n,act,sq,pe,mx=map(int,z[1:-1])
    assert j==len(budget) and a==prefix==j*len(rows)//1024 and e==(j+1)*len(rows)//1024
    sub=rows[a:e]
    assert (n,act,sq,pe,mx)==(len(sub),sum(v[7]!=0 for _,v in sub),sum(v[6] for _,v in sub),
                             sum(v[7] for _,v in sub),max(v[7] for _,v in sub))
    data=b"".join(line for line,_ in sub)
    assert sha(data)==z[-1] and n<=119 and act<=119 and pe<=524242 and mx<=11011
    budget[j]=(a,e,n,act,sq,pe,mx,sub,z[-1])
    prefix=e
assert prefix==len(rows) and len(budget)==1024
assert all(budget[a][1]<=budget[b][0] for a,b in zip(wanted,wanted[1:]))
out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()),"choose an empty output folder for these four allowed receipts"
def limits():
    resource.setrlimit(resource.RLIMIT_AS,(184320*1024,184320*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
totals=[];checked=set(); groups=[[0]*5 for _ in range(2)]
print("block first stop rows active post-square post-pentagon old-hex pure-hex direct active-direct max-direct receipt-sha256")
for j in wanted:
    assert j not in checked
    a,e,n,act,sq,pe,mx,sub,d=budget[j]
    data=b"".join(line for line,_ in sub)
    assert sha(data)==d and n<=118 and act<=114 and pe<=238617
    src=out/f"k1-1024-{j}-prehex.txt"
    with src.open("xb") as f:f.write(data)
    result=subprocess.run([str(exe),str(j),str(cores),str(src)],check=True,stdout=subprocess.PIPE,
                            timeout=50,preexec_fn=limits)
    data=result.stdout
    assert sha(data)==expected[j]
    txt=data.decode().splitlines()
    assert len(txt)==n+5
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
    assert txt[-3]==f"block {j} k1 ordinals {a} {e} rows {n} active {act} zero {n-act} geometry expansions 0 witnesses 0"
    assert txt[-2]==(f"post-square {sq} post-pentagon {pe} old-hex {old} pure-hex {pure} direct obligations {d}"
                       f" active direct {live} max direct {mdir}")
    geo=[]
    for k,line in enumerate(txt[n:n+2],1):
        z=line.split()
        assert z[::2]==["geometry","centers","post-pentagon","old","pure","direct"]
        assert int(z[1])==k
        vals=list(map(int,z[3::2]))
        assert len(vals)==5 and sum(vals[2:])==vals[1]
        geo.append(vals)
        for m,x in enumerate(vals):groups[k-1][m]+=x
    assert tuple(map(sum,zip(*geo)))==(n,pe,old,pure,d)
    with (out/f"k1-1024-{j}-hex-final.txt").open("xb") as f:f.write(data)
    vals=(n,act,sq,pe,old,pure,d,live); totals.append(vals);checked.add(j)
    print(j,a,e,*vals,mdir,sha(data))
agg=tuple(map(sum,zip(*totals)))
assert checked==set(wanted) and agg==(472,438,5197192,526848,482964,14792,29092,383)
assert groups==[[453,519568,476076,14573,28919],[19,7280,6888,219,173]]
print("covered",*agg)
for k,v in enumerate(groups,1):print("geometry",k,"centers types/post/old/pure/direct",*v)
print("outside scope k=0 (already closed separately)",types[0],active[0],allpost[0])
print("uncounted k=1",types[1]-agg[0],active[1]-agg[1],allpost[1]-agg[3])
print("uncounted k=2",types[2],active[2],allpost[2])
print("no expanded graphs or witnesses")
