#!/usr/bin/env python3
"""Byte-preserving slices from the thirty-eight previously independently replayed counts."""
from pathlib import Path
from hashlib import sha256
import sys

PREFLIGHT_SHA="ef7be89030223ea7cfbd4d47af5403aba20834f22e7864e8071dedee269e003a"
PROJECTED_SUMMARY_SHA="a495ada5ddedd9d18c4e0e171c65fafc8d08a6dc9a0a2b685641c38bd45246e1"
PROJECTED_RECEIPTS_SHA="604b7a1feb8182eed742ae8f1382fea4c5878d801e9645def6d87fd179a882ba"
PACKS=tuple(p for p in range(25,64) if p!=32)
BLOCKS=tuple(8*p+j for p in PACKS for j in range(8))
FAN={53498,76758,87950,88618,95798,115048,120006,120017,124162,125479,125551,125760,131722}
PACK_ROWS={p:(8*p+8)*116216//1024-8*p*116216//1024 for p in PACKS}
for pos in (23074,33121,37733,38007,40815,48889,51352,51359,52940,53566,53598,53692,56484):
    p=next(p for p in PACKS if 8*p*116216//1024<=pos<(8*p+8)*116216//1024)
    PACK_ROWS[p]-=1

def sha(b):
    return sha256(b).hexdigest()

def pin(p,h):
    b=p.read_bytes()
    assert sha(b)==h,(str(p),h,sha(b))
    return b

def interval(j):
    return j*116216//1024,(j+1)*116216//1024

def index(blob):
    B={};P={}
    for l in blob.decode().splitlines():
        w=l.split()
        if w[0] in ("logical","pack") and w[1].isdigit():
            j=int(w[1]);d=P if w[0]=="pack" else B
            assert j not in d
            d[j]=w[2:]
    assert tuple(P)==PACKS and tuple(B)==BLOCKS
    return B,P

def main(preflight,summary,receipts,packed_inputs,packed_outputs,out):
    pre=pin(preflight,PREFLIGHT_SHA)
    subs,pack_specs=index(pre)
    found={}
    for line in pre.decode().splitlines():
        w=line.split()
        if w[:2]==["exclude","fan3"]:
            position,idx,*_=map(int,w[2:])
            assert position not in found
            found[position]=idx
    assert found=={23074:53498,33121:76758,37733:87950,38007:88618,40815:95798,48889:115048,51352:120006,51359:120017,52940:124162,53566:125479,53598:125551,53692:125760,56484:131722}
    cnt,pack_counts=index(pin(summary,PROJECTED_SUMMARY_SHA))
    pins=dict(line.split() for line in pin(receipts,PROJECTED_RECEIPTS_SHA).decode().splitlines())
    assert set(pins)=={f"logical-{j}-hex-final.txt" for j in BLOCKS}|{f"pack-{p}-hex-final.txt" for p in PACKS} and len(pins)==342
    all_ids=[]
    all_cores=set()
    totals=[]
    out.mkdir(exist_ok=False)
    print("block begin end rows active post_square post_pentagon old pure direct direct_active max_direct max_post cores clean_types clean_incidences pre_fold manifest_fold verdict_fold rows_sha cores_sha projected_sha")
    for p in PACKS:
        start,stop,excluded,nr,active,square,post,max_post,core_n=map(int,pack_specs[p][:-2])
        ph,pc=pack_specs[p][-2:]
        packfil=f"pack-{p}-hex-final.txt"
        pack_count=pack_counts[p]
        assert pack_count[-1]==pins[packfil]
        assert start==p*8 and stop==start+8 and nr==PACK_ROWS[p]
        raw=pin(packed_inputs/f"pack-{p}-rows.txt",ph).splitlines(keepends=True)
        cores=pin(packed_inputs/f"pack-{p}-cores.txt",pc).splitlines(keepends=True)
        pack_projection=pin(packed_outputs/packfil,pins[packfil]).splitlines(keepends=True)
        assert len(raw)==nr and len(cores)==core_n and len(pack_projection)==nr+17
        coreids=[int(l.split()[2]) for l in cores]
        assert coreids==sorted(set(coreids))
        all_cores.update(coreids)
        rs=pr=redacted=0
        sub=[]
        for j in range(start,stop):
            a,b,removed,R,A,S,M,T,C=map(int,subs[j][:-2])
            rh,ch=subs[j][-2:]
            assert (a,b)==interval(j) and R==b-a-removed and S==11011*R
            assert R<=114 and A<=114 and M<=496219 and T<=11011 and C<=17
            assert removed==sum(v in found for v in range(a,b))
            cr,ca,cs,cm,old,pure,direct,da,md,dp=map(int,cnt[j][:-4])
            pf,mf,vf,hv=cnt[j][-4:]
            assert (R,A,S,M)==(cr,ca,cs,cm) and direct<=38863 and md<=11011
            near=raw[rs:rs+R]
            proj=pack_projection[pr:pr+R+2]
            rs+=R
            pr+=R+2
            redacted+=removed
            name=f"logical-{j}-hex-final.txt"
            assert pins[name]==hv
            assert pin(packed_outputs/name,hv)==b"".join(proj)
            assert proj[-2]==f"logical {j} rows {R} active {A} square {S} post {M} old {old} pure {pure} direct {direct} direct-active {da} max-direct {md}\n".encode()
            f=proj[-1].decode().split()
            assert len(f)==13 and f[:7]==["folds",str(j),pf,mf,vf,"dp",str(dp)]
            assert f[7::2]==["max-dp/type","clean-types","clean-incidences"]
            clean,inc=int(f[10]),int(f[12])
            rt=[l.split() for l in near]
            pv=[l.split() for l in proj[:-2]]
            assert len(rt)==len(pv)==R
            assert all(len(t)==9 and len(u)==11 and u[0]==b"row" and t==u[:5]+[b"1",b"1"]+u[5:7] for t,u in zip(rt,pv,strict=True))
            assert all(int(u[6])==sum(map(int,u[7:10])) for u in pv)
            assert sum(int(u[6])>0 for u in pv)==A and sum(int(u[9])>0 for u in pv)==da
            assert max(int(u[6]) for u in pv)==T and max(int(u[9]) for u in pv)==md
            assert tuple(sum(int(u[i]) for u in pv) for i in range(5,10))==(S,M,old,pure,direct)
            all_ids.extend(int(t[1]) for t in rt)
            keep={int(t[3]) for t in rt}
            cropped=[l for l in cores if int(l.split()[2]) in keep]
            assert len(cropped)==len(keep)==C and {int(l.split()[2]) for l in cropped}==keep
            for label,blob,h in zip(("rows","cores","projected-receipt"),(near,cropped,proj),(rh,ch,hv),strict=True):
                byt=b"".join(blob)
                assert sha(byt)==h
                (out/f"block{j}-{label}.txt").write_bytes(byt)
            print(j,a,b,R,A,S,M,old,pure,direct,da,md,T,C,clean,inc,pf,mf,vf,rh,ch,hv)
            sub.append((R,A,S,M,old,pure,direct,da,dp))
        assert rs==nr and pr==len(pack_projection)-1 and redacted==excluded
        totals.append(tuple(map(sum,zip(*sub))))
        n,ac,sq,m,x,y,z,dtypes,ndp=totals[-1]
        assert (n,ac,sq,m)==(nr,active,square,post)
        assert list(map(int,pack_count[:-1]))==[n,ac,sq,m,x,y,z,dtypes,core_n,ndp]
        assert pack_projection[-1]==(f"pack {p} rows {n} active {ac} square {sq} post {m} old {x} pure {y}"
                    f" direct {z} direct-active {dtypes} core-decodes {core_n} dp {ndp} expansions 0 witnesses 0\n").encode()
    assert all_ids==sorted(set(all_ids)) and len(all_ids)==34490 and set(all_ids).isdisjoint(FAN)
    merged=tuple(map(sum,zip(*totals)))
    assert merged==(34490,32710,379769390,57296717,52981864,1303593,3011260,29766,1490142)
    print("frozen totals rows active post-square post-pentagon old pure direct direct-active prior-dp",*merged)
    print("original [22698,29054) and [29961,58108), 304 blocks, fan3 exclusions",*sorted(FAN),"distinct core IDs",len(all_cores))

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==7, "usage: freeze_packs25_63_witness.py projected-preflight projected-summary projected-sha-table packed-input-dir packed-output-dir new-witness-input-dir"
    main(*map(Path,sys.argv[1:]))
