#!/usr/bin/env python3
"""Extract only three already projected packs, with exact per-block input SHA-256 pins."""
import hashlib
import sys
from pathlib import Path

PLAN_SHA="71d46aa9d7968091d2ad93da3af5d46002e9b9cf9ff5de6ceac033b3db319517"
COUNT_SHA="20c64d39a505274ac332af1118e8f338ce977bf2730c024b355dac286466f3d2"
PACKS=(0,32,96)
BLOCKS=tuple(8*p+s for p in PACKS for s in range(8))
PRIOR64_ROWS="ff9121928c2579141575a958311b3101a6345f6acc52d6243b1155749fed7ce1"

def sha(b):
    return hashlib.sha256(b).hexdigest()

def pin(p,h):
    x=p.read_bytes()
    assert sha(x)==h, (str(p),h,sha(x))
    return x

def interval(j):
    return j*116216//1024,(j+1)*116216//1024

def extract(plan, count, src, dst):
    P={};Q={};PP={};QQ={}
    for t in map(str.split,pin(plan,PLAN_SHA).decode().splitlines()):
        if t[:1]==["logical"] and t[1].isdigit():
            j=int(t[1]);assert j not in P
            P[j]=t[2:]
        if t[:1]==["pack"] and t[1].isdigit():
            j=int(t[1]);assert j not in PP
            PP[j]=t[2:]
    for t in map(str.split,pin(count,COUNT_SHA).decode().splitlines()):
        if t[:1]==["logical"] and t[1].isdigit():
            j=int(t[1]);assert j not in Q
            Q[j]=t[2:]
        if t[:1]==["pack"] and t[1].isdigit():
            j=int(t[1]);assert j not in QQ
            QQ[j]=t[2:]
    assert len(P)==1024 and len(Q)==32 and len(PP)==128 and sorted(QQ)==[0,32,64,96]
    lines=[]
    checked=[]
    unions={}
    prior=pin(src/"pack-64-rows.txt",PRIOR64_ROWS)
    assert sha(prior)==PP[64][-2]
    assert len(prior.splitlines())==907
    val64=[int(r.split()[1]) for r in prior.splitlines()]
    assert val64==sorted(set(val64))
    dst.mkdir(exist_ok=False)
    for pack in PACKS:
        ph=PP[pack]
        qh=QQ[pack]
        base,end=8*pack,8*pack+8
        active=int(qh[1])
        pe=int(qh[3])
        old,pure,direct,da=map(int,qh[4:8])
        nr=int(qh[0])
        core_count=int(qh[8])
        assert list(map(int,ph[:-2]))==[base,end,0,nr,active,11011*nr,pe,11011,core_count]
        prow=pin(src/f"pack-{pack}-rows.txt",ph[-2]).splitlines(keepends=True)
        core=pin(src/f"pack-{pack}-cores.txt",ph[-1]).splitlines(keepends=True)
        pv=pin(src/f"pack-{pack}-hex-final.txt",qh[-1]).splitlines(keepends=True)
        assert len(prow)==907==nr and len(core)==core_count and pv[-1].startswith(f"pack {pack} ".encode())
        gids=[int(l.split()[2]) for l in core]
        assert gids==sorted(set(gids))
        packids=[int(l.split()[1]) for l in prow]
        assert packids==sorted(set(packids))
        unions[pack]=packids
        a0,_=interval(base)
        for j in range(base,end):
            a,b=interval(j)
            size=b-a
            delta=a-a0
            newrows=prow[delta:delta+size]
            offset=delta+2*(j-base)
            receipt=pv[offset:offset+size+2]
            pr,pq=P[j],Q[j]
            start,stop,no_fan,typ,act,sq,post,max_post,num_core=map(int,pr[:-2])
            assert start==a and stop==b and typ==size and no_fan==0 and sq==11011*size
            qt,qa,qs,qp,qo,qu,qd,qda,qmd,qdp=map(int,pq[:10])
            assert (typ,act,sq,post)==(qt,qa,qs,qp)
            fold_p,fold_m,fold_v,receipt_sha=pq[10:]
            assert 0<typ<=114 and act<=113 and post<=347018 and qd<=18709 and qmd<=3354
            assert receipt[-2]==f"logical {j} rows {typ} active {act} square {sq} post {post} old {qo} pure {qu} direct {qd} direct-active {qda} max-direct {qmd}\n".encode()
            f=receipt[-1].decode().split()
            assert f[:7]==["folds",str(j),fold_p,fold_m,fold_v,"dp",str(qdp)]
            assert f[7]=="max-dp/type" and f[9]=="clean-types" and f[11]=="clean-incidences" and len(f)==13
            n_clean,n_inc=int(f[10]),int(f[12])
            arr=[line.split() for line in newrows]
            vv=[line.split() for line in receipt[:-2]]
            assert len(arr)==len(vv)==typ
            assert all(s[:5]+[b"1",b"1"]+s[5:7]==r and len(s)==11 and len(r)==9 and s[0]==b"row"
                       for r,s in zip(arr,vv,strict=True))
            assert all(int(s[6])==sum(int(x) for x in s[7:10]) for s in vv)
            assert max(int(s[6]) for s in vv)==max_post and max(int(s[9]) for s in vv)==qmd
            keep={int(r[3]) for r in arr}
            records=[x for x in core if int(x.split()[2]) in keep]
            assert len(records)==len(keep)==num_core and {int(x.split()[2]) for x in records}==keep
            for label, data, h in zip(("rows","cores","projected-receipt"),
                   (newrows, records, receipt), (*pr[-2:],receipt_sha),strict=True):
                raw=b"".join(data)
                assert sha(raw)==h
                (dst/f"block{j}-{label}.txt").write_bytes(raw)
            checked.append((j,typ,act,post,qo,qu,qd,qda))
            lines.append((j,a,b,typ,act,sq,post,qo,qu,qd,qda,qmd,max_post,num_core,
                          n_clean,n_inc,fold_p,fold_m,fold_v,*pr[-2:],receipt_sha))
        this=checked[-8:]
        got=tuple(map(sum,zip(*(x[1:] for x in this))))
        assert got==(nr,active,pe,old,pure,direct,da)
    assert tuple(x[0] for x in lines)==BLOCKS
    t=tuple(map(sum,zip(*(x[1:] for x in checked))))
    assert t==(2721,2546,2940185,2665178,82621,192386,2271)
    comb=[v for p in (0,32,64,96) for v in (val64 if p==64 else unions[p])]
    assert len(comb)==3628 and comb==sorted(set(comb))
    print("block begin end rows active post_square post_pentagon old pure direct direct_active max_direct max_post cores clean_types clean_incidences pre_fold manifest_fold verdict_fold rows_sha cores_sha projected_sha")
    for v in lines:
        print(*v)
    print("new",*t)
    print("three fixed packs only, original intervals and SHA-matched projected geometry; prior pack64 rows read-only for disjointness")

if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("freezing requires assertions")
    if len(sys.argv)!=5:
        sys.exit("usage: freeze_three_packs.py pinned-plan pinned-count-summary prior-packed-output fresh-frozen-directory")
    extract(*map(Path,sys.argv[1:]))
