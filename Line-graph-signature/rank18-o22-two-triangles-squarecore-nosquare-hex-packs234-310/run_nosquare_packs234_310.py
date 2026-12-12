#!/usr/bin/env python3
"""Run only only adaptive no-square projected packs 234 through 310, one bounded worker at a time."""
from pathlib import Path
import resource
import subprocess
import sys
from freeze_nosquare_packs234_310 import BLOCKS,PACKS,I,J,LEGACY_SCOPE,NEW_ROWS,pin,sha

PREFLIGHT_SHA="2a5e6287c6aec84b6c23c22e367a335d6770001d2182ea11bb16ce1b8fa69e9a"
RECEIPTS_SHA="049ba35a7bc0afd66882f3c4d3de0d679dc4adc434f63a12f75c1079ace0d500"

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(180*1024**2,180*1024**2))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))

def fold(z,values):
    for x in values:
        for _ in range(8):
            z=((z^(x&255))*0x100000001b3)&((1<<64)-1)
            x>>=8
    return z

def main(exe,preflight,inputs,out,receipt_pins):
    P={};B={};origp={};origb={};legacy={}
    for l in pin(preflight,PREFLIGHT_SHA).decode().splitlines():
        t=l.split()
        if t[0] in ("pack","logical","original-pack","original-logical"):
            j=int(t[1]);d={"pack":P,"logical":B,"original-pack":origp,"original-logical":origb}[t[0]]
            assert j not in d
            d[j]=(tuple(map(int,t[2:-2])),tuple(t[-2:]))
        if t[0]=="legacy":
            i,o,g,T,cl,pe,old,pure,direct,witness=map(int,t[1:-1])
            raw=f"row {i} {o} {g} {T} {cl} {pe}\n".encode()
            assert sha(raw)==t[-1] and i not in legacy and bool(witness)==(i in {87096,90584})
            assert pe==old+pure+direct
            legacy[i]=(o,pe,old,pure,direct,bool(witness),raw)
    assert tuple(P)==tuple(origp)==PACKS and tuple(B)==tuple(origb)==BLOCKS
    assert len(legacy)==17 and sum(x[-2] for x in legacy.values())==2
    legacy_file=pin(inputs/"legacy.txt",LEGACY_SCOPE)
    assert legacy_file=="".join(" ".join(map(str,(i,*v[:-1])))+"\n" for i,v in legacy.items()).encode()
    assert sha((inputs/"nosquare-budget.hpp").read_bytes())=="123e0ca78ad23279e0618186fe416c38bfa5c4573da93a706333a905ee3fae40"
    e=[s.split() for s in pin(receipt_pins,RECEIPTS_SHA).decode().splitlines()]
    expected={name:h for name,h in e}
    assert len(e)==len(expected)==452
    assert set(expected)=={f"logical-{j}-hex-final.txt" for j in BLOCKS}|{f"pack-{p}-hex-final.txt" for p in PACKS}
    out.mkdir(exist_ok=False)
    total=[];seen=set();all_ids=[];all_bytes=[];seen_old=set()
    print("logical id rows active raw-21choose6 post-pentagon old pure direct direct-active max-direct dp pre-fold manifest-fold verdict-fold receipt-sha256")
    for p in PACKS:
        spec,hs=P[p]
        start,stop,excluded,n,act,sq,post,per_type,nc=spec
        assert start<stop<=start+8 and n<=384 and act<=380 and post<=2198467 and nc<=29 and per_type<=54264
        pp=inputs/f"pack-{p}-rows.txt"; cp=inputs/f"pack-{p}-cores.txt"
        rows=pin(pp,hs[0]).splitlines(keepends=True)
        corelines=pin(cp,hs[1]).splitlines(keepends=True)
        coredata={int(l.split()[2]):l for l in corelines}
        assert len(rows)==n and len(corelines)==len(coredata)==nc
        rr=[tuple(map(int,r.split()[1:])) for r in rows]
        assert all(len(x)==6 and 0<=x[4]<=7 and 0<=x[5]<=54264 for x in rr)
        basic,orig=origp[p]
        _,_,_,orig_n,orig_a,orig_s,orig_m,orig_one,orig_c=basic
        ids=[x[0] for x in rr]
        assert ids==sorted(set(ids)) and not set(ids)&legacy.keys()
        all_ids.extend(ids);all_bytes.extend(rows)
        origin_id=[]; origin_stream=[]
        cur=0;local={}
        for j in range(start,stop):
            expect,hh=B[j]
            a,e,x,R,A,S,M,Y,C=expect
            omitted=[i for i in range(a,e) if i in legacy]
            assert x==len(omitted) and R==e-a-x and R<=96 and A<=96 and M<=399989 and Y<=54264 and C<=12
            assert not seen_old.intersection(omitted);seen_old.update(omitted)
            base,original=origb[j]
            assert base[:7]==(a,e,0,R+x,A+x,S+54264*x,M+sum(legacy[i][1] for i in omitted))
            assert base[7:]==(max([Y]+[legacy[i][1] for i in omitted]),C)
            fromrows=rr[cur:cur+R]
            assert [r[0] for r in fromrows]==[i for i in range(a,e) if i not in legacy]
            gd=sorted({r[2] for r in fromrows})
            assert original[1]==hh[1] and len(gd)==C and sha(b"".join(coredata[g] for g in gd))==hh[1]
            raw=b"".join(rows[cur:cur+R])
            assert sha(raw)==hh[0]
            original_rows=dict(zip((r[0] for r in fromrows),rows[cur:cur+R]))
            original_rows.update({i:legacy[i][-1] for i in omitted})
            assert sorted(original_rows)==list(range(a,e))
            rstr=b"".join(original_rows[i] for i in range(a,e))
            assert sha(rstr)==original[0]
            origin_id.extend(omitted);origin_stream.append(rstr)
            assert (len(fromrows),sum(r[5]>0 for r in fromrows),54264*len(fromrows),
                    sum(r[5] for r in fromrows),max(r[5] for r in fromrows))==(R,A,S,M,Y)
            cur+=R
            local[j]=fromrows
        assert cur==n and sum(B[j][0][2] for j in local)==excluded==len(origin_id)
        assert [sum(B[j][0][k] for j in local) for k in (3,4,5,6)]==[n,act,sq,post]
        assert (orig_n,orig_a,orig_s,orig_m,orig_one,orig_c)==(n+excluded,act+excluded,sq+excluded*54264,post+sum(legacy[i][1] for i in origin_id),max([per_type]+[legacy[i][1] for i in origin_id]),nc)
        assert sha(b"".join(origin_stream))==orig[0] and orig[1]==hs[1]
        try:
            res=subprocess.run([str(exe.resolve()),str(p),str(cp.resolve()),str(pp.resolve())],
                               stdout=subprocess.PIPE,timeout=50,check=True,preexec_fn=limits)
        except (subprocess.TimeoutExpired,subprocess.CalledProcessError):
            print(f"Stopped at pack {p}; incomplete",file=sys.stderr,flush=True)
            raise
        parts=res.stdout.splitlines(keepends=True)
        assert len(parts)==n+2*(stop-start)+1
        pos=0;po=pu=pd=pda=pdp=0
        for j,G in local.items():
            _,_,Xj,R,A,S,M,Y,C=B[j][0]
            begin=pos
            old=pure=direct=da=md=0
            pre=man=0xcbf29ce484222325
            for x in G:
                w=parts[pos].split();pos+=1
                assert len(w)==11 and w[0]==b"row"
                row=tuple(map(int,w[1:-1]));f=int(w[-1],16)
                assert row[:6]==(x[0],x[1],x[2],x[3],54264,x[5])
                assert min(row[6:])>=0 and sum(row[6:])==x[5]
                if x[5]==0:
                    assert f==0xcbf29ce484222325
                old+=row[6];pure+=row[7];direct+=row[8];da+=row[8]!=0;md=max(md,row[8])
                pre=fold(pre,x);man=fold(man,(*row,f))
            assert parts[pos].decode().strip()==(f"logical {j} rows {R} active {A} raw {S} post {M}"
                    f" old {old} pure {pure} direct {direct} direct-active {da} max-direct {md}")
            v=parts[pos+1].decode().split()
            assert len(v)==13 and v[:4]==["folds",str(j),f"{pre:x}",f"{man:x}"]
            assert v[5::2]==["dp","max-dp/type","clean-types","clean-incidences"]
            assert 0<=int(v[4],16)<2**64
            dp,dpt,clean,inc=map(int,v[6::2])
            assert 0<dp<=1_000_000 and 0<dpt<=100_000 and 0<=clean<=A and inc>=clean
            pos+=2
            b=b"".join(parts[begin:pos]);h=sha(b)
            name=f"logical-{j}-hex-final.txt"
            assert h==expected[name],(name,h)
            (out/name).write_bytes(b)
            print("logical",j,R,A,S,M,old,pure,direct,da,md,dp,*v[2:5],h,flush=True)
            po+=old;pu+=pure;pd+=direct;pda+=da;pdp+=dp
            assert j not in seen;seen.add(j)
        assert pos==len(parts)-1 and po+pu+pd==post
        assert parts[-1].decode().strip()==(f"pack {p} rows {n} active {act} raw {sq} post {post} old {po} pure {pu}"
                         f" direct {pd} direct-active {pda} core-decodes {nc} dp {pdp} expansions 0 witnesses 0")
        name=f"pack-{p}-hex-final.txt";h=sha(res.stdout)
        assert h==expected[name],(name,h)
        (out/name).write_bytes(res.stdout)
        result=(n,act,sq,post,po,pu,pd,pda,nc,pdp)
        total.append(result)
        print("pack",p,*result,h,flush=True)
    assert seen==set(BLOCKS) and seen_old==legacy.keys()
    assert all_ids==[i for i in range(I,J) if i not in legacy]
    assert sha(b"".join(all_bytes))==NEW_ROWS
    merged=tuple(map(sum,zip(*total)))
    assert merged[:4]==(22743,22428,22743*54264,135301273) and merged[8]==1040
    expected_totals=(22743,22428,1234126152,135301273,127132398,1381265,6787610,21948,1040,1907738)
    assert merged==expected_totals
    print("total-new",*merged)
    cstats=tuple(sum(v[i] for v in legacy.values()) for i in (1,2,3,4))
    print("legacy read-only rows active post old pure direct witnessed-rows",len(legacy),len(legacy),*cstats,sum(v[-2] for v in legacy.values()))
    assert cstats[0]==74505
    print("authorized scope including read-only legacy rows active raw projected old pure direct direct-active",
          merged[0]+len(legacy),merged[1]+len(legacy),merged[2]+54264*len(legacy),
          *[merged[3+k]+cstats[k] for k in range(4)],merged[7]+sum(v[4]>0 for v in legacy.values()))
    print("no-square packs 234..310 only, 375 adaptive blocks; no computed overlap; expansions 0 witnesses 0")

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==6, "usage: run_nosquare_packs234_310.py executable preflight-hash-report frozen-input-dir fresh-output-dir receipt-sha-manifest"
    main(*map(Path,sys.argv[1:]))
