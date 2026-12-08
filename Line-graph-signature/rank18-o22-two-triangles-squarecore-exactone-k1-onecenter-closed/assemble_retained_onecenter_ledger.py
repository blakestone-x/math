#!/usr/bin/env python3
"""Read-only proof ledger. Never invokes a count, graph expansion or matching worker."""
import re
import sys
from hashlib import sha256
from pathlib import Path
from freeze_packs65_127_witness import pin,sha,interval

PLAN="71d46aa9d7968091d2ad93da3af5d46002e9b9cf9ff5de6ceac033b3db319517"
CORE="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
ROWS="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
OPPOSITE="54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66"
DISCOVERY="d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62"
FANROWS="c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd"
def blocks(packs):
    return {8*p+j for p in packs for j in range(8)}
# Proof descriptors: aggregate SHA, valid groups. The singleton receipt is handled separately.
SOURCES={
 "early3":("three-packs-final.txt","977fe0d3c18a2a370dab90c00661b336db151067777c8511aa27b9a8c5def4be",blocks((0,32,96))),
 "pack64seven":("pack64-seven-final.txt","29289aebca3afd5b366aef5e6360cdb0a04609e939cda83bc0ab44407c3ae579",blocks((64,))-{518}),
 "block518":("block518-witness-final.txt","74e19d9c45e46e8eb5c01573dacdcd10fcd896e26afed01ce904cbf2faa6bb00",{518}),
 "packs1-8":("packs1-8-witness-final.txt","a39acb6933f1adc91c86a5d01187a252b01b724dee217606641a61ea8bd7aad9",blocks(range(1,9))),
 "packs9-24":("packs9-24-witness-final.txt","c27a04a8ea241c7c2057323315e35f1a1ddffed4f3f4e6531a74bb8252ad4b05",blocks(range(9,25))),
 "packs25-63":("packs25-63-witness-final.txt","e98c96fc57d2d927bad30ad48d37712ac3567e8d495d76c538dab892c11ddf5b",blocks(p for p in range(25,64) if p!=32)),
 "packs65-127":("packs65-127-witness-final.txt","381b7ddf0fbdfe0ec40f5fb769df6051648d154c3a194477a34dfef70b61063e",blocks(p for p in range(65,128) if p!=96)),
}
GROUP_OUTPUT_KEYS="rows active square masks old pure direct direct_types DSU raw core_incidences"
COLS=GROUP_OUTPUT_KEYS.split()

def parse_plan(path):
    B={};P={}
    for l in pin(path,PLAN).decode().splitlines():
        t=l.split()
        if t[0] in ("logical","pack") and t[1].isdigit():
            j=int(t[1]); d=B if t[0]=="logical" else P
            assert j==len(d)
            d[j]=(tuple(map(int,t[2:-2])),tuple(t[-2:]))
    assert tuple(B)==tuple(range(1024)) and tuple(P)==tuple(range(128))
    for j,(vals,_) in B.items():
        a,b,removed,n,active,sq,m,mx,cores=vals
        assert (a,b)==interval(j) and b-a==n+removed and active<=n and sq==11011*n and mx<=11011
        if j:
            assert B[j-1][0][1]==a
    assert B[0][0][0]==0 and B[1023][0][1]==116216
    for p,(v,_) in P.items():
        a,b,removed,n,active,sq,m,mx,ci=v
        assert a==8*p and b==a+8
        z=[B[j][0] for j in range(a,b)]
        assert [sum(r[k] for r in z) for k in [2,3,4,5,6]]==[removed,n,active,sq,m]
    return B,P

