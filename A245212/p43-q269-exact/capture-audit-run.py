#!/usr/bin/env python3
"""Scoped exact capture or audit of preserved bytes; one explicit q269 complement packet."""
import base64,gzip,hashlib,json,subprocess,sys,traceback
from pathlib import Path
WORKER_SHA="dd3f7b9b4faa6874130134c0e08737fe53b3d4a041b4d5fc1aa5d7024a897594"
AUDIT_SHA="0d2a11a85d13229ea0ac6787847bcf95371dc09e4b3789363efeab2eec616259"
EXPORT_SHA="1bab1a195110283b1c7f89033b072dc05f308c94c8c808ba9bdb81a95afd9aac"
OLD=["0acef919ec3346091fd6829d08f87aaaf336450df191b4c63a38b1be327da5af","d9be8715eccb1a3e69a8444d3ae718202840ed3fac95b9e080c0408cd2d27521","c4606ca00d3dfb9a357262335f6c988154fd8d1cd8976db973d012b928397b50","b783e5801606900d93bd24e0f0f03c72f7f47639befe62e8c559201ff39d1b0d","4b37c369a9562e8266d7e80a9e31c318e64a3ee82d92fdb3d6af4262446542d4","f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d","0facfa00cc6b9f75a72dd65c49b687332711c603c99821c82e11a348f183785e","faca9cb7739e96c9d548a2f65434506eead89ef076c7973dada9ed0692fa5eea","1439b4ad73486247e552dd68b563057c8a43e219f2fd0fbff89739512c803ff2","cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf"]
MODELS=["617c5affbc421306c68e732dabe2b6b02d8dc6dcb5f94d1fe2c4b072d567a1e8","06a729fd80fe5a88ed8d562281ca4b8283327ce070556f57ae2c328c5e4b0762","0336a3f674579a046ce7cc1e40020ad39ec31269ed74d74454aaee3450510442","1c56a4fdcf62bd825c6bbaf8fd128a89d8f12785e4d66d4bb195a1192315b35b","f5d707d4ba7e8cb681f9c9955698d130ccdfe4ae078fd3ea8e28ac30cd514d33","cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744","0b813b59629d30396d04f98a41e6552eb42762aec503813935c969c7548293c9","81577ce973a894f6745c7fde1b19ea0850ba64c2679dabfafcf763ed4b8b7616","67d2b094f964389837fac747822786dd112f70d964734199517f4484f3352f61","cd23e105c4fe54a5c57f24df80846939ad4da5670fd7c523fd563066b3dd382a"]
def sha(x):return hashlib.sha256(x).hexdigest()
def ln(x):return (json.dumps(x,separators=(",",":"))+"\n").encode()
def ck(ok,why):
    if not ok:raise RuntimeError(why)
def load(s):
    if s.startswith("gzip:"):
        return gzip.decompress(base64.b64decode(s[5:],validate=True))
    return Path(s).read_bytes()
def invoke(args,raw):
    return subprocess.run(["timeout","-k","1","45",*args],input=raw,capture_output=True,check=False,timeout=47)
def wrap(raw):
    return base64.b64encode(gzip.compress(raw,mtime=0)).decode()
def unwrap(s):
    return gzip.decompress(base64.b64decode(s,validate=True))
def inputs(path,b,k,expected):
    ck(1<=b<=10 and (b,k)!=(6,13),"only the open active 67-packet scope")
    o=(path/f"original-block{b}.ndjson").read_bytes()
    m=(path/f"block{b}-manifest.ndjson").read_bytes()
    exporter=path/"model-export.js"
    ck(sha(o)==OLD[b-1] and sha(m)==MODELS[b-1] and sha(exporter.read_bytes())==EXPORT_SHA,"frozen entire original/model/exporter bytes")
    mod=json.loads(m); ps=mod["packets"]
    ck(mod["block"]==b and 1<=k<=len(ps),"valid originating block and packet")
    p=ps[k-1]
    ck(p["k"]==k and p["counts"]["slots"]>0 and p["supports"]<=80 and p["counts"]["windows"]<=3000 and p["counts"]["slots"]<=55000
       and not(p["lo"]<=479<p["hi"]) and p["skip"]==([766] if p["lo"]<=766<p["hi"] else [])
       and expected["rowsSHA"]==p["rowsSHA"] and expected["ownerSHA"]==p["ownerSHA"] and expected["forecastsSHA"]==p["signedForecastSHA"],
       "authenticated omission/caps/owner geometry")
    z=invoke(["node","--max-old-space-size=64",str(exporter),"owners",str(b),str(k)],o+m)
    ck(z.returncode==0 and len(z.stdout)==expected["rawOwnerBytes"] and sha(z.stdout)==expected["rawOwnerSHA"],
       "regenerate unmodified owner bytes or stop: "+repr(z.stderr[-2000:]))
    owner=json.loads(z.stdout);tel=json.loads(z.stderr)
    ck(tel["mode"]=="owners" and 0<=tel["rssKiB"]<=153600 and 0<=tel["elapsedMs"]<44000 and 0<=tel["powerMax"]<20000
       and owner["block"]==b and owner["packet"]==k and not owner["analyticOnly"] and
       [x["ordinal"] for x in owner["plans"]]==[i for i in range(p["lo"],p["hi"]) if i!=766],"exact owned output, both isolated ordinals absent")
    return o+m+z.stdout,p
