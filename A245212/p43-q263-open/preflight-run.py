#!/usr/bin/env python3
"""Candidate-free verified model/owner plus worker and independent audit preflights only."""
import base64,gzip,hashlib,json,subprocess,sys
from pathlib import Path
WORKER_SHA="61064a0c6536657fce749ef650d5124e39429c5b92b8bdd7f4f38e46a9383e25"
AUDIT_SHA="fd25e1accada01c7b2733a39277152820916bf5a4221d56edc81bb6b765f4b64"
EXPORT_SHA="d730e0b737eb57b784ed54eeb12b7c03c5928f319024eb9823883fadd862804b"
MODEL_UNION_SHA="6aa5ca0bc793aadb252b48463b7bf2e9f448386929df366e77ffa4ced4804762"
def sha(z):return hashlib.sha256(z).hexdigest()
def ln(a):return (json.dumps(a,separators=(",",":"))+"\n").encode()
def ck(ok,why):
    if not ok:raise RuntimeError(why)
def load_source(p):
    if p.startswith("gzip:"):
        return gzip.decompress(base64.b64decode(p[5:],validate=True))
    return Path(p).read_bytes()
def invoke(argv,raw,cap):
    p=subprocess.run(["timeout","-k","1","45",*argv],input=raw,capture_output=True,check=False,timeout=47)
    ck(p.returncode==0 and 0<len(p.stdout)<=cap,"candidate-free subprocess failed: "+repr([p.returncode,p.stderr[-3000:]]))
    return p.stdout,p.stderr
def main():
    ck(len(sys.argv)==5,"use preflight-run.py INPUT_DIRECTORY FROZEN_WORKER FROZEN_AUDIT BLOCK")
    root=Path(sys.argv[1]);b=int(sys.argv[4])
    if sys.argv[3]=="bundle":
        joint=json.loads(load_source(sys.argv[2]))
        worker,audit=joint["worker"].encode(),joint["audit"].encode()
    else:
        worker,audit=load_source(sys.argv[2]),load_source(sys.argv[3])
    ck(sha(worker)==WORKER_SHA and sha(audit)==AUDIT_SHA and 1<=b<=20,"immutable stages; never allocate closed or analytic blocks 21-24")
    o=sys.stdin.buffer.read(26001)
    ck(0<len(o)<=26000,"bounded immutable original input")
    model=(root/"manifests.ndjson").read_bytes()
    ck(sha(model)==MODEL_UNION_SHA,"whole unchanged q263 arithmetic model")
    models=model.splitlines(keepends=True)
    ck(len(models)==24,"complete original model union")
    m=models[b-1]
    exp=root/"model-export.js"
    ck(sha(exp.read_bytes())==EXPORT_SHA,"unchanged synchronous owner exporter")
    obj=json.loads(m);ck(obj["block"]==b,"exact frozen model block")
    for p in obj["packets"]:
        k=p["k"]
        ck(p["counts"]["slots"]>0 and 0<=p["lo"]<p["hi"]<=1600 and p["skip"]==[] and p["zeroSlots"]==0,
           "only open active q263 packets; all prior closed original coordinates omitted")
        owners,stderr=invoke(["node","--max-old-space-size=64",str(exp),"owners",str(b),str(k)],o+m,1800000)
        old=json.loads(stderr);ck(old["mode"]=="owners","only the candidate-free frozen export")
        stream=o+m+owners
        w,ws=invoke(["node","--max-old-space-size=64","-e","process.argv.splice(1,0,'worker.js');\n"+worker.decode(),
                     "--","preflight",str(b),str(k)],stream,120000)
        u=json.loads(w);us=json.loads(ws)
        ck(u["mode"]=="preflight" and u["receipt"]["terminalTests"]==0 and us["mode"]=="preflight"
           and u["receipt"]["ownersRawSHA"]==sha(owners) and u["receipt"]["ownerSHA"]==p["ownerSHA"]
           and u["receipt"]["signedForecastSHA"]==p["signedForecastSHA"]
           and 0<=us["rssKiB"]<=153600 and 0<=us["elapsedMs"]<44000 and 0<=u["powerMax"]<20000,
           "exact worker candidate-free receipt and limits")
        i,err=invoke(["python3","-c",audit.decode(),"preflight",str(b),str(k)],stream+w,12000)
        d=json.loads(i)
        ck(not err and (d["block"],d["packet"])==(b,k) and d["terminalTests"]==0 and d["primaryReceiptSHA"]==u["digest"]
           and d["slots"]==p["counts"]["slots"] and d["windows"]==p["counts"]["windows"] and d["supports"]==p["supports"],
           "complete independent candidate-free preflight")
        sys.stdout.buffer.write(ln(dict(d,rawOwnerSHA=sha(owners),primaryRawSHA=sha(w),independentRawSHA=sha(i),
                                       primaryPowerMax=u["powerMax"])))
        sys.stderr.buffer.write(ln(us))
        sys.stdout.flush();sys.stderr.flush()
if __name__=="__main__":
    main()
