#!/usr/bin/env python3
"""Replay the literal witness certificates only for projected k=2 packs 193–255."""
from pathlib import Path
from collections import Counter
import resource
import subprocess
import sys
from freeze_exactone_k2_packs193_255_witness import BLOCKS,PACKS,FAN,PACK_ROWS,interval,pin,sha

MANIFEST_SHA="a252b29a7ecef7998bc65cce59569da1e51a39caa39b73a9349f0b886dbe91f2"
RECEIPT_MANIFEST_SHA="80b72264b50e1d2a3118c6b0f1d16d0af47ec894a1b94e89cb38fb929bc2279f"

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(180*1024**2,180*1024**2))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))

def row_ids(s):
    t=[list(map(int,r.split()[1:])) for r in s.splitlines()]
    ids=[u[0] for u in t]
    assert ids==sorted(set(ids))
    assert all(r[4:6]==[1,2] for r in t)
    return ids

def core_ids(s):
    ids=[int(t.split()[2]) for t in s.splitlines()]
    assert ids==sorted(set(ids))
    return set(ids)

def check_result(j,s,nr,active,n,old,pure,direct,ad,md,core,clean,ci,man,ver,dsu,audits):
    lines=s.decode().splitlines()
    assert len(lines)==7,lines
    first,last=interval(j)
    sq=9724*nr
    assert lines[:2]==[f"literal type {idx} active index {i} raw 54264" for idx,i in audits]
    assert lines[2]==f"block {j} ordinals {first} {last} rows {nr} zero rows {nr-active} active expansions {active} all rebuilds {nr} cores {core}"
    assert lines[3]==f"post-square {sq} post-pentagon {n} literal geometric masks {n} old-hex {old} pure-hex {pure} direct {direct} direct active {ad} max-direct {md}"
    w=lines[4].split()
    assert w[:6]==["witnessed",str(direct),"DSU",str(dsu),"greedy","trials"]
    assert w[7:9]==["greedy","steps"] and [w[i] for i in (10,12,13,15)]==["fallback","exact","nodes","witness"]
    assert len(w)==18 and w[16]=="digest" and int(w[17],16)>=0
    assert int(w[6])>=direct and int(w[9])>=int(w[6])
    assert lines[5]==f"active clean-hex types {clean} clean-hex incidences {ci}"
    f=lines[6].split()
    assert f[:5]==["literal","raw","108528","DP","calls"] and int(f[5])!=0
    assert f[6:]==["row","digest",man,"verdict","digest",ver]
    fallback,nodes=int(w[11]),int(w[14])
    assert 0<=fallback<=direct and fallback<=nodes<=2000000
    return int(w[6]),int(w[9]),int(f[5]),fallback,nodes,w[17]

