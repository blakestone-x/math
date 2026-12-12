#!/usr/bin/env python3
"""Read-only witness coverage partition for the pinned exact-one-square census."""
from hashlib import sha256
import re
import sys
from pathlib import Path
from freeze_exactone_k2_packs193_255_witness import pin,sha

ORIGINAL="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
OPPOSITE="54423321eae6634a7b323f34d39903290db713058dd4f42effabbcddc7df8c66"
DISCOVERY="d76e94bb41f4a3c577f2865321b37e76d0b4c47c12014837593e76bd16eccd62"
FANROWS="c0860331e7b2bffc0eeea15b472e4009089f3b9ae0fd3722c76fdae6ee1c20dd"
K2ROWS="5dad895090a7ec7df73e8ad3faef1c5534d6a9a77c7523f708f17ab174fd4db4"
# Summary schema: types active square-count post-pentagon old pure direct DSU raw-audits.
SMALL={
 "k0":("exactone-k0-hex-full-final.txt","8ba6c7d4648166f5e72acfcec57a3d8ecd74c6e2fe807bf1c1df4335a157a8cf",
       "exactone-k0-witness-full-final.txt","f1da8f2f5b74c7c35b1e8d43947bf8d7589b1130a6a7d36c9fd530b3ac7fe0c4",
       "k0-32-",8412,(8412,6921,104106912,4865372,4773708,34380,57284,4704,3472896)),
 "opp":("exactone-k1-opposite-hex-full-final.txt","3c735729f616ce466ecdc2a9ca729db18916daffe64da0c32438c4542b40c93d",
       "exactone-k1-opposite-witness-full-final.txt","762908cd9f8c97876c49bdab34bd7f449f4db2543b3949a9bc70e0f1f820a9e9",
       "opposite32-",4661,(4661,3878,51322271,2909141,2832371,33285,43485,2145,3472896)),
}
FANHEX=("exactone-k1-fan3-hex-final.txt","1d0fbb6e2174e338e61844bf14e603a01413a1ea32d0dee27db2c931378cc5b3")
FANWIT=("exactone-k1-fan3-witness-final.txt","26d45e1a46baa01f644a327ad14ffc4ef06dd7ababbd53064ecd5f6c824c55dd")
FANPROJECTED="3da7a8dd05264fac64122a4f1a30689f833a82b83ef93a2cdc0404d86f4a82da"
K1INDEX="81b534a2b9673f1b138524719deff08676e0c0cca7b23c519aa630dcc711b459"
K2INDEX="173f5bea019d66f154878f58593d8a69f47355c2890f0de2f72d08592e2b5661"
NAMES=("k0","opp","fan3","k1-retained","k2")
PILOT={0,8,16,24}
ROLES={s+part for s in SMALL for part in ("-hex","-hex4","-wit","-wit4")}|{"fan-hex","fan-wit","k1-ledger","k2-ledger"}

def rows_of_receipt(b):
    rs=[]
    for line in b.splitlines():
        if line.startswith(b"row "):
            w=line.split(); assert len(w)==11
            row=tuple(map(int,w[1:10]))
            assert row[5]==sum(row[6:])
            rs.append(row)
    assert [r[0] for r in rs]==sorted({r[0] for r in rs})
    return rs

