#!/usr/bin/env python3
"""Freeze new no-square literal witness inputs while authenticating ordinal zero read-only."""
from pathlib import Path
from hashlib import sha256
import sys

PREFLIGHT="92c4843f6e43e55f028e7d84b23b5c5d558f573682190381e72fed589167853e"
SUMMARY="67f607c1a89b2e8248f128e90a0a5b34132f533ab1c422077068321789a8aed1"
RECEIPTS="7ad134f1232533669bd061a88955c66cc63e1fe72f9e7143ce077eab974d98bb"
PACKS=(0,77,155,233)
BLOCKS=(0,1,2,3,364,365,366,367,368,746,747,748,749,1139,1140,1141,1142,1143)
PACK_ROWS={0:383,77:310,155:348,233:115}
LEGACY_ROW=b"row 0 0 0 9 3 54\n"

def sha(b):
    return sha256(b).hexdigest()

def pin(p,h):
    b=p.read_bytes()
    assert sha(b)==h,(str(p),h,sha(b))
    return b

def parse(blob):
    B={};P={}
    for l in blob.decode().splitlines():
        t=l.split()
        if t[0] in ("logical","pack") and t[1].isdigit():
            j=int(t[1]);q=P if t[0]=="pack" else B
            assert j not in q
            q[j]=t[2:]
    assert tuple(B)==BLOCKS and tuple(P)==PACKS
    return B,P

def main(preflight,summary,receipts,projected_inputs,projected_outputs,out):
    pre=pin(preflight,PREFLIGHT)
    assert b"legacy row 0 global 0 core 0 T 9 clean-pentagons 3 post-pentagon 54 old 46 pure 0 direct 8 witnessed-by-prior" in pre
    assert f"legacy row bytes sha {sha(LEGACY_ROW)}".encode() in pre
    specs,pack_specs=parse(pre)
    summ=pin(summary,SUMMARY)
    assert b"legacy read-only row 0 global 0 core 0 centers 9 postpent 54 old 46 pure 0 direct 8 already witnessed" in summ
    proj,pack_proj=parse(summ)
    pins=dict(l.split() for l in pin(receipts,RECEIPTS).decode().splitlines())
    assert len(pins)==22 and set(pins)=={f"logical-{j}-hex-final.txt" for j in BLOCKS}|{f"pack-{p}-hex-final.txt" for p in PACKS}
    out.mkdir(exist_ok=False)
    print("block begin end rows active raw post_pentagon old pure direct direct_active max_direct max_post cores clean_types clean_incidences pre_fold manifest_fold verdict_fold rows_sha cores_sha projected_sha")
    total=[]
    seen=set()
    ids=[]
    all_cores=set()
    for p in PACKS:
        start,stop,legacy,nr,active,raw,post,mx,cores=map(int,pack_specs[p][:-2])
        assert legacy==int(p==0) and 1<=stop-start<=8 and nr==PACK_ROWS[p] and raw==nr*54264
        row_hash,core_hash=pack_specs[p][-2:]
        packed=pins[f"pack-{p}-hex-final.txt"]
        assert packed==pack_proj[p][-1]
        packed_masks=pin(projected_outputs/f"pack-{p}-hex-final.txt",packed).splitlines(keepends=True)
        row=pin(projected_inputs/f"pack-{p}-rows.txt",row_hash).splitlines(keepends=True)
        core=pin(projected_inputs/f"pack-{p}-cores.txt",core_hash).splitlines(keepends=True)
        assert len(row)==nr and len(core)==cores and len(packed_masks)==nr+2*(stop-start)+1
        all_cores.update(int(l.split()[2]) for l in core)
        ri=pi=0;local=[]
        for j in range(start,stop):
            assert j in BLOCKS and j not in seen
            seen.add(j)
            a,b,x,R,A,S,M,Y,C=map(int,specs[j][:-2])
            assert x==int(j==0) and R==b-a-x and S==54264*R and R<=96 and A<=96 and M<=397973 and Y<=54264 and C<=13
            cr,ca,cs,cm,old,pure,direct,da,md,dp=map(int,proj[j][:-4])
            pf,mf,vf,hv=proj[j][-4:]
            assert (cr,ca,cs,cm)==(R,A,S,M) and direct<=47461 and md<=3941
            rr=row[ri:ri+R];past=packed_masks[pi:pi+R+2]
            ri+=R;pi+=R+2
            assert len(rr)==R and len(past)==R+2
            assert sha(b"".join(rr))==specs[j][-2]
            assert pins[f"logical-{j}-hex-final.txt"]==hv
            assert pin(projected_outputs/f"logical-{j}-hex-final.txt",hv)==b"".join(past)
            assert past[-2]==f"logical {j} rows {R} active {A} raw {S} post {M} old {old} pure {pure} direct {direct} direct-active {da} max-direct {md}\n".encode()
            w=past[-1].decode().split()
            assert len(w)==13 and w[:7]==["folds",str(j),pf,mf,vf,"dp",str(dp)]
            assert w[7::2]==["max-dp/type","clean-types","clean-incidences"]
            clean,inc=int(w[10]),int(w[12])
            z=[v.split() for v in rr]
            q=[v.split() for v in past[:-2]]
            assert all(len(l)==7 and len(t)==11 and l[0]==b"row" and l[:5]==t[:5] and t[5]==b"54264"
                         and l[6]==t[6] and 0<=int(l[5])<=7 and int(l[1])>0 for l,t in zip(z,q,strict=True))
            assert all(sum(map(int,t[7:10]))==int(t[6]) for t in q)
            assert tuple(sum(int(t[i]) for t in q) for i in range(5,10))==(S,M,old,pure,direct)
            assert max(int(t[9]) for t in q)==md and max(int(t[6]) for t in q)==Y
            assert sum(int(t[6])>0 for t in q)==A and sum(int(t[9])>0 for t in q)==da
            ids.extend(int(l[1]) for l in z)
            gg={int(l[3]) for l in z}
            co=[l for l in core if int(l.split()[2]) in gg]
            assert len(co)==len(gg)==C and sha(b"".join(co))==specs[j][-1]
            for tag,data,h in (("rows",rr,specs[j][-2]),("cores",co,specs[j][-1]),("projected-receipt",past,hv)):
                v=b"".join(data);assert sha(v)==h
                (out/f"block{j}-{tag}.txt").write_bytes(v)
            print(j,a,b,R,A,S,M,old,pure,direct,da,md,Y,C,clean,inc,pf,mf,vf,*specs[j][-2:],hv)
            local.append((R,A,S,M,old,pure,direct,da,dp))
        assert ri==nr and pi==len(packed_masks)-1
        k=tuple(map(sum,zip(*local)))
        assert k[:4]==(nr,active,raw,post)
        assert list(map(int,pack_proj[p][:-1]))==[*k[:-1],cores,k[-1]]
        total.append(k)
    assert seen==set(BLOCKS) and len(ids)==1156 and 0 not in ids and ids==sorted(set(ids))
    t=tuple(map(sum,zip(*total)))
    assert t==(1156,1148,62729184,6472698,6137947,60843,273908,1134,95258)
    print("new-only types active raw projected old pure direct direct-active prior-dp",*t)
    print("legacy read-only ordinal 0 not present in any computed block; old46 pure0 direct8 already witnessed")
    print("distinct cores",len(all_cores))

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==7, "usage: freeze_nosquare_witness4.py PREFLIGHT SUMMARY SHA_TABLE PROJECTED_INPUTS PROJECTED_OUTPUTS FRESH_LITERAL_INPUTS"
    main(*map(Path,sys.argv[1:]))