def main(binary,manifest,inputs,out,expected):
    if not __debug__:
        raise RuntimeError("replay requires assertions")
    t=[l.split() for l in pin(manifest,MANIFEST_SHA).decode().splitlines() if l[0].isdigit()]
    assert tuple(int(v[0]) for v in t)==BLOCKS
    assert all(int(v[0])//8 in PACKS for v in t)
    receipt_pin=pin(expected,RECEIPT_MANIFEST_SHA).decode().splitlines()
    checks={int(b):h for b,h in map(str.split,receipt_pin)}
    assert len(receipt_pin)==len(checks)==504 and tuple(checks)==BLOCKS
    assert all(len(h)==64 for h in checks.values())
    all_core_ids=set()
    all_ids=[]
    exact={}
    types_per_pack=Counter()
    for line in t:
        j,a,b,nr,act,sq,n,old,pure,direct,ad,md,mp,core,clean,ci=map(int,line[:16])
        p,m,v,hr,hc,hv=line[16:]
        assert (a,b)==interval(j) and nr==b-a<=70 and sq==9724*nr
        assert act<=70 and n<=500664 and direct<=98771 and md<=9724 and core<=11
        assert old+pure+direct==n
        cc,rr,vv=(inputs/f"block{j}-{suffix}.txt" for suffix in ("cores","rows","projected-receipt"))
        seed,row,proj=(pin(pth,exp) for pth,exp in ((cc,hc),(rr,hr),(vv,hv)))
        ids=row_ids(row)
        vr=[l.split() for l in proj.splitlines() if l.startswith(b"row ")]
        assert len(ids)==nr and [int(vl[1]) for vl in vr]==ids
        active_ids=[int(vl[1]) for vl in vr if int(vl[6])]
        assert len(active_ids)==act
        cids=core_ids(seed);assert len(cids)==core
        all_core_ids.update(cids)
        assert all(0<=int(r[9])<=md and int(r[6])<=mp for r in vr)
        assert max(int(r[9]) for r in vr)==md and max(int(r[6]) for r in vr)==mp
        dsu=seen=0
        for r in vr:
            cnt=int(r[9]);end=seen+cnt
            if cnt:
                # First direct witness of each type plus global witness
                # indices divisible by 4093, counting any overlap once.
                dsu+=1+(end-1)//4093-seen//4093
            seen=end
        assert seen==direct
        all_ids+=ids
        types_per_pack[j//8]+=nr
        audit=[(active_ids[0],0),(active_ids[act//2],act//2)]
        exact[j]=(nr,act,n,old,pure,direct,ad,md,core,clean,ci,m,v,dsu,audit),(cc,rr,vv)
    assert all_ids==sorted(set(all_ids)) and len(all_ids)==34849 and set(all_ids).isdisjoint(FAN)
    assert len(all_core_ids)==1268
    assert types_per_pack==PACK_ROWS
    out.mkdir(exist_ok=False)
    pack_totals={j:Counter() for j in PACKS}
    max_act=max_project=max_direct=max_per_type=0
    for j,(values,paths) in exact.items():
        proc=subprocess.run((str(binary.resolve()),str(j),*map(str,paths)), stdout=subprocess.PIPE,
                            timeout=50, preexec_fn=limits,check=True)
        nr,act,n,old,pure,direct,ad,md,core,clean,ci,m,v,dsu,audit=values
        trials,steps,dp,fallback,nodes,fold=check_result(j,proc.stdout,*values)
        h=sha(proc.stdout)
        assert h==checks[j],(j,h,checks[j])
        (out/f"block{j}-witness-final.txt").write_bytes(proc.stdout)
        pack_totals[j//8].update(rows=nr,active=act,geometry=n,old=old,pure=pure,direct=direct,direct_types=ad,
                                 dsus=dsu,raw=108528,greedy=trials,greedy_steps=steps,dp=dp,core_inc=core,
                                 fallback=fallback,nodes=nodes)
        max_act=max(max_act,act);max_project=max(max_project,n);max_direct=max(max_direct,direct);max_per_type=max(max_per_type,md)
        print(f"block {j} rows {nr} active {act} geometry {n} old {old} pure {pure} direct {direct} "
              f"direct-active {ad} DSU {dsu} raw 108528 max-direct/type {md} cores {core} witness-fold {fold} receipt {h}",flush=True)
    total=sum(pack_totals.values(),Counter())
    cols=("rows","active","geometry","old","pure","direct","direct_types","dsus","raw","greedy","greedy_steps","dp","core_inc","fallback","exact_nodes")
    print("columns",*cols)
    for p in PACKS:
        vals=tuple(pack_totals[p][k] for k in cols)
        start,end=interval(p*8)[0],interval(p*8+7)[1]
        assert vals[0]==PACK_ROWS[p] and vals[0]<=end-start
        print(f"pack {p} original [{start},{end})",*vals)
    sums=tuple(total[k] for k in cols)
    assert sums==(34849,34130,87443676,73728602,2604328,11110746,32842,35296,54698112,
                  11111806,276345244,1354936,1755,0,0)
    assert (max_act,max_project,max_direct,max_per_type)==(70,500664,98771,9724)
    print("63 final k2 packs",*sums)
    print(f"actual maxima per logical block active {max_act} projections {max_project} direct {max_direct} direct/type {max_per_type}")
    print("k2 packs 193..255 only, 504 logical blocks, 1268 distinct cores; no prior k2, fan3 or k1 reruns")

if __name__=="__main__":
    if len(sys.argv)!=6:
        sys.exit("usage: run_exactone_k2_packs193_255_witness.py binary premanifest frozen-inputs fresh-receipts witness-sha-manifest")
    main(*map(Path,sys.argv[1:]))
