#!/usr/bin/env python3
"""One-at-a-time bounded, hash-guarded replay. Block 518 is read, never executed."""
from pathlib import Path
import resource
import subprocess
import sys
from freeze_pack64_seven import interval, projected, sha

PRIOR_RECEIPT="74e19d9c45e46e8eb5c01573dacdcd10fcd896e26afed01ce904cbf2faa6bb00"
PRIOR_ROWS="9eb7ec4a151122ca73c9bd8ebf94f531d983f09b06770e65877c36492f8540a0"
PRIOR_CORES="60c66514123eb6fe3ef02c96b311746fee42fbbf31a581d2911b7466e2c83bac"
FINAL_SHA={
    512:"a4b430da165a0f8dad6a40024e9384ba77c6179968c547fb5c5831716885e40b",
    513:"dc24123df4aae9f7502c8c64bcc00707f103bd81fdb5ed3b71e93fdc4df86912",
    514:"6c2491df6348f2ecd99e9a462e147bd06d28ba2f8a216cf50a0891b5b4c83dd3",
    515:"f5d5f68d6137c793c500e501db4239ec46ca887b4ff93a65469bb3c17abd8dd7",
    516:"1a29f4ad3f2051a3238ad97bb66e48b278f55266f3116c284902660280f2d092",
    517:"45996d5c4375348249c2e1bfd57fbc16d8bc9698b872b226ad1b01522292adaf",
    519:"5211502fc52accea74e741b1ce2e593076f1821a74b943338961577c94486a28",
}

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(180*1024**2,180*1024**2))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))

def pin(path, expected):
    b=path.read_bytes()
    assert sha(b)==expected,(path,expected,sha(b))
    return b

def row_ids(s):
    t=[list(map(int,r.split()[1:])) for r in s.splitlines()]
    ids=[u[0] for u in t]
    assert ids==sorted(set(ids))
    assert all(r[4:6]==[1,1] for r in t)
    return ids

def core_ids(s):
    ids=[int(t.split()[2]) for t in s.splitlines()]
    assert ids==sorted(set(ids))
    return set(ids)

def check_result(j,s,nr,active,n,old,pure,direct,ad,md,core,clean,ci,man,ver,dsu,audits):
    lines=s.decode().splitlines()
    assert len(lines)==7,lines
    first,last=interval(j)
    sq=11011*nr
    assert lines[:2]==[f"literal type {idx} active index {i} raw 54264" for idx,i in audits]
    assert lines[2]==f"block {j} ordinals {first} {last} rows {nr} zero rows {nr-active} active expansions {active} all rebuilds {nr} cores {core}"
    assert lines[3]==f"post-square {sq} post-pentagon {n} literal geometric masks {n} old-hex {old} pure-hex {pure} direct {direct} direct active {ad} max-direct {md}"
    w=lines[4].split()
    assert w[:6]==["witnessed",str(direct),"DSU",str(dsu),"greedy","trials"]
    assert w[7:9]==["greedy","steps"] and w[10:16]==["fallback","0","exact","nodes","0","witness"]
    assert len(w)==18 and w[16]=="digest" and int(w[17],16)>=0
    assert int(w[6])>=direct and int(w[9])>=int(w[6])
    assert lines[5]==f"active clean-hex types {clean} clean-hex incidences {ci}"
    f=lines[6].split()
    assert f[:5]==["literal","raw","108528","DP","calls"] and int(f[5])!=0
    assert f[6:]==["row","digest",man,"verdict","digest",ver]
    return int(w[6]),int(w[9]),int(f[5]),w[17]