def original_id_check(B,corepath,rows,opp,disc):
    def lines(file,h,prefix,key):
        r={}
        for l in pin(file,h).splitlines(keepends=True):
            if l.startswith(prefix):
                k=int(l.split()[key]); assert k not in r
                r[k]=l
        return r
    G=lines(corepath,CORE,b"g4 core ",2)
    opposite=lines(opp,OPPOSITE,b"row ",1)
    fan=lines(disc,DISCOVERY,b"row ",1)
    assert sorted(G)==list(range(5646)) and len(opposite)==4661 and len(fan)==55
    assert set(opposite).isdisjoint(fan) and sha(b"".join(fan.values()))==FANROWS
    h=sha256()
    j=pos=all_rows=remove=0
    keep=[]
    seen_o=set();seen_f=set()
    def finalize(k,removed,ls):
        (a,b,x,R,A,S,M,T,C),(rh,ch)=B[k]
        assert removed==x and len(ls)==R and R+x==b-a
        assert sha(b"".join(l for l,_ in ls))==rh
        g=sorted({v[2] for _,v in ls})
        assert len(g)==C and sha(b"".join(G[z] for z in g))==ch
        assert (sum(v[7]>0 for _,v in ls),sum(v[6] for _,v in ls),sum(v[7] for _,v in ls),
                max(v[7] for _,v in ls))==(A,S,M,T)
    with rows.open("rb") as f:
        for l in f:
            h.update(l)
            if not l.startswith(b"row "):
                continue
            r=tuple(map(int,l.split()[1:]))
            idx=r[0];assert idx==all_rows
            all_rows+=1
            if r[5]!=1:
                continue
            if idx in opposite:
                assert l==opposite[idx] and idx not in seen_o
                seen_o.add(idx)
                continue
            assert 0<=j<1024 and B[j][0][0]<=pos<B[j][0][1]
            if idx in fan:
                assert l==fan[idx] and idx not in seen_f
                seen_f.add(idx);remove+=1
            else:
                keep.append((l,r))
            pos+=1
            if pos==B[j][0][1]:
                finalize(j,remove,keep)
                j+=1;keep=[];remove=0
    assert h.hexdigest()==ROWS and (j,pos,all_rows,remove)==(1024,116216,270896,0) and not keep
    assert seen_o==set(opposite) and seen_f==set(fan)
    return sorted(seen_f)

def parse_receipt(b,j,B):
    t=b.decode().splitlines()
    assert len(t)==7 and all(l.startswith("literal type ") and l.endswith("raw 54264") for l in t[:2])
    def m(i,r):
        match=re.fullmatch(r,t[i]); assert match is not None,t[i]
        return tuple(map(int,match.groups()))
    jj,a,e,rows,zero,act,rebuild,nc=m(2,r"block (\d+) ordinals (\d+) (\d+) rows (\d+) zero rows (\d+) active expansions (\d+) all rebuilds (\d+) cores (\d+)")
    square,post,literal,old,pure,direct,ad,per=m(3,r"post-square (\d+) post-pentagon (\d+) literal geometric masks (\d+) old-hex (\d+) pure-hex (\d+) direct (\d+) direct active (\d+) max-direct (\d+)")
    w=re.fullmatch(r"witnessed (\d+) DSU (\d+) greedy trials (\d+) greedy steps (\d+) fallback (\d+) exact nodes (\d+) witness digest ([a-f0-9]+)",t[4])
    raw,dp=m(6,r"literal raw (\d+) DP calls (\d+) row digest [a-f0-9]+ verdict digest [a-f0-9]+")
    assert w is not None
    witnessed,dsu,trials,steps,fallback,nodes=map(int,w.groups()[:-1])
    ba,be,removed,brows,bactive,bsq,bpost,bmax,bcore=B[j][0]
    assert (jj,a,e,rows,act,square,post,nc)==(j,ba,be,brows,bactive,bsq,bpost,bcore)
    assert rebuild==rows and zero==rows-act and post==literal==old+pure+direct and direct==witnessed
    assert per<=bmax and ad<=act and dsu>=ad and raw==108528 and fallback==nodes==0
    return (rows,act,square,post,old,pure,direct,ad,dsu,raw,nc),w.group(7)