def little(label,paths):
    cn,ch,wn,wh,prefix,N,expected=SMALL[label]
    def table(blob):
        ls=[l.split() for l in blob.decode().splitlines()]
        out=[l for l in ls if len(l)>10 and all(x.isdigit() for x in l[:10])]
        assert [int(l[0]) for l in out]==list(range(32))
        return out
    p=table(pin(paths[label+"-hex"]/cn,ch))
    w=table(pin(paths[label+"-wit"]/wn,wh))
    data={}
    cumul=[]
    for j,(t,u) in enumerate(zip(p,w,strict=True)):
        assert list(map(int,t[:10]))==list(map(int,u[:10])) and t[17]==u[18]
        jj,a,b,n,active,square,post,old,pure,direct=map(int,t[:10])
        assert jj==j and (a,b)==(j*N//32,(j+1)*N//32) and b-a==n
        key="4" if j in PILOT else ""
        hc=paths[f"{label}-hex{key}"]/"checked-final"/f"{prefix}{j}-hex-final.txt"
        wc=paths[f"{label}-wit{key}"]/"checked-final"/f"{prefix}{j}-witness-final.txt"
        rr=rows_of_receipt(pin(hc,t[-1]))
        words=pin(wc,u[-1]).decode().splitlines()
        gate=next(l for l in words if l.startswith("post-square "))
        witnessed=next(l for l in words if l.startswith("witnessed "))
        geom=re.fullmatch(r"post-square (\d+) post-pentagon (\d+) literal geometric masks (\d+) old-hex (\d+) pure-hex (\d+) direct (\d+) direct active (\d+)",gate)
        witness=re.fullmatch(r"witnessed (\d+) DSU (\d+) greedy trials (\d+) greedy steps (\d+) fallback (\d+) exact nodes (\d+) witness digest ([a-f0-9]+)",witnessed)
        assert geom is not None and witness is not None
        assert tuple(map(int,geom.groups()))==(square,post,post,old,pure,direct,int(t[10]))
        assert witness.groups()==(str(direct),u[10],u[11],u[12],u[13],u[14],u[16])
        assert len(rr)==n and sum(r[5]>0 for r in rr)==active
        assert tuple(sum(r[k] for r in rr) for k in (4,5,6,7,8))==(square,post,old,pure,direct)
        for r in rr:
            assert r[0] not in data
            data[r[0]]=r[:6]
        cumul.append((n,active,square,post,old,pure,direct,int(u[10]),int(u[15])))
    assert len(data)==N and tuple(map(sum,zip(*cumul)))==expected
    assert list(data)==sorted(data)
    return data,expected

def fan_read(paths):
    name,h=FANHEX
    count=pin(paths["fan-hex"]/name,h)
    assert b"receipt sha256 "+FANPROJECTED.encode() in count
    rr=rows_of_receipt(pin(paths["fan-hex"]/"checked-final"/"fan3-hex-receipt-final.txt",FANPROJECTED))
    name,h=FANWIT
    wit=pin(paths["fan-wit"]/name,h)
    assert b"witnessed 1327 DSU 52" in wit and b"literal raw 162792" in wit
    assert b"direct 1327 direct active 52" in wit and b"actual expansions 55" in wit
    assert len(rr)==55 and tuple(sum(r[i] for r in rr) for i in (4,5,6,7,8))==(605605,6731,5328,76,1327)
    return {r[0]:r[:6] for r in rr},(55,55,605605,6731,5328,76,1327,52,162792)

def ledger(path,index,h,parts,expected):
    blobs={}
    for l in pin(path/index,h).decode().splitlines():
        digest,file=l.split()
        assert file not in blobs
        blobs[file]=pin(path/file,digest)
    report=b"".join(blobs[x] for x in parts)
    values=[tuple(map(int,l.split()[1:])) for l in report.decode().splitlines() if l.startswith("total ")]
    assert len(values)==1
    v=values[0][:7]+values[0][8:10]
    assert v==expected
    return v

def selection(raw):
    return {int(l.split()[1]):l for l in raw.splitlines(keepends=True) if l.startswith(b"row ")}

def main(counts,opp_path,disc_path,bindings):
    paths={k:Path(v) for k,v in (x.split("=",1) for x in bindings)}
    assert set(paths)==ROLES and len(bindings)==len(paths)
    k0,k0meta=little("k0",paths)
    opp,oppmeta=little("opp",paths)
    fan,fanmeta=fan_read(paths)
    k1meta=ledger(paths["k1-ledger"],"LEDGER-SHA.txt",K1INDEX,("ledger-summary.txt",),
                  (116161,110425,1279048771,190401926,176599925,4188063,9613938,102480,111132672))
    k2meta=ledger(paths["k2-ledger"],"K2-LEDGER-SHA.txt",K2INDEX,
                  ("k2-ledger-summary-packs000-127.txt","k2-ledger-summary-packs128-255.txt"),
                  (141607,138574,1376986468,340969631,288185102,10027417,42757112,142187,222265344))
    index_o=selection(pin(opp_path,OPPOSITE))
    index_f=selection(pin(disc_path,DISCOVERY))
    assert set(index_o)==set(opp) and set(index_f)==set(fan)
    assert sha(b"".join(index_f.values()))==FANROWS
    assert len(set(k0)|set(opp)|set(fan))==8412+4661+55 and not (set(k0)&set(opp) or set(k0)&set(fan) or set(opp)&set(fan))
    families={k:v for k,v in zip(NAMES,(k0meta,oppmeta,fanmeta,k1meta,k2meta),strict=True)}
    seen={s:0 for s in NAMES}
    sqa=seen.copy();pos=seen.copy();act=seen.copy()
    dig={s:sha256() for s in NAMES}
    orig=sha256();i0=0
    with counts.open("rb") as f:
        for l in f:
            orig.update(l)
            if not l.startswith(b"row "):continue
            i,o,g,T,q,k,s,p=map(int,l.split()[1:])
            assert i==i0 and q==1 and k in (0,1,2) and 0<=p<=s==(12376,11011,9724)[k] and T.bit_count()==2
            i0+=1
            if k==0:
                assert k0[i]==(i,o,g,T,s,p) and i not in opp and i not in fan
                z="k0"
            elif k==2:
                assert i not in k0 and i not in opp and i not in fan
                z="k2"
            elif i in opp:
                assert l==index_o[i] and opp[i]==(i,o,g,T,s,p)
                z="opp"
            elif i in fan:
                assert l==index_f[i] and fan[i]==(i,o,g,T,s,p)
                z="fan3"
            else:
                assert i not in k0
                z="k1-retained"
            seen[z]+=1;sqa[z]+=s;pos[z]+=p;act[z]+=p>0;dig[z].update(l)
    assert i0==270896 and orig.hexdigest()==ORIGINAL and dig["k2"].hexdigest()==K2ROWS
    for z in NAMES:
        v=families[z]
        assert (seen[z],act[z],sqa[z],pos[z])==v[:4] and sum(v[4:7])==v[3]
    total=tuple(map(sum,zip(*(families[z] for z in NAMES))))
    assert total==(270896,259853,2812070027,539152801,472396434,14283221,52473146,251568,340506600)
    print("Complete exact-one-square family under the pinned two-sterile-triangle square-core census; no witness reruns.")
    print("columns family types active square-count post-pentagon old pure direct-witnessed DSU raw-audits original-row-stream-sha")
    for z in NAMES:
        print(z,*families[z],dig[z].hexdigest())
    print("total",*total,orig.hexdigest())
    print("Partitions are disjoint by original exact-one ID. All IDs [0,270896) observed; uncovered within this census = 0.")
    print("Excluded from claim: zero surviving squares, exactly one sterile triangle, unrestricted rank 18.")
    print("k0/k1/k2 original counts = 8412 / 120877 / 141607; k1 = 4661 opposite + 55 fan3 + 116161 retained.")
    print("Other surviving-square strata and high-core cases are separate proofs; not asserted here.")

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==16, "usage: audit_exactone_family.py COUNTS OPPOSITE DISCOVERY twelve role=directory arguments; see ROLES"
    main(*map(Path,sys.argv[1:4]),sys.argv[4:])
