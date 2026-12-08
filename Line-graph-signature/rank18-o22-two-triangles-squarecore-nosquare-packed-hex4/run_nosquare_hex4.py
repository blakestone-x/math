#!/usr/bin/env python3
"""Run only the four adaptive no-square projected packs, one bounded worker at a time."""
from pathlib import Path
import resource
import subprocess
import sys
from freeze_nosquare_hex4 import BLOCKS,PACKS,pin,sha

PREFLIGHT_SHA="92c4843f6e43e55f028e7d84b23b5c5d558f573682190381e72fed589167853e"
RECEIPTS_SHA="7ad134f1232533669bd061a88955c66cc63e1fe72f9e7143ce077eab974d98bb"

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
    P={};B={};origp={};origb={};legacy_raw=b'row 0 0 0 9 3 54\n';legacy_seen=0
    for l in pin(preflight,PREFLIGHT_SHA).decode().splitlines():
        t=l.split()
        if t[0] in ("pack","logical"):
            j=int(t[1]);d=P if t[0]=="pack" else B
            assert j not in d
            d[j]=(tuple(map(int,t[2:-2])),tuple(t[-2:]))
        if t[0] in ("original-pack","original-logical"):
            q=origp if t[0]=="original-pack" else origb
            q[int(t[1])]=(tuple(map(int,t[2:-2])),tuple(t[-2:]))
        if t[:2]==["legacy","row"] and t[2]=="0":
            assert l=="legacy row 0 global 0 core 0 T 9 clean-pentagons 3 post-pentagon 54 old 46 pure 0 direct 8 witnessed-by-prior"
            legacy_seen+=1
    assert tuple(P)==tuple(PACKS) and tuple(B)==tuple(BLOCKS)
    assert legacy_seen==1 and tuple(origp)==tuple(PACKS) and tuple(origb)==tuple(BLOCKS)
    e=[s.split() for s in pin(receipt_pins,RECEIPTS_SHA).decode().splitlines()]
    expected={name:h for name,h in e}
    assert len(e)==len(expected)==22
    assert set(expected)=={f"logical-{j}-hex-final.txt" for j in BLOCKS}|{f"pack-{p}-hex-final.txt" for p in PACKS}
    out.mkdir(exist_ok=False)
    total=[];seen=set();all_ids=[]
    print("logical id rows active raw-21choose6 post-pentagon old pure direct direct-active max-direct dp pre-fold manifest-fold verdict-fold receipt-sha256")
    for p in PACKS:
        spec,hs=P[p]
        start,stop,excluded,n,act,sq,post,per_type,nc=spec
        assert start<stop<=start+8 and n<=384 and act<=383 and post<=1955235 and nc<=30 and per_type<=54264
        pp=inputs/f"pack-{p}-rows.txt"; cp=inputs/f"pack-{p}-cores.txt"
        rows=pin(pp,hs[0]).splitlines(keepends=True)
        corelines=pin(cp,hs[1]).splitlines(keepends=True)
        coredata={int(l.split()[2]):l for l in corelines}
        assert len(rows)==n and len(corelines)==len(coredata)==nc
        rr=[tuple(map(int,r.split()[1:])) for r in rows]
        assert all(len(x)==6 and 0<=x[4]<=7 and 0<=x[5]<=54264 for x in rr)
        basic,orig=origp[p]
        assert basic==(start,stop,0,n+(p==0),act+(p==0),sq+54264*(p==0),post+54*(p==0),per_type,nc)
        assert sha((legacy_raw if p==0 else b"")+b"".join(rows))==orig[0] and orig[1]==hs[1]
        ids=[x[0] for x in rr]
        assert ids==sorted(set(ids)) and 0 not in ids
        all_ids.extend(ids)
        cur=0;local={}
        for j in range(start,stop):
            expect,hh=B[j]
            a,e,x,R,A,S,M,Y,C=expect
            assert x==int(j==0) and R==e-a-x and R<=96 and A<=96 and M<=397973 and Y<=54264 and C<=13
            base,original=origb[j]
            assert base==(a,e,0,R+x,A+x,S+54264*x,M+54*x,Y,C)
            fromrows=rr[cur:cur+R]
            gd=sorted({r[2] for r in fromrows})
            assert len(gd)==C and sha(b"".join(coredata[g] for g in gd))==hh[1]
            raw=b"".join(rows[cur:cur+R])
            assert sha(raw)==hh[0]
            assert sha((legacy_raw if j==0 else b"")+raw)==original[0] and original[1]==hh[1]
            assert (len(fromrows),sum(r[5]>0 for r in fromrows),54264*len(fromrows),
                    sum(r[5] for r in fromrows),max(r[5] for r in fromrows))==(R,A,S,M,Y)
            cur+=R
            local[j]=fromrows
        assert cur==n and sum(B[j][0][2] for j in local)==excluded
        assert [sum(B[j][0][k] for j in local) for k in (3,4,5,6)]==[n,act,sq,post]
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
    assert seen==set(BLOCKS) and all_ids==sorted(set(all_ids)) and len(all_ids)==1156
    merged=tuple(map(sum,zip(*total)))
    assert merged==(1156,1148,62729184,6472698,6137947,60843,273908,1134,52,95258)
    print("total-new",*merged)
    print("legacy read-only row 0 global 0 core 0 centers 9 postpent 54 old 46 pure 0 direct 8 already witnessed")
    print("pilot including legacy rows active raw projected old pure direct direct-active",
          merged[0]+1,merged[1]+1,merged[2]+54264,merged[3]+54,merged[4]+46,merged[5],merged[6]+8,merged[7]+1)
    print("no-square packs 0/77/155/233 only, 18 adaptive blocks, no computed overlap; expansions 0 witnesses 0")

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==6, "usage: run_nosquare_hex4.py executable preflight-hash-report frozen-input-dir fresh-output-dir receipt-sha-manifest"
    main(*map(Path,sys.argv[1:]))
