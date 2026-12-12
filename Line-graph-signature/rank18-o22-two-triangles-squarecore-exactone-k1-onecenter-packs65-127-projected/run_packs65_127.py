#!/usr/bin/env python3
"""Run only the 62 frozen projected packs, one bounded worker at a time."""
from pathlib import Path
import resource
import subprocess
import sys
from freeze_packs65_127 import BLOCKS,PACKS,pin,sha

PREFLIGHT_SHA="a75e89607d7c8023a7f6d504eae33b642f4225c195c5f40674d3b69474336b77"
RECEIPTS_SHA="6ca14d8009376155665567388fd9ab246879923730e42497d0a0df297201dc9a"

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
    P={};B={};X={}
    for l in pin(preflight,PREFLIGHT_SHA).decode().splitlines():
        t=l.split()
        if t[0] in ("pack","logical"):
            j=int(t[1]);d=P if t[0]=="pack" else B
            assert j not in d
            d[j]=(tuple(map(int,t[2:-2])),tuple(t[-2:]))
        if t[:2]==["exclude","fan3"]:
            pos,idx,*unused=map(int,t[2:])
            assert pos not in X
            X[pos]=idx
    assert tuple(P)==tuple(PACKS) and tuple(B)==tuple(BLOCKS)
    assert X=={59263: 138303, 59754: 139387, 62849: 146484, 63127: 147083, 66616: 154588, 71902: 166500, 74431: 172406, 75842: 175265, 76010: 175671, 79190: 182760, 83780: 193134, 89675: 206767, 91589: 211452, 92033: 212475, 92165: 212809, 95409: 220335, 99255: 229793, 99289: 229871, 103464: 240327, 106930: 248853, 106947: 248892, 107397: 250136, 107429: 250208, 107493: 250352, 107525: 250425, 108260: 252100, 108720: 253149, 110709: 257658, 111409: 259238, 111532: 259530, 113268: 263784, 113995: 265477, 114668: 267196, 114700: 267268}
    e=[s.split() for s in pin(receipt_pins,RECEIPTS_SHA).decode().splitlines()]
    expected={name:h for name,h in e}
    assert len(e)==len(expected)==558
    assert set(expected)=={f"logical-{j}-hex-final.txt" for j in BLOCKS}|{f"pack-{p}-hex-final.txt" for p in PACKS}
    out.mkdir(exist_ok=False)
    total=[];seen=set();all_ids=[]
    print("logical id rows active post-square post-pentagon old pure direct direct-active max-direct dp pre-fold manifest-fold verdict-fold receipt-sha256")
    for p in PACKS:
        spec,hs=P[p]
        start,stop,excluded,n,act,sq,post,per_type,nc=spec
        assert start==p*8 and stop==start+8 and n<=908 and act<=886 and post<=2467625 and nc<=58 and per_type<=11011
        pp=inputs/f"pack-{p}-rows.txt"; cp=inputs/f"pack-{p}-cores.txt"
        rows=pin(pp,hs[0]).splitlines(keepends=True)
        corelines=pin(cp,hs[1]).splitlines(keepends=True)
        coredata={int(l.split()[2]):l for l in corelines}
        assert len(rows)==n and len(corelines)==len(coredata)==nc
        rr=[tuple(map(int,r.split()[1:])) for r in rows]
        ids=[x[0] for x in rr]
        assert ids==sorted(set(ids)) and set(ids).isdisjoint(X.values())
        all_ids.extend(ids)
        cur=0;local={}
        for j in range(start,stop):
            expect,hh=B[j]
            a,e,x,R,A,S,M,Y,C=expect
            assert (a,e)==(j*116216//1024,(j+1)*116216//1024)
            assert R==e-a-x and R<=114 and A<=114 and M<=490995 and Y<=11011 and C<=13
            assert x==sum(pos in X for pos in range(a,e))
            fromrows=rr[cur:cur+R]
            gd=sorted({r[2] for r in fromrows})
            assert len(gd)==C and sha(b"".join(coredata[g] for g in gd))==hh[1]
            assert sha(b"".join(rows[cur:cur+R]))==hh[0]
            assert (len(fromrows),sum(r[7]>0 for r in fromrows),sum(r[6] for r in fromrows),
                    sum(r[7] for r in fromrows),max(r[7] for r in fromrows))==(R,A,S,M,Y)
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
        assert len(parts)==n+17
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
                assert row[:6]==(x[0],x[1],x[2],x[3],x[6],x[7])
                assert min(row[6:])>=0 and sum(row[6:])==x[7]
                if x[7]==0:
                    assert f==0xcbf29ce484222325
                old+=row[6];pure+=row[7];direct+=row[8];da+=row[8]!=0;md=max(md,row[8])
                pre=fold(pre,x);man=fold(man,(*row,f))
            assert parts[pos].decode().strip()==(f"logical {j} rows {R} active {A} square {S} post {M}"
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
        assert parts[-1].decode().strip()==(f"pack {p} rows {n} active {act} square {sq} post {post} old {po} pure {pu}"
                         f" direct {pd} direct-active {pda} core-decodes {nc} dp {pdp} expansions 0 witnesses 0")
        name=f"pack-{p}-hex-final.txt";h=sha(res.stdout)
        assert h==expected[name],(name,h)
        (out/name).write_bytes(res.stdout)
        result=(n,act,sq,post,po,pu,pd,pda,nc,pdp)
        total.append(result)
        print("pack",p,*result,h,flush=True)
    assert seen==set(BLOCKS) and all_ids==sorted(set(all_ids)) and len(all_ids)==56260
    merged=tuple(map(sum,zip(*total)))
    assert merged==(56260,53633,619478860,95385795,88550353,2077554,4757888,49250,2548,2409924)
    print("total",*merged)
    print("packs 65..127 excluding 96 only, 496 logical blocks, 34 exact fan3 exclusions, expansions 0 witnesses 0")

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==6, "usage: run_packs65_127.py executable preflight-hash-report frozen-input-dir fresh-output-dir receipt-sha-manifest"
    main(*map(Path,sys.argv[1:]))