def assemble(B,dirs):
    results={}
    for label,(f,h,scope) in SOURCES.items():
        src=dirs[label]; data=pin(src/f,h)
        observed=set()
        if label=="block518":
            value,_=parse_receipt(data,518,B)
            assert 518 not in results
            results[518]=(label,h,value)
            continue
        for line in data.decode().splitlines():
            t=line.split()
            if t[0]!="block":
                continue
            j=int(t[1]); assert j in scope and j not in observed and j not in results
            parts=dict(zip(t[2::2],t[3::2],strict=True))
            receipt_sha=parts["receipt"]
            r=pin(src/"receipts-final"/f"block{j}-witness-final.txt",receipt_sha)
            counts,digest=parse_receipt(r,j,B)
            assert digest==parts["witness-fold"]
            narrow=[counts[k] for k in [0,1,3,4,5,6,7,8,9,10]]
            observed_summary=[int(parts[k]) for k in ("rows","active","geometry" if "geometry" in parts else "projections",
                                      "old","pure","direct","direct-active","DSU","raw","cores")]
            assert observed_summary==narrow
            results[j]=(label,receipt_sha,counts)
            observed.add(j)
        assert observed==scope
    assert sorted(results)==list(range(1024))
    return results

def main(plan,core,rows,opp,disc,out,paths):
    assert __debug__
    keys=list(SOURCES)
    dirs={k:Path(v) for k,v in (z.split("=",1) for z in paths)}
    assert len(paths)==len(dirs)==len(SOURCES) and set(dirs)==set(keys)
    B,P=parse_plan(plan)
    fan=original_id_check(B,core,rows,opp,disc)
    result=assemble(B,dirs)
    out.mkdir(exist_ok=False)
    report=["Retained one-center k=1: complete exact witnessed ledger, all 128 packs and 1024 logical blocks.",
            f"immutable plan SHA256 {PLAN}",
            "source summaries (read-only receipts checked; no witnesses rerun):"]
    for k,(f,h,scope) in SOURCES.items():
        report.append(f"proof-source {k} {len(scope)} {f} {h}")
    report.append("columns pack original-begin original-end fan3-removed "+GROUP_OUTPUT_KEYS)
    sums=[]
    for p in range(128):
        vals=tuple(map(sum,zip(*(result[j][2] for j in range(p*8,p*8+8)))))
        a,b=interval(p*8)[0],interval(p*8+7)[1]
        x=sum(B[j][0][2] for j in range(p*8,p*8+8))
        assert (x, vals[0],vals[1],vals[2],vals[3])==P[p][0][2:7] and vals[0]+x==b-a
        report.append("pack "+ " ".join(map(str,(p,a,b,x,*vals))))
        sums.append(vals)
    total=tuple(map(sum,zip(*sums)))
    assert total[:10]==(116161,110425,1279048771,190401926,176599925,4188063,9613938,100653,102480,111132672)
    report.append("total "+" ".join(map(str,total)))
    report.append("55 separately closed fan3 IDs outside this ledger: "+" ".join(map(str,fan)))
    report.append("Original ordinal domain [0,116216); all 55 removals reconciled, all retained row/core SHA verified.")
    index=[]
    for section in range(8):
        a=section*128;b=a+128
        lines=["columns block original-begin original-end fan3-removed "+GROUP_OUTPUT_KEYS+" proof-source receipt-sha256"]
        for j in range(a,b):
            label,h,v=result[j]
            start,stop,x,*_=B[j][0]
            lines.append(" ".join(map(str,(j,start,stop,x,*v,label,h))))
        z=("\n".join(lines)+"\n").encode()
        assert len(z)<=35000
        f=f"ledger-blocks-{a:04d}-{b-1:04d}.txt"
        (out/f).write_bytes(z)
        index.append(f"{sha(z)}  {f}")
    z=("\n".join(report)+"\n").encode()
    assert len(z)<=35000
    (out/"ledger-summary.txt").write_bytes(z)
    index.append(f"{sha(z)}  ledger-summary.txt")
    (out/"LEDGER-SHA.txt").write_text("\n".join(index)+"\n")
    print(*index,sep="\n")

if __name__=="__main__":
    if len(sys.argv)!=14:
        sys.exit("usage: assemble_retained_onecenter_ledger.py PLAN CORES COUNTS OPPOSITE DISCOVERY OUT proofkey=dir (for each of the seven sources)")
    main(*map(Path,sys.argv[1:7]),sys.argv[7:])
