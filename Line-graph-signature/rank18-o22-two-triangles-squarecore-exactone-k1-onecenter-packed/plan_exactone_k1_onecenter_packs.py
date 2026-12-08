from hashlib import sha256
from pathlib import Path
import sys
assert __debug__ and len(sys.argv)==5, "usage: planner cores.txt exactone-count-final.txt opposite-selector.txt discovery-final.txt"
corepath,rawpath,opppath,discpath=map(Path,sys.argv[1:])
cores,opp,disc=(p.read_bytes() for p in (corepath,opppath,discpath))
def sha(x):return sha256(x).hexdigest()
assert sha(cores)=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
with rawpath.open("rb") as inp:
    h=sha256()
    for chunk in iter(lambda:inp.read(1<<20),b""):h.update(chunk)
    assert h.hexdigest()=="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
assert sha(opp)=="54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66"
assert sha(disc)=="d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62"

def rows(blob):
    return [ (l,tuple(map(int,l.split()[1:]))) for l in blob.splitlines(keepends=True) if l.startswith(b"row ") ]

corelines={}
for line in cores.splitlines(keepends=True):
    if not line.startswith(b"g4 core "):continue
    q=line.split(); gid=int(q[2])
    assert gid==len(corelines) and q[3]==b":"
    corelines[gid]=line
assert len(corelines)==5646
excl_opposite={r[0]:l for l,r in rows(opp)}
excl_fan3={r[0]:l for l,r in rows(disc)}
assert len(excl_opposite)==4661 and len(excl_fan3)==55 and set(excl_opposite).isdisjoint(excl_fan3)
assert sha(b"".join(excl_fan3.values()))=="c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd"

all_k1=0;opposite_seen=set();fan_seen=set()
old_one=[]
with rawpath.open("rb") as inp:
    i=0
    for l in inp:
        if not l.startswith(b"row "):continue
        r=tuple(map(int,l.split()[1:]))
        idx,glob,gid,T,q,k,sq,pe=r
        assert idx==i<270896 and gid in corelines and q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
        i+=1
        if k!=1:continue
        all_k1+=1
        if idx in excl_opposite:
            assert excl_opposite[idx]==l
            opposite_seen.add(idx)
            continue
        old_one.append((l,r))
        if idx in excl_fan3:
            assert excl_fan3[idx]==l
            fan_seen.add(idx)
    assert i==270896
assert all_k1==120877 and opposite_seen==set(excl_opposite) and fan_seen==set(excl_fan3)
assert len(old_one)==116216 and sum(r[7] for _,r in old_one)==190408657
assert all(a[1][0]<b[1][0] and a[1][2]<=b[1][2] for a,b in zip(old_one,old_one[1:]))
pri={}
for l in disc.decode().splitlines():
    q=l.split()
    if q[0]!="one-center-block":continue
    assert len(q)==9
    j,a,b,n,act,post,nc=map(int,q[1:-1])
    assert j==len(pri)
    pri[j]=a,b,n,act,post,nc,q[-1]
assert len(pri)==1024

def stats(group):
    gids=sorted({r[2] for _,r in group})
    metrics=(len(group), sum(r[7]>0 for _,r in group), sum(r[6] for _,r in group),sum(r[7] for _,r in group),
              max(r[7] for _,r in group),len(gids))
    row_sha=sha256();core_sha=sha256()
    for line,_ in group:row_sha.update(line)
    for gid in gids:core_sha.update(corelines[gid])
    return metrics,row_sha.hexdigest(),core_sha.hexdigest()

blocks=[];tot_excluded=0
print("logical block original-start original-stop removed-fan3 rows active post-square post-pentagon max-type cores row-sha core-pack-sha")
for j in range(1024):
    a,b,n,act,post,nc,d=pri[j]
    assert a==j*116216//1024 and b==(j+1)*116216//1024
    orig=old_one[a:b]
    old,oldsha,_=stats(orig)
    assert (old[0],old[1],old[3],old[5],oldsha)==(n,act,post,nc,d)
    keep=[(l,r) for l,r in orig if r[0] not in excl_fan3]
    v,rd,cd=stats(keep)
    assert v[0]<=114 and v[3]<=496219 and v[4]<=11011
    excluded=len(orig)-len(keep);tot_excluded+=excluded
    blocks.append(keep)
    print("logical",j,a,b,excluded,*v,rd,cd)
assert tot_excluded==55
all_kept=[v for block in blocks for v in block]
v,rd,cd=stats(all_kept)
assert v[:4]==(116161,110425,1279048771,190401926)
assert v[4]==11011
print("kept total",*v,rd,cd)
logical_max=tuple(map(max,zip(*(stats(x)[0] for x in blocks))))
assert logical_max==(114,114,1255254,496219,11011,17)
print("logical maxima",*logical_max)
assert sum(len(x) for x in blocks)==len(all_kept)
print("pack block first-logical stop-logical removed-fan3 rows active post-square post-pentagon max-type cores row-sha core-pack-sha")
packs=[];incidences=0
for j in range(128):
    a,e=8*j,8*(j+1)
    keep=[v for block in blocks[a:e] for v in block]
    v,d,c=stats(keep)
    removed=pri[e-1][1]-pri[a][0]-v[0]
    packs.append(v);incidences+=v[5]
    print("pack",j,a,e,removed,*v,d,c)
assert incidences<=len({r[2] for _,r in all_kept})+127
pack_max=tuple(map(max,zip(*packs)))
assert pack_max==(908,895,9997988,2467625,11011,64) and incidences==5316
print("pack maxima",*pack_max)
print("packed core incidences",incidences,"distinct",len({r[2] for _,r in all_kept}))
wanted=(0,32,64,96)
print("proposed packs",*wanted)
pilot_total=tuple(sum(packs[j][i] for j in wanted) for i in range(4))
pilot_max=tuple(max(packs[j][i] for j in wanted) for i in range(6))
assert pilot_total==(3628,3408,39947908,4364973)
assert pilot_max==(907,862,9986977,1424788,11011,43)
print("pilot totals",*pilot_total)
print("pilot maxima",*pilot_max)
print("no projected masks, graph expansions, hexagon tests, or witnesses")
