#!/usr/bin/env python3
"""Read-only independent candidate-free q263 open 163-packet ledger audit."""
import hashlib,json,sys
def ck(ok,why):
    if not ok:raise RuntimeError(why)
def sha(x):return hashlib.sha256(x.encode()).hexdigest()
def main():
    raw=sys.stdin.buffer.read(380001)
    ck(len(raw)<=380000,"bounded read-only audit input")
    v=json.loads(raw);owners=v["owners"];pre=v["preflight"]
    ck(len(owners)==len(pre)==20,"only the 20 open original blocks")
    seen=[];blocks=[];window_count=slot_count=0
    for b,(oraw,praw) in enumerate(zip(owners,pre),1):
        o=[json.loads(x) for x in oraw.splitlines()]
        p=[json.loads(x) for x in praw.splitlines()]
        ck(len(o)==len(p)>0,"paired complete block receipts")
        low=(b-1)*80;h=low
        for k,(a,r) in enumerate(zip(o,p),1):
            ck(a["block"]==r["block"]==b and a["packet"]==r["packet"]==k and a["lo"]==h<a["hi"]<=b*80 and
               a["skip"]==[] and a["supports"]==r["supports"]==a["hi"]-a["lo"]<=80,"original disjoint packet ordinals")
            ck(0<a["windows"]==r["windows"]<=3000 and 0<a["slots"]==r["slots"]<=55000
               and a["ownerSHA"]==r["ownerSHA"] and a["forecastsSHA"]==r["forecastsSHA"]
               and a["rawOwnerSHA"]==r["rawOwnerSHA"] and r["terminalTests"]==0,"all registered forecasts and audited candidate-free counts")
            seen.extend(range(h,a["hi"]));h=a["hi"]
        ck(h==b*80,"coverage of complete original block")
        win=sum(a["windows"] for a in o);slots=sum(a["slots"] for a in o)
        blocks.append(dict(block=b,ownersSHA=sha(oraw),preflightSHA=sha(praw),packets=len(o),supports=80,windows=win,slots=slots))
        window_count+=win;slot_count+=slots
    ck(seen==list(range(1600)) and sum(x["packets"] for x in blocks)==163 and window_count==130717 and slot_count==7906424,
       "exact ordered active union excludes every closed or analytic original coordinate")
    artifacts={}
    for key,ledger,stem in [("owners",owners,"owner-pins"),("preflight",pre,"preflight")]:
        spans=v["spans"][key];prev=1;parts=[]
        for lo,hi in spans:
            ck(lo==prev and lo<=hi<=20,"ordered review fragments")
            z="".join(ledger[lo-1:hi])
            ck(0<len(z)<=43000,"size-limited review fragment")
            parts.append(dict(lo=lo,hi=hi,bytes=len(z),sha=sha(z),name=f"{stem}-{lo}-{hi}.ndjson"))
            prev=hi+1
        ck(prev==21,"complete deterministic fragments")
        x="".join(ledger)
        artifacts[key]=dict(bytes=len(x),sha=sha(x),parts=parts)
    print(json.dumps(dict(packets=163,supports=1600,windows=window_count,slots=slot_count,terminalTests=0,
                          blocks=blocks,artifacts=artifacts),separators=(",",":")))
if __name__=="__main__":
    main()
