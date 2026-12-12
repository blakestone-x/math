#!/usr/bin/env python3
"""Replay the literal witness certificates only for no-square adaptive packs 0/77/155/233."""
from pathlib import Path
from collections import Counter
import resource
import subprocess
import sys
from freeze_nosquare_witness4 import BLOCKS,PACKS,PACK_ROWS,pin,sha

MANIFEST_SHA="d435f6389e9af1fe84acfe8820a89b65c4f1f7ef6846a5e68b1467165c6a06b7"
RECEIPT_MANIFEST_SHA="1e9466cdc4f0ee9293103ac30eea7705d70b030c4535ddc72d23acf8747ac283"
LAYOUT={0:(0,4,0,384),77:(364,369,24213,24523),155:(746,750,47562,47910),233:(1139,1144,71274,71389)}
FOR_BLOCK={j:p for p,(start,stop,_,_) in LAYOUT.items() for j in range(start,stop)}
assert tuple(FOR_BLOCK)==BLOCKS

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(180*1024**2,180*1024**2))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))

def row_ids(s):
    t=[list(map(int,r.split()[1:])) for r in s.splitlines()]
    ids=[u[0] for u in t]
    assert ids==sorted(set(ids))
    assert all(len(r)==6 and 0<r[0]<94149 and 0<=r[4]<=7 and 0<=r[5]<=54264 for r in t)
    return ids

def core_ids(s):
    ids=[int(t.split()[2]) for t in s.splitlines()]
    assert ids==sorted(set(ids))
    return set(ids)

def check_result(j,s,nr,active,n,old,pure,direct,ad,md,core,clean,ci,man,ver,dsu,audits,first,last):
    lines=s.decode().splitlines()
    assert len(lines)==7,lines
    sq=54264*nr
    assert lines[:2]==[f"literal type {idx} active index {i} raw 54264" for idx,i in audits]
    assert lines[2]==f"block {j} ordinals {first} {last} rows {nr} zero rows {nr-active} active expansions {active} all rebuilds {nr} cores {core}"
    assert lines[3]==f"raw {sq} post-pentagon {n} literal geometric masks {n} old-hex {old} pure-hex {pure} direct {direct} direct active {ad} max-direct {md}"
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
    assert all(int(v[0]) in FOR_BLOCK for v in t)
    receipt_pin=pin(expected,RECEIPT_MANIFEST_SHA).decode().splitlines()
    checks={int(b):h for b,h in map(str.split,receipt_pin)}
    assert len(receipt_pin)==len(checks)==18 and tuple(checks)==BLOCKS
    assert all(len(h)==64 for h in checks.values())
    all_core_ids=set()
    all_ids=[]
    exact={}
    types_per_pack=Counter()
    for line in t:
        j,a,b,nr,act,sq,n,old,pure,direct,ad,md,mp,core,clean,ci=map(int,line[:16])
        p,m,v,hr,hc,hv=line[16:]
        assert nr+(j==0)==b-a<=96 and sq==54264*nr
        p0=FOR_BLOCK[j]
        start,stop,begin,end=LAYOUT[p0]
        assert begin<=a<b<=end
        if j==start: assert a==begin
        if j==stop-1: assert b==end
        if j>start: assert a==exact[j-1][0][-1]
        assert act<=96 and n<=397973 and direct<=47461 and md<=3941 and core<=13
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
        types_per_pack[FOR_BLOCK[j]]+=nr
        audit=[(active_ids[0],0),(active_ids[act//2],act//2)]
        exact[j]=(nr,act,n,old,pure,direct,ad,md,core,clean,ci,m,v,dsu,audit,a,b),(cc,rr,vv)
    assert all_ids==sorted(set(all_ids)) and len(all_ids)==1156 and 0 not in all_ids
    assert len(all_core_ids)==52
    assert types_per_pack==PACK_ROWS
    out.mkdir(exist_ok=False)
    pack_totals={j:Counter() for j in PACKS}
    max_act=max_project=max_direct=max_per_type=0
    for j,(values,paths) in exact.items():
        proc=subprocess.run((str(binary.resolve()),str(j),*map(str,paths)), stdout=subprocess.PIPE,
                            timeout=50, preexec_fn=limits,check=True)
        nr,act,n,old,pure,direct,ad,md,core,clean,ci,m,v,dsu,audit,a,b=values
        trials,steps,dp,fallback,nodes,fold=check_result(j,proc.stdout,*values)
        h=sha(proc.stdout)
        assert h==checks[j],(j,h,checks[j])
        (out/f"block{j}-witness-final.txt").write_bytes(proc.stdout)
        pack_totals[FOR_BLOCK[j]].update(rows=nr,active=act,geometry=n,old=old,pure=pure,direct=direct,direct_types=ad,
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
        start,end=LAYOUT[p][2:]
        assert vals[0]==PACK_ROWS[p] and vals[0]<=end-start
        print(f"pack {p} original [{start},{end})",*vals)
    sums=tuple(total[k] for k in cols)
    assert sums==(1156,1148,6472698,6137947,60843,273908,1134,1192,1953504,
                  273922,6276571,84653,66,0,0)
    assert (max_act,max_project,max_direct,max_per_type)==(96,397973,47461,3941)
    print("four no-square packs; new only",*sums)
    print("legacy row 0: old46 pure0 plus 8 independently witnessed earlier; no computation and no synthesized fold")
    print("complete pilot including legacy 1157 types, 1149 active, 6472752 literal-or-legacy classifications, 273916 verified direct overall")
    print(f"actual maxima per logical block active {max_act} projections {max_project} direct {max_direct} direct/type {max_per_type}")
    print("no-square packs 0/77/155/233, 18 adaptive blocks, 52 distinct cores; no other packs or prior scope reruns")

if __name__=="__main__":
    if len(sys.argv)!=6:
        sys.exit("usage: run_nosquare_witness4.py binary premanifest frozen-inputs fresh-receipts witness-sha-manifest")
    main(*map(Path,sys.argv[1:]))
