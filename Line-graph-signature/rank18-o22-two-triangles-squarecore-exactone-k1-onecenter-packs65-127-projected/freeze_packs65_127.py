#!/usr/bin/env python3
"""Only slice the already counted original one-center ordinal interval; no hex work."""
from pathlib import Path
from hashlib import sha256
import sys

PLAN="71d46aa9d7968091d2ad93da3af5d46002e9b9cf9ff5de6ceac033b3db319517"
CORES="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
COUNT="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
OPPOSITE="54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66"
DISCOVERY="d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62"
FANROWS="c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd"
PACKS=tuple(p for p in range(65,128) if p!=96)
BLOCKS=tuple(8*p+j for p in PACKS for j in range(8))

def sha(b):
    return sha256(b).hexdigest()

def pin(p,h):
    b=p.read_bytes();assert sha(b)==h,(str(p),h,sha(b))
    return b

def members(blob):
    ret={}
    for line in blob.splitlines(keepends=True):
        if not line.startswith(b"row "):
            continue
        idx=int(line.split()[1])
        assert idx not in ret
        ret[idx]=line
    return ret

def extract(corepath,countpath,opppath,discpath,planpath,out):
    P={};B={}
    for l in pin(planpath,PLAN).decode().splitlines():
        w=l.split()
        if w[0] not in ("pack","logical") or not w[1].isdigit():
            continue
        d=P if w[0]=="pack" else B
        j=int(w[1])
        assert j==len(d)
        d[j]=tuple(map(int,w[2:-2])),tuple(w[-2:]),l
    assert len(P)==128 and len(B)==1024
    core={}
    for line in pin(corepath,CORES).splitlines(keepends=True):
        if not line.startswith(b"g4 core "):
            continue
        g=int(line.split()[2]);assert g==len(core)
        core[g]=line
    assert len(core)==5646
    opposite=members(pin(opppath,OPPOSITE))
    fan=members(pin(discpath,DISCOVERY))
    assert len(opposite)==4661 and len(fan)==55 and opposite.keys().isdisjoint(fan)
    assert sha(b"".join(fan.values()))==FANROWS
    intervals=tuple((8*p*116216//1024,(8*p+8)*116216//1024) for p in PACKS)
    selected={j for lo,hi in intervals for j in range(lo,hi)}
    assert selected==set(range(59015,87162))|set(range(88069,116216))
    kept={}
    excluded={}
    h=sha256()
    globals_rows=original=opposite_seen=fan_seen=0
    with countpath.open("rb") as stream:
        for line in stream:
            h.update(line)
            if not line.startswith(b"row "):
                continue
            r=tuple(map(int,line.split()[1:]))
            idx,ord,gid,T,q,k,sq,pe=r
            assert idx==globals_rows and q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
            globals_rows+=1
            if k!=1:
                continue
            if idx in opposite:
                assert line==opposite[idx]
                opposite_seen+=1
                continue
            if idx in fan:
                assert line==fan[idx]
                fan_seen+=1
            if original in selected:
                (excluded if idx in fan else kept)[original]=(line,r)
            original+=1
    assert h.hexdigest()==COUNT
    assert (globals_rows,original,opposite_seen,fan_seen)==(270896,116216,4661,55)
    assert len(kept)==56260 and len(excluded)==34 and set(kept)|set(excluded)==selected
    assert list(kept)==sorted(kept)
    out.mkdir(exist_ok=False)
    def geometry(group):
        rs=b"".join(l for l,_ in group)
        gids=sorted({r[2] for _,r in group})
        cs=b"".join(core[k] for k in gids)
        return ((len(group),sum(r[7]!=0 for _,r in group),sum(r[6] for _,r in group),
                 sum(r[7] for _,r in group),max(r[7] for _,r in group),len(gids)),rs,cs)
    print("preflight original one-center ordinals [59015,87162) and [88069,116216), only packs 65..127 excluding 96")
    for pos,(_,r) in excluded.items():
        print("exclude fan3",pos,*r[:4])
    totals=[]
    for p in PACKS:
        pnum,phash,pl=P[p]
        start,stop,omitted,*stats=pnum
        assert start==8*p and stop==start+8
        rows=[]
        dropped=0
        for j in range(start,stop):
            bnum,bhash,l=B[j]
            a,e,miss,*want=bnum
            assert (a,e)==(j*116216//1024,(j+1)*116216//1024)
            batch=[kept[k] for k in range(a,e) if k in kept]
            assert e-a-len(batch)==miss==sum(k in excluded for k in range(a,e))
            v,rs,cs=geometry(batch)
            assert v==tuple(want) and (sha(rs),sha(cs))==bhash
            assert v[0]<=114 and v[1]<=114 and v[3]<=490995 and v[4]<=11011 and v[5]<=13
            print(l)
            dropped+=miss
            rows.extend(batch)
        assert dropped==omitted
        v,rs,cs=geometry(rows)
        assert v==tuple(stats) and (sha(rs),sha(cs))==phash
        assert v[0]<=908 and v[1]<=886 and v[3]<=2467625 and v[4]<=11011 and v[5]<=58
        (out/f"pack-{p}-rows.txt").write_bytes(rs)
        (out/f"pack-{p}-cores.txt").write_bytes(cs)
        print(pl)
        totals.append((v[0],v[1],v[2],v[3],omitted,v[5]))
    total=tuple(map(sum,zip(*totals)))
    assert total==(56260,53633,619478860,95385795,34,2548)
    print("preflight-total rows active square postpent exclusions core-incidences",*total)

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==7, "usage: freeze_packs65_127.py cores all-count opposite discovery plan fresh-input-dir"
    extract(*map(Path,sys.argv[1:]))
