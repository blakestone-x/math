#!/usr/bin/env python3
"""Freeze adaptive no-square packs 156–232 literal inputs, with all 18 legacy rows physically absent."""
from pathlib import Path
from hashlib import sha256
import sys

PREFLIGHT="7152138ad6d731cf110810390bacba404a97a01ed04e7bbbf83ea91d60995da0"
SUMMARY="b97f2ec04a1696ac4c6ab59dfb18dda685a50ca09ccf4ba5009cb43f56d7e0e7"
RECEIPTS="f69a1229150be63ec2be927c9918f204e726c2967c8ec4ef96a35ca098dfb611"
LEGACY_SHA="75c03d65560e2f94321a195bc3a2000333f9942e2c96d850621c646c520e8207"
ROW_SHA="d0ce7f483cb18dc5801b2b1fdb7f98b09d16956e7f64605f5c2da5bd87bee4f2"
PACKS=tuple(range(156,233))
BLOCKS=tuple(range(750,1139))
I,J=47910,71274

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
    assert len(legacy)==18 and {i for i,v in legacy.items() if v[-1]}=={50137,58649} and legacy[50137][-2]==5 and legacy[58649][-2]==149
    orig_legacy="".join(" ".join(map(str,(i,v[0],*v[4:-1],bool(v[-1]))))+"\n" for i,v in legacy.items()).encode()
    assert pin(projected_inputs/"legacy.txt",LEGACY_SHA)==orig_legacy
    specs,pack_specs=parse(pre)
    summ=pin(summary,SUMMARY)
    assert b"legacy read-only rows active post old pure direct witnessed-rows 18 18 143230 139083 747 3400 2" in summ
    proj,pack_proj=parse(summ)
    lines=pin(receipts,RECEIPTS).decode().splitlines()
    pins=dict(l.split() for l in lines)
    assert len(lines)==len(pins)==466 and set(pins)=={f"logical-{j}-hex-final.txt" for j in BLOCKS}|{f"pack-{p}-hex-final.txt" for p in PACKS}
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
        assert 1<=stop-start<=8 and nr<=384 and active<=381 and post<=2195194 and mx<=54264 and cores<=33 and raw==nr*54264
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
            assert x==sum(i in legacy for i in range(a,b)) and R==b-a-x and S==54264*R and R<=96 and 2<=A<=96 and M<=399980 and Y<=54264 and C<=11
            omissions+=x
            cr,ca,cs,cm,old,pure,direct,da,md,dp=map(int,proj[j][:-4])
            pf,mf,vf,hv=proj[j][-4:]
            assert (cr,ca,cs,cm)==(R,A,S,M) and direct<=55113 and md<=14443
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
    assert t==(23346,23108,1266847344,140846708,132431156,1409002,7006550,22732,1846784)
    print("new-only types active raw projected old pure direct direct-active prior-dp",*t)
    print("legacy physically absent 18 rows; 2 witnessed earlier read-only; no old verdict fold or new witness")
    print("distinct cores",len(all_cores))
    h=f"constexpr array<Budget,{len(budgets)}> exactBlocks{{{{\n"+"".join(
        " {"+",".join(str(v) for v in z[:15])+","+",".join(f"0x{v}ULL" for v in z[15:])+"},\n" for z in budgets
    )+"}};\n"+f"constexpr array<int,{len(legacy)}> legacy{{"+",".join(map(str,legacy))+"};\n"
    hb=h.encode()
    (out/"nosquare-witness-budget.hpp").write_bytes(hb)
    print("compiled budget header SHA",sha(hb))

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==7, "usage: freeze_nosquare_witness_packs156_232.py PREFLIGHT SUMMARY SHA_TABLE PROJECTED_INPUTS PROJECTED_OUTPUTS FRESH_LITERAL_INPUTS"
    main(*map(Path,sys.argv[1:]))
