from hashlib import sha256
from pathlib import Path
import resource
import subprocess
import sys

assert __debug__ and len(sys.argv)==8, ("usage: runner cores.txt exactone-count-final.txt opposite-selector.txt "
                                      "discovery-final.txt packed-plan-final.txt fresh-output-dir executable")
cores,all_count,opposite,discovery,plan,out,exe=map(lambda x:Path(x).resolve(),sys.argv[1:])
def sha(data):return sha256(data).hexdigest()
coreblob=cores.read_bytes()
oppblob=opposite.read_bytes()
discblob=discovery.read_bytes()
planblob=plan.read_bytes()
assert sha(coreblob)=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
assert sha(oppblob)=="54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66"
assert sha(discblob)=="d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62"
assert sha(planblob)=="71d46aa9d7968091d2ad93da3af5d46002e9b9cf9ff5de6ceac033b3db319517"

def prior(blob):return {int(l.split()[1]):l for l in blob.splitlines(keepends=True) if l.startswith(b"row ")}
skip_opp=prior(oppblob);skip_fan=prior(discblob)
assert len(skip_opp)==4661 and len(skip_fan)==55 and set(skip_opp).isdisjoint(skip_fan)
assert sha(b"".join(skip_fan.values()))=="c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd"
corelines={}
for l in coreblob.splitlines(keepends=True):
    if not l.startswith(b"g4 core "):continue
    i=int(l.split()[2]);assert i==len(corelines);corelines[i]=l
assert len(corelines)==5646

old=[];ridx=0;o_seen=set();f_seen=set();hash_count=sha256()
with all_count.open("rb") as stream:
    for l in stream:
        hash_count.update(l)
        if not l.startswith(b"row "):continue
        r=tuple(map(int,l.split()[1:]))
        i,ord,gid,T,q,k,sq,pe=r
        assert i==ridx<270896 and q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
        ridx+=1
        if k!=1:continue
        if i in skip_opp:
            assert skip_opp[i]==l;o_seen.add(i);continue
        if i in skip_fan:
            assert skip_fan[i]==l;f_seen.add(i)
        old.append((l,r))
assert hash_count.hexdigest()=="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
assert ridx==270896 and o_seen==set(skip_opp) and f_seen==set(skip_fan)
assert len(old)==116216 and sum(r[7] for _,r in old)==190408657
assert all(a[1][2]<=b[1][2] for a,b in zip(old,old[1:]))

def collect(group):
    gids=sorted({r[2] for _,r in group})
    rs=b"".join(l for l,_ in group)
    cs=b"".join(corelines[g] for g in gids)
    metr=(len(group),sum(r[7]>0 for _,r in group),sum(r[6] for _,r in group),sum(r[7] for _,r in group),max(r[7] for _,r in group),len(gids))
    return metr,rs,cs

B={};P={}
for l in planblob.decode().splitlines():
    z=l.split()
    if z[0] not in ("logical","pack") or not z[1].isdigit():continue
    k,a,e,omitted,*v=map(int,z[1:-2])
    dest=B if z[0]=="logical" else P
    assert k==len(dest)
    dest[k]=(a,e,omitted,tuple(v),*z[-2:])
