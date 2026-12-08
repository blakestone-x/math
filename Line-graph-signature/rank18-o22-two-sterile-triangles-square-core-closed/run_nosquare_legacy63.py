#!/usr/bin/env python3
"""Replay exact literal witnesses for exactly 63 count-only legacy no-square types."""
from pathlib import Path
import resource,subprocess,sys
from freeze_nosquare_legacy63 import CUTS,EXCLUDED,OFFSET,TOTALS,fnv,pin,sha
PREFLIGHT="e72a1f4c700c91470c6267b1e92c84808c57bffa126d04c1a6ec2078ea232b10"
RECEIPTS="8fe706b0d0fd7cdd3be8dfca21d0d05222ed3b259cdee549e07839885d4a8bd6"
HEADER="8b4f3ec62d84faa810ad7b61771743402523b89577b1687f6c3a20b431a18adb"

def limit():
    resource.setrlimit(resource.RLIMIT_AS,(180*1024**2,180*1024**2))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
def main(binary,preflight,inputs,out,pins):
    report=pin(preflight,PREFLIGHT).decode().splitlines()
    pin(inputs/"legacy63-budget.hpp",HEADER)
    specs={};old_rows={};excluded={}
    for l in report:
        x=l.split()
        if x[0]=="block":
            j,*q=map(int,x[1:-3]);assert j not in specs
            specs[j]=q,x[-3:]
        if x[0]=="historical-numeric":
            r=tuple(map(int,x[1:]))
            assert len(r)==9 and r[0] not in old_rows
            old_rows[r[0]]=r
        if x[0]=="excluded":
            i,o,pe,old,pure,direct=map(int,x[1:-1])
            assert i not in excluded and pe==old+pure+direct and x[-1]=="prior-witness-read-only"
            excluded[i]=(o,pe,old,pure,direct)
    assert tuple(specs)==(0,1,2) and tuple(excluded)==EXCLUDED
    assert len(old_rows)==63 and set(old_rows).isdisjoint(excluded) and list(old_rows)==sorted(old_rows)
    rt=pin(pins,RECEIPTS).decode().splitlines()
    checks={int(j):h for j,h in map(str.split,rt)}
    assert len(rt)==len(checks)==3 and tuple(checks)==tuple(specs)
    out.mkdir(exist_ok=False)
    block_totals=[];seen=[];global_cores=set()
    for j,(r,(nf,rh,ch)) in specs.items():
        a,b,n,act,pe,old,pure,direct,da,md,mp,ncores=r
        assert (a,b)==CUTS[j] and b-a==n==act==da==ncores==21
        assert pe<=148372 and direct<=6306 and md<=1654 and old+pure+direct==pe
        rp=inputs/f"literal-{j}-input.txt";cp=inputs/f"literal-{j}-cores.txt"
        rb=pin(rp,rh);cb=pin(cp,ch)
        names=[l.split() for l in rb.decode().splitlines()]
        inrows=[tuple(map(int,x[1:])) for x in names]
        assert all(len(x)==10 and x[0]=="legacy" for x in names)
        assert inrows==list(old_rows.values())[a:b]
        assert fnv(OFFSET,(z for x in inrows for z in x))==int(nf,16)
        assert tuple(map(sum,zip(*(v[5:] for v in inrows))))==(pe,old,pure,direct)
        assert max(v[-1] for v in inrows)==md and max(v[5] for v in inrows)==mp
        cids=[int(l.split()[2]) for l in cb.splitlines()]
        assert cids==sorted({v[2] for v in inrows}) and len(cids)==ncores
        global_cores.update(cids)
        seen.extend(v[0] for v in inrows)
        try:
            got=subprocess.run((str(binary.resolve()),str(j),str(cp),str(rp)),
                               stdout=subprocess.PIPE,timeout=50,preexec_fn=limit,check=True).stdout
        except (subprocess.TimeoutExpired,subprocess.CalledProcessError):
            print(f"Stopped at block {j}; incomplete",file=sys.stderr,flush=True);raise
        lines=got.decode().splitlines()
        fresh=[l.split() for l in lines if l.startswith("fresh-row ")]
        audits=[l for l in lines if l.startswith("literal type ")]
        assert len(lines)==28 and len(fresh)==n and len(audits)==2
        for w,x in zip(fresh,inrows,strict=True):
            assert len(w)==11 and tuple(map(int,w[1:-1]))==x and 0<=int(w[-1],16)<2**64
        assert audits==[f"literal type {inrows[i][0]} active index {i} raw 54264" for i in (0,10)]
        assert [l for l in lines[:-5] if not l.startswith("fresh-row ")]==audits
        assert lines[-5]==f"block {j} selection positions {a} {b} rows {n} zero rows 0 active expansions {act} all rebuilds {n} cores {ncores}"
        assert lines[-4]==f"raw {54264*n} post-pentagon {pe} literal geometric masks {pe} old-hex {old} pure-hex {pure} direct {direct} direct active {da} max-direct {md}"
        dsu=count=0
        for x in inrows:
            end=count+x[-1]
            if end>count: dsu+=1+(end-1)//4093-count//4093
            count=end
        assert count==direct
        w=lines[-3].split()
        assert len(w)==18 and w[:6]==["witnessed",str(direct),"DSU",str(dsu),"greedy","trials"]
        assert w[7:9]==["greedy","steps"] and w[10:11]==["fallback"] and w[12:14]==["exact","nodes"] and w[15:17]==["witness","digest"]
        trials,steps,fall,nodes=map(int,(w[6],w[9],w[11],w[14]))
        assert trials>=direct and steps>=trials and 0<=fall<=direct and fall<=nodes<=2_000_000
        wc=w[-1];assert 0<=int(wc,16)<2**64
        c=lines[-2].split()
        assert c[:3]==["active","clean-hex","types"] and c[4:6]==["clean-hex","incidences"] and 0<=int(c[3])<=act and int(c[6])>=int(c[3])
        f=lines[-1].split()
        assert len(f)==14 and f[:5]==["literal","raw","108528","DP","calls"] and f[6:9]==["fresh","row","digest"] and f[10:13]==["fresh","verdict","digest"]
        dp=int(f[5]);rd,vd=f[9],f[13]
        assert 0<dp<=1_000_000 and 0<=int(vd,16)<2**64
        assert int(rd,16)==fnv(OFFSET,(v for w,x in zip(fresh,inrows,strict=True) for v in (*x,int(w[-1],16))))
        h=sha(got)
        assert h==checks[j],(j,h)
        (out/f"literal-{j}-fresh.txt").write_bytes(got)
        block=(n,act,pe,old,pure,direct,da,dsu,108528,trials,steps,dp,ncores,fall,nodes)
        block_totals.append(block)
        print("block",j,*block,"fresh-row-fold",rd,"fresh-verdict-fold",vd,"witness-fold",wc,"receipt",h)
    assert seen==list(old_rows) and len(global_cores)==63
    total=tuple(map(sum,zip(*block_totals)))
    assert total[:7]==(63,63,*TOTALS,63)
    expected=(63,63,378342,362221,3039,13082,63,64,325584,13082,303461,4965,63,0,0)
    assert total==expected
    print("columns rows active masks old pure direct direct-active DSU raw greedy tries-steps DP core-incidences fallback nodes")
    print("legacy-63-fresh-only",*total)
    print("six legacy witness rows absent; no prior projected fold used or fabricated")
if __name__=="__main__":
    assert __debug__ and len(sys.argv)==6,"usage: runner VERIFIER PREFLIGHT INPUTS FRESH_RECEIPTS RECEIPT_SHA"
    main(*map(Path,sys.argv[1:]))
