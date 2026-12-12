#!/usr/bin/env python3
"""Freeze adaptive no-square packs 234–310 literal inputs, with all 17 legacy rows physically absent."""
from pathlib import Path
from hashlib import sha256
import sys

PREFLIGHT="2a5e6287c6aec84b6c23c22e367a335d6770001d2182ea11bb16ce1b8fa69e9a"
SUMMARY="fc6b3cb4ea723b7ebca0aa15d1751796246cc2edb5e68c6b322fd8a8c6b84ce1"
RECEIPTS="049ba35a7bc0afd66882f3c4d3de0d679dc4adc434f63a12f75c1079ace0d500"
LEGACY_SHA="4157735c8883de99faffa5bebe07f26933c59795d735c4d9ac28213e8766025f"
ROW_SHA="7ce452774e1d20a4119b71ab462e2a95cd58d48d412a0a9417676f50a277c403"
PACKS=tuple(range(234,311))
BLOCKS=tuple(range(1144,1519))
I,J=71389,94149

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
    legacy={int(t[1]):tuple(map(int,t[2:-1])) for l in pre.decode().splitlines()
            if (t:=l.split())[0]=="legacy"}
    assert len(legacy)==17 and {i for i,v in legacy.items() if v[-1]}=={87096,90584} and legacy[87096][-2]==238 and legacy[90584][-2]==558
    orig_legacy="".join(" ".join(map(str,(i,v[0],*v[4:-1],bool(v[-1]))))+"\n" for i,v in legacy.items()).encode()
    assert pin(projected_inputs/"legacy.txt",LEGACY_SHA)==orig_legacy
    specs,pack_specs=parse(pre)
    summ=pin(summary,SUMMARY)
    assert b"legacy read-only rows active post old pure direct witnessed-rows 17 17 74505 70586 928 2991 2" in summ
    proj,pack_proj=parse(summ)
    lines=pin(receipts,RECEIPTS).decode().splitlines()
    pins=dict(l.split() for l in lines)
    assert len(lines)==len(pins)==452 and set(pins)=={f"logical-{j}-hex-final.txt" for j in BLOCKS}|{f"pack-{p}-hex-final.txt" for p in PACKS}
    out.mkdir(exist_ok=False)
    print("block begin end rows active raw post_pentagon old pure direct direct_active max_direct max_post cores clean_types clean_incidences pre_fold manifest_fold verdict_fold rows_sha cores_sha projected_sha")
    total=[]
    seen=set()
    ids=[]
    all_cores=set();whole=[];budgets=[]
    for i,v in legacy.items():
        print("omitted",i,v[0],*v[4:])
    for p in PACKS:
        start,stop,skip,nr,active,raw,post,mx,cores=map(int,pack_specs[p][:-2])
        assert 1<=stop-start<=8 and nr<=384 and active<=380 and post<=2198467 and mx<=54264 and cores<=29 and raw==nr*54264
        row_hash,core_hash=pack_specs[p][-2:]
        packed=pins[f"pack-{p}-hex-final.txt"]
        assert packed==pack_proj[p][-1]
        packed_masks=pin(projected_outputs/f"pack-{p}-hex-final.txt",packed).splitlines(keepends=True)
        row=pin(projected_inputs/f"pack-{p}-rows.txt",row_hash).splitlines(keepends=True)
        core=pin(projected_inputs/f"pack-{p}-cores.txt",core_hash).splitlines(keepends=True)
        assert len(row)==nr and len(core)==cores and len(packed_masks)==nr+2*(stop-start)+1
        all_cores.update(int(l.split()[2]) for l in core)
        ri=pi=omissions=0;local=[]
        pack_start=int(specs[start][0]);pack_end=int(specs[stop-1][1])
        print("layout",p,start,stop,pack_start,pack_end,nr,skip)
        whole.extend(row)
        for j in range(start,stop):
            assert j in BLOCKS and j not in seen
            seen.add(j)
            a,b,x,R,A,S,M,Y,C=map(int,specs[j][:-2])
            assert x==sum(i in legacy for i in range(a,b)) and R==b-a-x and S==54264*R and R<=96 and 2<=A<=96 and M<=399989 and Y<=54264 and C<=12
            omissions+=x
            cr,ca,cs,cm,old,pure,direct,da,md,dp=map(int,proj[j][:-4])
            pf,mf,vf,hv=proj[j][-4:]
            assert (cr,ca,cs,cm)==(R,A,S,M) and direct<=67624 and md<=15617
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
                         and l[6]==t[6] and 0<=int(l[5])<=7 and a<=int(l[1])<b for l,t in zip(z,q,strict=True))
            assert all(sum(map(int,t[7:10]))==int(t[6]) for t in q)
            assert tuple(sum(int(t[i]) for t in q) for i in range(5,10))==(S,M,old,pure,direct)
            assert max(int(t[9]) for t in q)==md and max(int(t[6]) for t in q)==Y
            assert sum(int(t[6])>0 for t in q)==A and sum(int(t[9])>0 for t in q)==da
            zi=[int(l[1]) for l in z]
            assert zi==[i for i in range(a,b) if i not in legacy]
            ids.extend(zi)
            gg={int(l[3]) for l in z}
            co=[l for l in core if int(l.split()[2]) in gg]
            assert len(co)==len(gg)==C and sha(b"".join(co))==specs[j][-1]
            for tag,data,h in (("rows",rr,specs[j][-2]),("cores",co,specs[j][-1]),("projected-receipt",past,hv)):
                v=b"".join(data);assert sha(v)==h
                (out/f"block{j}-{tag}.txt").write_bytes(v)
            print(j,a,b,R,A,S,M,old,pure,direct,da,md,Y,C,clean,inc,pf,mf,vf,*specs[j][-2:],hv)
            local.append((R,A,S,M,old,pure,direct,da,dp))
            budgets.append((j,a,b,R,A,M,old,pure,da,direct,md,Y,C,clean,inc,pf,mf,vf))
        assert ri==nr and pi==len(packed_masks)-1 and omissions==skip
        k=tuple(map(sum,zip(*local)))
        assert k[:4]==(nr,active,raw,post)
        assert list(map(int,pack_proj[p][:-1]))==[*k[:-1],cores,k[-1]]
        total.append(k)
    assert seen==set(BLOCKS) and ids==[i for i in range(I,J) if i not in legacy] and sha(b"".join(whole))==ROW_SHA
    t=tuple(map(sum,zip(*total)))
    assert t==(22743,22428,1234126152,135301273,127132398,1381265,6787610,21948,1907738)
    print("new-only types active raw projected old pure direct direct-active prior-dp",*t)
    print("legacy physically absent 17 rows; 2 witnessed earlier read-only; no old verdict fold or new witness")
    print("distinct cores",len(all_cores))
    h=f"constexpr array<Budget,{len(budgets)}> exactBlocks{{{{\n"+"".join(
        " {"+",".join(str(v) for v in z[:15])+","+",".join(f"0x{v}ULL" for v in z[15:])+"},\n" for z in budgets
    )+"}};\n"+f"constexpr array<int,{len(legacy)}> legacy{{"+",".join(map(str,legacy))+"};\n"
    hb=h.encode()
    (out/"nosquare-witness-budget.hpp").write_bytes(hb)
    print("compiled budget header SHA",sha(hb))

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==7, "usage: freeze_nosquare_witness_packs234_310.py PREFLIGHT SUMMARY SHA_TABLE PROJECTED_INPUTS PROJECTED_OUTPUTS FRESH_LITERAL_INPUTS"
    main(*map(Path,sys.argv[1:]))
