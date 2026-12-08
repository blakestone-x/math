# Resumable sequential near-pair complement runner. Staged, not authorized for broad exact use.
import argparse, hashlib, json, os, pathlib, resource, subprocess, tempfile, time
CATALOG='0625c34a5f3bcc8744dfbabccdfd97ff71f488cb137f27fe26c3d55685b1756d'; MANIFEST='6455a768cfdd916c6f27dc7edd0bc9cd930294e58a6b5ef53a358a22bb2f19cf'; MERKLE='5652901040a513d8ac07c69bd8b03a13359a92b705897c175c462d3f32152ed6'; WORKER='368948b5ab2c35347bd6c9087b9e8040c8f218516c8707a4280b541a47feb8ff'; COUNT=625
H=lambda x:hashlib.sha256(x).digest()
def pack(o):return (json.dumps(o,separators=(',',':'))+'\n').encode('ascii')
def filehash(fd):
    h=hashlib.sha256()
    for x in iter(lambda:fd.read(65536),b''):h.update(x)
    return h.hexdigest()
def levels(rows):
    out=[[H(b'leaf\0'+pack(x)) for x in rows]]
    while len(out[-1])>1:
        prior=out[-1]
        out.append([H(b'node\0'+prior[i]+prior[min(i+1,len(prior)-1)]) for i in range(0,len(prior),2)])
    return out
def path(lev,idx):
    p=[]
    for row in lev[:-1]:
        p.append(row[min(idx^1,len(row)-1)].hex());idx//=2
    return p
def atomic(path,content):
    t=None
    try:
        with tempfile.NamedTemporaryFile(dir=path.parent,prefix='.q97-',delete=False) as fd:
            t=fd.name;fd.write(content);fd.flush();os.fsync(fd.fileno())
        # Existing files are immutable, including results of interrupted runs.
        os.link(t,path)
    finally:
        if t is not None:os.unlink(t)
def validated(raw,row,mode):
    assert 0<len(raw)<=2000000 and raw[-1:]==b'\n'
    rows=[json.loads(s) for s in raw.splitlines()]
    final=rows.pop()
    assert final['plan']==row and final['actualExponent']<20000 and final['elapsedMs']<44000
    assert final['rssKiB']<=150*1024 and final['modelMaximumRuns']<=row['slots']
    if mode=='model':
        assert not rows and final['terminalTests']==0
    else:
        assert final['numSlots']==row['slots'] and final['numRuns']<=final['modelMaximumRuns']
        assert sum(final['gates'].values())==row['slots'] and len(rows)==final['numComparisons']==final['gates']['nonzeroResidual']
        h=hashlib.sha256()
        for x in rows:
            u,e,v,f,r,d,direct,scaled,rb=x['residual']
            h.update(pack(x['residual']))
            assert (u,v)==(row['first'][0],row['first'][2]) and (u!=59 or e>=15)
            assert 1<=e<20000 and 1<=f<20000 and 1<=d<20000 and r>=101
            # A separately written direct local-divisor check, only for logged
            # residues. No broad comparison on rejected rays.
            def local(y,k):
                z=1;s=1;a=1
                for i in range(1,k+1):z*=y;s+=z;a+=(i+1)*z
                return a,s,(k+1)*z
            h2,s2,u2=local(2,36);hu,su,uu=local(u,e);hv,sv,uv=local(v,f);hr,sr,ur=local(r,d)
            orig=h2*hu*hv*hr+s2*su*sv*sr-2*u2*uu*uv*ur
            assert orig!=0 and orig==int(direct) and int(scaled)==orig*(r-1)**2 and rb==(r**d).bit_length()
        assert h.hexdigest()==final['exactResidualDigest']
        det={k:v for k,v in final.items() if k not in ('receiptDigest','rssKiB','elapsedMs')}
        assert H(pack(det)).hex()==final['receiptDigest']
    canonical={k:v for k,v in final.items() if k not in ('rssKiB','elapsedMs')}
    return b''.join(pack(x) for x in rows)+pack(canonical)
p=argparse.ArgumentParser()
for k in ('catalog','manifest','worker','out'):p.add_argument('--'+k,type=pathlib.Path,required=True)
p.add_argument('--lo',type=int,required=True);p.add_argument('--hi',type=int,required=True)
p.add_argument('--mode',choices=('model','exact'),default='model')
p.add_argument('--exact-scope',default='')
a=p.parse_args()
assert 1<=a.lo<=a.hi<=COUNT
if a.mode=='exact':assert a.exact_scope==f'q97:{a.lo}-{a.hi}'
else:assert not a.exact_scope
assert a.worker.stat().st_size<=50000 and H(a.worker.read_bytes()).hex()==WORKER
assert a.manifest.stat().st_size<=700000
m=a.manifest.read_bytes()
assert H(m).hex()==MANIFEST
manifest=[json.loads(x) for x in m.splitlines()]
lev=levels(manifest)
assert len(manifest)==COUNT and lev[-1][0].hex()==MERKLE
a.out.mkdir(parents=True,exist_ok=True)
selected=set(range(a.lo,a.hi+1)); completed=set()
with a.catalog.open('rb') as cat:
    assert filehash(cat)==CATALOG
    cat.seek(0)
    mpos=ordinal=0; packet=[]
    for line in cat:
        assert len(line)<700
        if not line.startswith(b'C,'):continue
        row=manifest[mpos]
        if row['selector'] in selected:packet.append(line)
        ordinal+=1
        if ordinal<row['range'][1]:continue
        assert ordinal==row['range'][1]
        ident=row['selector']
        if ident in selected:
            data=b''.join(packet)
            assert len(data)==row['bytes'] and H(data).hex()==row['packetDigest']
            payload=pack(dict(row=row,proof=path(lev,mpos)))+data
            stem=a.out/f'q97-{a.mode}-{ident:04}'
            rawfile=stem.with_suffix('.raw.ndjson'); canonicalfile=stem.with_suffix('.receipt.ndjson')
            if rawfile.exists():
                assert rawfile.stat().st_size<=2000000
                raw=rawfile.read_bytes()
            else:
                assert not canonicalfile.exists()
                started=time.monotonic()
                result=subprocess.run(['timeout','-k','1','45','node','--max-old-space-size=64',
                     str(a.worker.resolve()),a.mode,str(ident)],input=payload,stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=False)
                millis=round((time.monotonic()-started)*1000)
                if result.returncode!=0 or result.stderr:
                    mark=stem.parent/(stem.name+f'.failed-{time.time_ns()}')
                    atomic(mark.with_suffix(mark.suffix+'.stdout'),result.stdout)
                    atomic(mark.with_suffix(mark.suffix+'.stderr'),result.stderr)
                    raise RuntimeError(f'selector {ident}, exit {result.returncode}: stopped, no further selectors attempted')
                raw=result.stdout
                atomic(rawfile,raw)
            canonical=validated(raw,row,a.mode)
            if canonicalfile.exists():assert canonicalfile.read_bytes()==canonical
            else:atomic(canonicalfile,canonical)
            print(json.dumps(dict(selector=ident,slots=row['slots'],sha256=H(canonical).hex()),separators=(',',':')),flush=True)
            completed.add(ident)
            if completed==selected:break
        packet=[];mpos+=1
    assert completed==selected