def main():
    ck(len(sys.argv)==7 and sys.argv[1] in ("capture","audit"),"capture/audit INPUT_DIR SCRIPT BLOCK PACKET EXACT_OWNER_LEDGER_ROW")
    mode=sys.argv[1];path=Path(sys.argv[2]);source=load(sys.argv[3]);b=int(sys.argv[4]);k=int(sys.argv[5]);ex=json.loads(sys.argv[6])
    record=dict(block=b,packet=k,phase=mode,ok=False)
    try:
        ck([ex["block"],ex["packet"]]==[b,k] and sha(source)==(WORKER_SHA if mode=="capture" else AUDIT_SHA),"exact frozen script hash and supplied registration")
        stream,p=inputs(path,b,k,ex)
        if mode=="capture":
            z=invoke(["node","--max-old-space-size=64","-e","process.argv.splice(1,0,'worker.js');\n"+source.decode(),"--","exact",str(b),str(k)],stream)
            # Even a failed primary (including a signed witness) keeps both literal outputs.
            record.update(exitCode=z.returncode,stdoutSHA=sha(z.stdout),stderrSHA=sha(z.stderr),
                          stdoutBytes=len(z.stdout),stderrBytes=len(z.stderr),stdoutGzip=wrap(z.stdout),stderrGzip=wrap(z.stderr))
            ck(z.returncode==0 and 0<len(z.stdout)<=2100000,"exact primary failed: "+repr(z.stderr[-4000:]))
            t=json.loads(z.stderr);o=json.loads(z.stdout);r=o["receipt"]
            ck(t["mode"]=="exact" and [t["block"],t["packet"]]==[b,k] and 0<=t["rssKiB"]<=153600 and 0<=t["elapsedMs"]<44000
               and o["mode"]=="exact" and 0<o["powerMax"]<=1112 and [r["block"],r["packet"]]==[b,k] and r["entered"]==ex["slots"]
               and r["ownerSHA"]==ex["ownerSHA"] and r["rowsSHA"]==ex["rowsSHA"],"complete exact worker receipt and telemetry")
            record.update(ok=True,telemetry=t,innerSHA=o["digest"],independentAuditPerformed=False)
        else:
            buf=sys.stdin.buffer.read(1900001);ck(len(buf)<=1900000,"bounded preserved transport input")
            past=json.loads(buf)
            ck(past["phase"]=="capture" and past["ok"] and past["exitCode"]==0 and [past["block"],past["packet"]]==[b,k],
               "accept only the completed recorded primary output")
            raw=unwrap(past["stdoutGzip"]);rawerr=unwrap(past["stderrGzip"])
            ck(sha(raw)==past["stdoutSHA"] and len(raw)==past["stdoutBytes"] and sha(rawerr)==past["stderrSHA"] and len(rawerr)==past["stderrBytes"],
               "preserved literal stdout/stderr checksums")
            record.update(primaryRawSHA=sha(raw),primaryErrorSHA=sha(rawerr))
            z=invoke(["python3","-c",source.decode(),"audit",str(b),str(k)],stream+raw)
            record.update(auditExit=z.returncode,auditStdoutSHA=sha(z.stdout),auditStderrSHA=sha(z.stderr),
                          auditStdoutGzip=wrap(z.stdout),auditStderrGzip=wrap(z.stderr))
            ck(z.returncode==0 and not z.stderr,"independent audit stopped (preserved exact stdout remains untouched): "+repr(z.stderr[-4000:]))
            d=json.loads(z.stdout);o=json.loads(raw);r=o["receipt"]
            ck(d["slots"]==ex["slots"]==r["entered"] and d["windows"]==ex["windows"]==r["windows"] and
               d["supports"]==ex["supports"] and d["exactReceiptSHA"]==o["digest"]==past["innerSHA"] and
               d["gates"]==r["gates"] and d["ownerSHA"]==ex["ownerSHA"] and d["perSupportSHA"]==r["perSupportSHA"] and
               d["signedRows"]==len(r["residualRows"]) and d["residualSHA"]==sha(b"".join(map(ln,r["residualRows"]))),
               "independent signed exact gate stream and residual summary")
            record.update(ok=True,summary=dict(d,lo=ex["lo"],hi=ex["hi"],skip=ex["skip"],rowsSHA=ex["rowsSHA"],
                          rawOwnerSHA=ex["rawOwnerSHA"],primaryRawSHA=sha(raw),primaryErrorSHA=sha(rawerr),
                          exactPowerMax=o["powerMax"],residualRows=r["residualRows"]))
    except Exception:
        record["error"]=traceback.format_exc()
    sys.stdout.buffer.write(ln(record))
    return 0 if record["ok"] else 1
if __name__=="__main__":
    sys.exit(main())
