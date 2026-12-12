#!/usr/bin/env python3
"""Candidate-free q263 owner pin generation for only the 163 open active packets."""
from hashlib import sha256
from pathlib import Path
import json, subprocess, sys

ORIGINALS=[[22771,"359c74b85cf0720ef73a0ff2c5589a79f5606ba43e8de8ed2aa4051832ec9632"],[23017,"a5436b9ef3311646b807b6cdf88849024168cc011190b120e1c1b6118dccbca3"],[23449,"4fcbcea646bed7c009201a3932db0dc9312a8208d79805e90e142c9a2c9f5875"],[23681,"4496fa2e75277466ad43bdc0efbd20c3261f90751c948994b6fc02d7220c92ae"],[23866,"34b4ea484c7dcb35ea48244e588dbb6a607a37c1632b60f560d254b66952e207"],[24008,"6224aa0f6098f890f7b6cc2da6ef18e010ab449083dc0e4007b1c3279c0e8e30"],[24075,"72236cd65d5764ee60161ab65b866a04bc420c5fff6c755483c9f66690e19c67"],[24095,"43b03c924872c94768a9f1581b4e4bc7cb4385415e29be766601c0c5b25d01f7"],[24027,"e61515558b77f4dd18aae593f914b803617f81b9233569f3f97948f8dc21a162"],[24067,"50cd17927fec360329dcb19f0a5444b6c4d796089aa4bc6b1e447968c1d646f0"],[24088,"c1b0737ac234732eabda1c3f7efc7ea28634bec9c30259bfde7c29a8a3d410ec"],[23958,"0876e1951a4d2212ca398c37e3221b08b3a96503558ff0865d48b453340188c7"],[23872,"2d669e8bba04e175ef1e4e2c80dce9358d84cf27b4727dbf7ed527e7c7d8266b"],[23777,"05b6337b0d5956e29c97e4fca12ae87e436109503bd7dd05665cc8824d97b5ee"],[23805,"a52c90a56cd6cd23ddd16287b66a415b6859c5f2f9c61d5dd659877faadd8275"],[24007,"21082fc7329162676b4ef539c2bfcd046e275673aeedee95bfb2c5b788f06336"],[24019,"0b2ddfde5e69da64b931b9f2de5c7204d30a0f616c78d70a5f21ddf6d1dc9144"],[24158,"8ead4a7ba360b6fe022976c6e06aaa0e67a328aef735f1c10899cedc89f38736"],[24208,"afb873754bd5059c5557d6b8904c1a9382da76e0da5c9547dfe4629dab3b152c"],[24072,"8d5ea6368044c7ce950e37678c91d19274b6926b81cfacc77f850ca485aabdca"]]
MODELS=["b29f20b33d0c2f2d2d499d9c57c37539d911d2bca7a5969da5770d321856a2c9","ef6fa0dcf287ca361584f1bbfce4030f824c06dd4e7ac2bf150db8a7ebc0f3b8","5d1e6a8d8944a3a084c0ed807c8cf4a0e6f9e11c3572b25d0d8c313f33632748","9721b51fcfa6655fedc0a19cf4af2d0753873c01d48825418565b48feec5c055","3af5d9a29fa39ee653eec7d3d34522003adfbc3f4aee8e5d95c4389748203e66","29b9a3b551a6702e7724331a2e019ebe39efa304f9b6541569179b0c757383ac","330cf198b7ce568b6d45bba49ddb896c3895d2e13083d6d84e1cfc2a044e1369","0d663d23759fc79b3d4454b540fed8913b7b8b07f6b40e69142a87846d7b1241","04f9f4ff69188fa7f3823afb13071df56077d31eef1793a20032e124d5cb1eab","719115b1d559f6162aa1529c4bdd5480232bc0bed4367ef4c1d3bf9af480f8ee","82d21e3fdcce67451d404460e91d2a016a3bfbd610fe6381aa4d2275c963c825","80a324ea1293d46c7c36443d55cabbc4712570d8f17a4ac01c4d8b38e2e89fd9","00e318a6dc39c0c6b9b41a24574afff60c686cb67342ba35d1b871cc4aab005c","f6e0903d1604f8513270054ef4baf74b6efce76d92914c47b0d87372d29516b8","7fdea2336a7956b53549d1ad3686af9d3828cf5defb743334fcff182728f3be4","22a52fa83dc055a4a47570dffea872e9f459bc7ec116eefaee9f28ee640b0a95","e3d09d4d8ba28a4751a1865da943fab74fe7f3def9db558e0d8bb79fa341ef24","87ce85f68707802bcdfc830149d277a2548141f1c05d3b733a30add035a3e560","7e51b26f04a4c7fef49ee225619b334976e1c85f842983a4a09694d05a4d8621","4ec5f00bd39d150f8975794fa1ef31cfa05f121b7eedb2277e71eefd4a6c29fc"]
EXPORT_SHA="d730e0b737eb57b784ed54eeb12b7c03c5928f319024eb9823883fadd862804b"
AUDIT_SHA="971893eb7f570b95c2199f9be12eddec513aea3ba7cb33be0e23010af2d44039"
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
    ck(1<=b<=20,"blocks 21–24 closed or entirely analytic; never allocate them")
    n,old_sha=ORIGINALS[b-1]
    raw=sys.stdin.buffer.read(65001)
    ck(n<len(raw)<=65000,"bounded original+model candidate-free input")
    original=raw[:n];model=raw[n:]
    export=path/"model-export.js"
    audit=path/"audit-anchors.py"
    ck(sha(original)==old_sha and sha(model)==MODELS[b-1]
       and sha(export.read_bytes())==EXPORT_SHA and sha(audit.read_bytes())==AUDIT_SHA,"whole immutable old source/model/original pins")
    m=json.loads(model)
    ck(m["block"]==b and m["blockSHA"]==old_sha,"exact frozen q263 block")
    for p in m["packets"]:
        k=p["k"]
        ck(p["counts"]["slots"]>0 and p["supports"]<=80 and p["counts"]["windows"]<=3000 and p["counts"]["slots"]<=55000
           and 0<=p["lo"]<p["hi"]<=1600 and p["skip"]==[],"bounded original open q263 scope")
        raw,ez=invoke(["node","--max-old-space-size=64",str(export),"owners",str(b),str(k)],original+model,1800000)
        o=json.loads(raw);t=json.loads(ez)
        ck(o["block"]==b and o["packet"]==k and o["ownerSHA"]==p["ownerSHA"] and o["rowsSHA"]==p["rowsSHA"]
           and o["signedForecastSHA"]==p["signedForecastSHA"] and not o["analyticOnly"] and t["mode"]=="owners"
           and 0<=t["powerMax"]<20000 and 0<=t["rssKiB"]<=153600 and 0<=t["elapsedMs"]<44000,"strict raw owner and exporter telemetry")
        ck([x["ordinal"] for x in o["plans"]]==list(range(p["lo"],p["hi"]))
           and all(x["ordinal"]<1600 and x["V"][2]!=14173 for x in o["plans"]),"prior isolated ordinals physically absent")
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
