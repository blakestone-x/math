#!/usr/bin/env python3
"""Candidate-free verified model/owner plus worker and independent audit preflights only."""
import base64,gzip,hashlib,json,subprocess,sys
from pathlib import Path
WORKER_SHA="dd3f7b9b4faa6874130134c0e08737fe53b3d4a041b4d5fc1aa5d7024a897594"
AUDIT_SHA="0d2a11a85d13229ea0ac6787847bcf95371dc09e4b3789363efeab2eec616259"
EXPORT_SHA="1bab1a195110283b1c7f89033b072dc05f308c94c8c808ba9bdb81a95afd9aac"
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
    root=Path(sys.argv[1]);worker=load_source(sys.argv[2]);audit=load_source(sys.argv[3]);b=int(sys.argv[4])
    ck(sha(worker)==WORKER_SHA and sha(audit)==AUDIT_SHA and 1<=b<=10,"immutable stages; no analytic block11/1 invocation")
    o=(root/f"original-block{b}.ndjson").read_bytes()
    m=(root/f"block{b}-manifest.ndjson").read_bytes()
    exp=root/"model-export.js"
    ck(sha(exp.read_bytes())==EXPORT_SHA,"unchanged synchronous owner exporter")
    obj=json.loads(m);ck(obj["block"]==b,"exact frozen model block")
    for p in obj["packets"]:
        k=p["k"]
        if b==6 and k==13:
            ck(p["lo"]==479 and p["hi"]==480 and p["supports"]==1 and p["counts"]["slots"]==9004,"closed pilot metadata")
            continue
        ck(p["counts"]["slots"]>0 and not(p["lo"]<=479<p["hi"]) and p["skip"]==([766] if p["lo"]<=766<p["hi"] else []),
           "only open packets; exact prior row omission")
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