assert len(B)==1024 and len(P)==128
mem=[]
removed=0
for k in range(1024):
    a,e,n,expect,hr,hc=B[k]
    assert (a,e)==(k*116216//1024,(k+1)*116216//1024)
    sample=[r for r in old[a:e] if r[1][0] not in skip_fan]
    v,rbytes,cbytes=collect(sample)
    assert (v,sha(rbytes),sha(cbytes))==(expect,hr,hc)
    assert n==e-a-v[0]
    removed+=n
    mem.append(sample)
assert removed==55 and sum(len(r) for r in mem)==116161
assert sum(r[7] for M in mem for _,r in M)==190401926
wanted=(0,32,64,96)
expected_caps={
    0:"dde36cc643a94fb1436ca90023215bfb74f9800b455d7807c689cb27da569c6d",
    32:"e3adb8db4fc435c13e37694d42794fecd6d5f9114bf6fb9c3a89acadeb6f36f1",
    64:"fbf70b9dd47423ad09efdf3b422d260719c7ea701c93867a24b80ec81596d25f",
    96:"d90100c4bfd0bf01017341ea279ea83ba1956b57de90771810360fbf917be90d",
}
assert exe.is_file()
out.mkdir(parents=True,exist_ok=True)
assert not any(out.iterdir()),"use fresh empty output folder"

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(184320*1024,184320*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
def fold(z,values):
    for x in values:
        for _ in range(8):
            z=((z^(x&255))*0x100000001b3)&((1<<64)-1)
            x>>=8
    return z

summaries=[];seen=set()
print("logical id rows active post-square post-pentagon old pure direct direct-active max-direct dp pre-fold manifest-fold verdict-fold receipt-sha256")
for k in wanted:
    a,e,omitted,expected,rowhash,corehash=P[k]
    assert a==8*k and e==a+8 and seen.isdisjoint(range(a,e))
    group=[r for M in mem[a:e] for r in M]
    assert all(r[0] not in skip_fan and r[0] not in skip_opp for _,r in group)
    assert sum(B[j][2] for j in range(a,e))==omitted
    stat,rb,cb=collect(group); n,act,sq,pe,mt,ncores=stat
    assert (stat,sha(rb),sha(cb))==(expected,rowhash,corehash)
    assert n<=907 and act<=862 and pe<=1424788 and mt<=11011 and ncores<=43
    pp=out/f"pack-{k}-rows.txt";cp=out/f"pack-{k}-cores.txt"
    for path,data in ((pp,rb),(cp,cb)):
        with path.open("xb") as f:f.write(data)
    try:
        result=subprocess.run([str(exe),str(k),str(cp),str(pp)],stdout=subprocess.PIPE,timeout=50,check=True,preexec_fn=limits)
    except (subprocess.TimeoutExpired,subprocess.CalledProcessError):
        print(f"Stopped at pack {k}; incomplete",file=sys.stderr)
        raise
    assert sha(result.stdout)==expected_caps[k]
    parts=result.stdout.splitlines(keepends=True)
    assert len(parts)==n+17
    at=0;t_ot=t_pu=t_dr=t_da=t_dp=0
    for j in range(a,e):
        G=mem[j];R,A,S,M,Y,C=B[j][3]
        assert R<=114 and A<=113 and M<=347018 and Y<=11011
        begin=at;o=p=d=da=md=0
        pref=man=0xcbf29ce484222325
        for _,x in G:
            w=parts[at].split();at+=1
            assert len(w)==11 and w[0]==b"row"
            row=tuple(map(int,w[1:-1]));f=int(w[-1],16)
            assert row[:6]==(x[0],x[1],x[2],x[3],x[6],x[7]) and min(row[6:])>=0 and sum(row[6:])==x[7]
            if x[7]==0:assert f==0xcbf29ce484222325
            o+=row[6];p+=row[7];d+=row[8];da+=row[8]!=0;md=max(md,row[8])
            pref=fold(pref,x);man=fold(man,(*row,f))
        assert parts[at].decode().strip()==(f"logical {j} rows {R} active {A} square {S} post {M}"
                f" old {o} pure {p} direct {d} direct-active {da} max-direct {md}")
        q=parts[at+1].decode().split();assert len(q)==13
        assert q[:4]==["folds",str(j),f"{pref:x}",f"{man:x}"]
        assert q[5::2]==["dp","max-dp/type","clean-types","clean-incidences"]
        dp,dpt,ht,hi=map(int,q[6::2])
        assert dp<=1_000_000 and dpt<=100_000 and ht<=A and hi>=ht
        at+=2
        receipt=b"".join(parts[begin:at]);dsha=sha(receipt)
        with (out/f"logical-{j}-hex-final.txt").open("xb") as f:f.write(receipt)
        print("logical",j,R,A,S,M,o,p,d,da,md,dp,*q[2:5],dsha)
        t_ot+=o;t_pu+=p;t_dr+=d;t_da+=da;t_dp+=dp;seen.add(j)
    assert at==len(parts)-1 and t_ot+t_pu+t_dr==pe
    assert parts[-1].decode().strip()==(f"pack {k} rows {n} active {act} square {sq} post {pe} old {t_ot} pure {t_pu}"
                       f" direct {t_dr} direct-active {t_da} core-decodes {ncores} dp {t_dp} expansions 0 witnesses 0")
    with (out/f"pack-{k}-hex-final.txt").open("xb") as f:f.write(result.stdout)
    values=(n,act,sq,pe,t_ot,t_pu,t_dr,t_da,ncores,t_dp)
    summaries.append(values)
    print("pack",k,*values,sha(result.stdout))
assert seen=={j for k in wanted for j in range(8*k,8*(k+1))}
total=tuple(map(sum,zip(*summaries)))
assert total==(3628,3408,39947908,4364973,3987221,116130,261622,3044,148,166362)
print("total",*total)
print("uncounted one-center excluding fan3",116161-total[0],110425-total[1],190401926-total[3])
print("4 packs only, 32 logical blocks, no expanded graphs or witnesses")
