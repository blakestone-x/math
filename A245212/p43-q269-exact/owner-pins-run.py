#!/usr/bin/env python3
"""Candidate-free q269 owner pin generation for only the 67 open active packets."""
from hashlib import sha256
from pathlib import Path
import json, subprocess, sys

ORIGINALS=["0acef919ec3346091fd6829d08f87aaaf336450df191b4c63a38b1be327da5af","d9be8715eccb1a3e69a8444d3ae718202840ed3fac95b9e080c0408cd2d27521","c4606ca00d3dfb9a357262335f6c988154fd8d1cd8976db973d012b928397b50","b783e5801606900d93bd24e0f0f03c72f7f47639befe62e8c559201ff39d1b0d","4b37c369a9562e8266d7e80a9e31c318e64a3ee82d92fdb3d6af4262446542d4","f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d","0facfa00cc6b9f75a72dd65c49b687332711c603c99821c82e11a348f183785e","faca9cb7739e96c9d548a2f65434506eead89ef076c7973dada9ed0692fa5eea","1439b4ad73486247e552dd68b563057c8a43e219f2fd0fbff89739512c803ff2","cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf","af0c15ea37dd1a51e52507930ec5ee2358a687b49bf0068621fc8b6a75147255"]
MODELS=["617c5affbc421306c68e732dabe2b6b02d8dc6dcb5f94d1fe2c4b072d567a1e8","06a729fd80fe5a88ed8d562281ca4b8283327ce070556f57ae2c328c5e4b0762","0336a3f674579a046ce7cc1e40020ad39ec31269ed74d74454aaee3450510442","1c56a4fdcf62bd825c6bbaf8fd128a89d8f12785e4d66d4bb195a1192315b35b","f5d707d4ba7e8cb681f9c9955698d130ccdfe4ae078fd3ea8e28ac30cd514d33","cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744","0b813b59629d30396d04f98a41e6552eb42762aec503813935c969c7548293c9","81577ce973a894f6745c7fde1b19ea0850ba64c2679dabfafcf763ed4b8b7616","67d2b094f964389837fac747822786dd112f70d964734199517f4484f3352f61","cd23e105c4fe54a5c57f24df80846939ad4da5670fd7c523fd563066b3dd382a","f56e26d2b82561539ea4cc13f4c67a39acd5a92407c50702cf0c625d1c9697ad"]
EXPORT_SHA="1bab1a195110283b1c7f89033b072dc05f308c94c8c808ba9bdb81a95afd9aac"
AUDIT_SHA="70bfef62f8ea3ea3a1743730084a37e47861c5c4e74483158cc8905ed3698e93"
def ck(ok,why):
    if not ok:raise RuntimeError(why)
def sha(x):return sha256(x).hexdigest()
def ln(a):return (json.dumps(a,separators=(",",":"))+"\n").encode()
def invoke(argv,raw,stdout_cap):
    p=subprocess.run(["timeout","-k","1","45",*argv],input=raw,capture_output=True,check=False,timeout=47)
    ck(p.returncode==0 and 0<len(p.stdout)<=stdout_cap,"candidate-free child failure: "+repr([p.returncode,p.stderr[-4000:]]))
    return p.stdout,p.stderr
def main():
    ck(len(sys.argv)==3,"candidate-free pins INPUT_DIRECTORY BLOCK")
    path=Path(sys.argv[1]);b=int(sys.argv[2])
    ck(1<=b<=10,"block 11 analytically empty and not allocated")
    original=(path/f"original-block{b}.ndjson").read_bytes()
    model=(path/f"block{b}-manifest.ndjson").read_bytes()
    export=path/"model-export.js"
    audit=path/"audit-anchors.py"
    ck(sha(original)==ORIGINALS[b-1] and sha(model)==MODELS[b-1]
       and sha(export.read_bytes())==EXPORT_SHA and sha(audit.read_bytes())==AUDIT_SHA,"whole immutable old source/model/original pins")
    m=json.loads(model)
    ck(m["block"]==b and m["blockSHA"]==ORIGINALS[b-1],"exact frozen q269 block")
    for p in m["packets"]:
        k=p["k"]
        if b==6 and k==13:
            ck(p["lo"]==479 and p["hi"]==480 and p["counts"]["slots"]==9004,"prior isolated packet")
            continue
        ck(p["counts"]["slots"]>0 and p["supports"]<=80 and p["counts"]["windows"]<=3000 and p["counts"]["slots"]<=55000
           and not(p["lo"]<=479<p["hi"]) and p["skip"]==([766] if p["lo"]<=766<p["hi"] else []),"bounded exact 67-packet scope")
        raw,ez=invoke(["node","--max-old-space-size=64",str(export),"owners",str(b),str(k)],original+model,1800000)
        o=json.loads(raw);t=json.loads(ez)
        ck(o["block"]==b and o["packet"]==k and o["ownerSHA"]==p["ownerSHA"] and o["rowsSHA"]==p["rowsSHA"]
           and o["signedForecastSHA"]==p["signedForecastSHA"] and not o["analyticOnly"] and t["mode"]=="owners"
           and 0<=t["powerMax"]<20000 and 0<=t["rssKiB"]<=153600 and 0<=t["elapsedMs"]<44000,"strict raw owner and exporter telemetry")
        ck([x["ordinal"] for x in o["plans"]]==[i for i in range(p["lo"],p["hi"]) if i!=766]
           and all(x["ordinal"] not in (479,766) for x in o["plans"]),"prior isolated ordinals physically absent")
        rr,ee=invoke(["python3",str(audit),"anchor"],original+model+raw,18000)
        q=json.loads(rr);signed=q["synchronousExport"]
        ck(not ee and q["terminalTests"]==0 and signed["sha"]==sha(raw) and signed["bytes"]==len(raw) and signed["packet"]==k
           and signed["owners"]==p["counts"]["windows"] and not signed["analyticOnly"],"independent signed forecast/owner audit")
        sys.stdout.buffer.write(ln(dict(block=b,packet=k,lo=p["lo"],hi=p["hi"],skip=p["skip"],supports=p["supports"],
            windows=p["counts"]["windows"],slots=p["counts"]["slots"],rowsSHA=p["rowsSHA"],ownerSHA=p["ownerSHA"],
            forecastsSHA=p["signedForecastSHA"],rawOwnerSHA=sha(raw),rawOwnerBytes=len(raw),independentForecastAuditSHA=sha(rr))))
        sys.stderr.buffer.write(ln(t))
        sys.stdout.flush();sys.stderr.flush()
if __name__=="__main__":
    main()