def main(binary,inputs,prior,out):
    if not __debug__:
        raise RuntimeError("replay requires assertions")
    saved=pin(prior/"block518-witness-final.txt",PRIOR_RECEIPT)
    assert check_result(518,saved,114,101,62153,58571,1234,2348,77,490,7,81,174,
                        "fbc1690225a8d387","56dc0cdd8c66c9e5",77,[(137345,0),(137467,50)])==(2348,57437,5164,"c3e290e92a901fd0")
    index={518:row_ids(pin(prior/"inputs-frozen"/"block518-rows.txt",PRIOR_ROWS))}
    all_cores=core_ids(pin(prior/'inputs-frozen'/'block518-cores.txt',PRIOR_CORES))
    assert len(all_cores)==7
    inputs_by_j={}
    exact_data={}
    for j, spec in projected():
        active,n,old,pure,direct,ad,md,mp,core,clean,ci,pre,man,ver,hr,hc,hv=spec
        assert 512<=j<=519 and j!=518
        rr=inputs/f"block{j}-rows.txt"
        cc=inputs/f"block{j}-cores.txt"
        vv=inputs/f"block{j}-projected-receipt.txt"
        row=pin(rr,hr)
        seed=pin(cc,hc)
        proj=pin(vv,hv)
        current_cores=core_ids(seed)
        assert len(current_cores)==core
        all_cores.update(current_cores)
        ids=row_ids(row)
        a,b=interval(j)
        assert len(ids)==b-a
        vr=[line.split() for line in proj.splitlines() if line.startswith(b"row ")]
        assert [int(item[1]) for item in vr]==ids
        assert all(0<=int(t[9])<=md and int(t[6])<=mp for t in vr)
        active_ids=[int(t[1]) for t in vr if int(t[6])>0]
        assert len(active_ids)==active
        dsu=total=0
        for t in vr:
            count=int(t[9])
            end=total+count
            if count:
                dsu+=1
                dsu+=(end-1)//4093-total//4093
            total=end
        assert total==direct
        exact_data[j]=(b-a,active,n,old,pure,direct,ad,md,core,clean,ci,man,ver,dsu,
                       [(active_ids[0],0),(active_ids[active//2],active//2)])
        index[j]=ids
        inputs_by_j[j]=(cc,rr,vv)
    assert sorted(index)==list(range(512,520))
    complete=[i for j in sorted(index) for i in index[j]]
    assert len(complete)==907 and complete==sorted(set(complete)) and len(all_cores)==42
    assert all(interval(j)[1]==interval(j+1)[0] for j in range(512,519))
    out.mkdir(exist_ok=False)
    new=[]
    print(f"existing receipt 518 {PRIOR_RECEIPT} read-only (not rerun)",flush=True)
    for j, _ in projected():
        proc=subprocess.run([str(binary.resolve()),str(j),*map(str,inputs_by_j[j])],
             stdout=subprocess.PIPE,timeout=50,preexec_fn=limits,check=True)
        nr,act,n,old,pure,direct,ad,md,core,clean,ci,man,ver,dsu,audits=exact_data[j]
        counts=check_result(j,proc.stdout,*exact_data[j])
        h=sha(proc.stdout)
        assert h==FINAL_SHA[j],(j,h)
        (out/f"block{j}-witness-final.txt").write_bytes(proc.stdout)
        new.append((nr,act,n,old,pure,direct,ad,dsu,108528,core))
        print(f"block {j} rows {nr} active {act} projections {n} old {old} pure {pure} direct {direct} "
              f"direct-active {ad} DSU {dsu} raw 108528 cores {core} witness-fold {counts[3]} receipt {h}",flush=True)
    totals=tuple(map(sum,zip(*new)))
    assert totals[:7]==(793,761,1362635,1263472,32275,66888,696)
    assert totals[-3:]==(709,759696,40)
    prior_count=(114,101,62153,58571,1234,2348,77,77,108528,7)
    union=tuple(x+y for x,y in zip(totals,prior_count,strict=True))
    assert union==(907,862,1424788,1322043,33509,69236,773,786,868224,47)
    print("columns rows active projections old pure direct direct-active DSU audit-raw core-incidences")
    print("new seven",*totals)
    print("full pack",*union)
    print("full ordinal interval [58108,59015), unique exact-one IDs 907, distinct cores 42, fan3 excluded, no other pack")

if __name__=="__main__":
    if len(sys.argv)!=5:
        sys.exit("usage: run_pack64_seven.py binary extracted-frozen-inputs prior-518-package fresh-output-dir")
    main(*map(Path,sys.argv[1:]))
