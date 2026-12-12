# A245212 p53 fixed remainder: guarded deterministic sequential runner and collector.
import argparse,hashlib,json,os,pathlib,resource,subprocess,sys,tempfile,time
WORKER_SHA='2cacee9c454d65d9be070392f8017253cb162134086146a86c9a5716169b94d1'
CAT_SHA='2d7864931b030a37afca2b66bbdfb58d604d6376bcc231d03eb80797dd719f41'
SEL_SHA='3f39581fe7d21e85f6278730937a8c59eab217b8d28b7cc39cb7c9c303206bf0'
MODEL_PINS=["dd4ae0bb85621beccfe0e1150a0cc1445fbf760b7ebf50b0dc3821499e0aeff3","a9ac3ba237f0dd843eea2971c94e15fe1ba4e550a0348afd5b49d6ae3157f887","8e42ef8d1cebf88c9bdc3b76283fe4d288d357883ab763feabcff0193925c06f","ddee89215cba69a42cb6b50633c8faef00367462d93b8e560995e605090c93c0","1ecf758b826cc749fd1a17c6004f847da8f689502d075c5afbd03a31572dff3a","905f9faefac5964924f23cd681b5d59e57f230562f624b26a2391e5c95b6657e","2b455404bd5f9f24badd11a28c83181a99cda8b0bea0ed0478590584a3668a15","9c3459265cb82813342f8d14db988f886c40b0bca25a31f5556d1f41d4b4f3b9","a1ec60d6b5a9d0c98b7f201622e23142ea120b4657fc284ba67a40bcd3fe009a","e716efc551f9e5b1e1fc6d1e7f52e2db42c2a08091b9817e673001f87fbf7073","667e9749326472aad53fa875dc32569b292e527df8d7e2e5f4912a6e654f2344","388543d92d8b38b1e929411a7c0d0a45027d2df021162afd48ef99f284850ac1","b3fbf9c210a5b58e11f30bc65287ba04cf4dbf07084d9d9061a42d49d1ddd852","8089e9a4637b6444932486cef85f8e63d33fe0dadb5c8aed625e8ce53653cf4b","5f3f45bcee39dbfa10a95f58cbd8b464bf857cd0ae9053beb94fc2c2eee685c3","0138b4dc65fd902af8735599a034e5996175c4e1c78b6d5b2f26b48d10e31b61","5c9ca27faebb321e5c30449214f8e39f4a995b80242a6e9e696d83a5fbbcd6a5","2adffd1599cc1b3740ae0b5336337ed0196ae5fa17aa33c1f838ad2f3423daf0","94da3122b826774ccf83cab45acff3b4f5666bfb0444604ed2f57ecafc955ff5","a619e1ecc49f85c1f26aa681a1c8520653b27da0002e70cd4912477ed954ec93","a4d03ca586b6d953f00413bf3256666a19fd7992a7075d271cbf0b4f0c530bb8","26f82d625116a107685dff782561951b32cf72bbd05a422efd6decb68d5a415c","1743fe844b3ba3d12ec05f40a4e8bd304022f1fd58a144829a55437ef41c275e","22cc5ac6744c70ea147fc9e146dde86592a6944604b09a480d02c9435d0dbc45","83462facdbf3f219b7815290c96d1cedbb9618f887eba198d97353b4ce184cb8","b4e4a3b43fe834604f0a6af66bb118034371339f63e767a0fee9d70a9169273d","dff01f05aa3aed39d4ff6912866b5f8132486300767cedb1699d5034c81c28b2","ca632510829689445936f54a258e9ba8cdad7e90c931e617b687b0eb58d778b9","14a4b0f6f423353de7c0675aa1f43f3807a377a8b0f0f39439229b0cd32e5f7a","094f21e0255d1339b06ad1a325589af84eff3e7a31c7f49bae48c9b63dcd7d68","e17acdd13730f197137f0c85172a112b215c5a8f334be4fea7d562e989336294","13a537f791f75a89f38f8af39ddf986d3e4b1a0791dcbe9246de0070a15453b2","5bd8157471811b4c07d06938aa71e232f9bfec8eff5a653d19608b4a75d06541","d7a5e71340114aa25af553b20e7a08864e2364e83ef29cf19341b0d036b43f54","d1cb475fffe134baf791022033a42ef9af857696776b8fba8a86011ab1874edb","16ca9c00b67f6903e388725f0a851b535a14b1ae7f22eab6a3edcb62807c113c","0415eddd66421b5716cc9e7160b6145eaba891ccb58b104879bcb8e1bb53c415","e9e55091fa9f1fb97aa93662e59b55600c6b74386de75ea3114bf02c9901d62c","b3c43c6a73f03ba674b87e7a1c4b1c6844cdfeb7ac24c552b337e55e878ea042","f67f8f5eb2533ce384cc2bb937df34d5d273d200dcc580dfe3cd0ddd138aea7a","230f0ab84c539e01e66439436836a7955664fb75af9be89c0f438dc9bdd39a19"]
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(25000)
def pack(x):return (json.dumps(x,separators=(',',':'))+'\n').encode('ascii')
def h(x):return hashlib.sha256(x).hexdigest()
def fromfile(p,cap,pin):
    assert p.stat().st_size<=cap
    data=p.read_bytes()
    assert len(data)<=cap and h(data)==pin
    return data
def atomic(path,data):
    buf=None
    try:
        with tempfile.NamedTemporaryFile(prefix='.p53-',dir=path.parent,delete=False) as f:
            buf=f.name;f.write(data);f.flush();os.fsync(f.fileno())
        os.link(buf,path)
    finally:
        if buf is not None:os.unlink(buf)
def log(x):
    sys.stdout.buffer.write(pack(x));sys.stdout.buffer.flush()
def local(x,e):
    assert 1<=e<20000 and x>=2
    xk=h0=s0=1
    for k in range(1,e+1):
        xk*=x;s0+=xk;h0+=(k+1)*xk
    return h0,s0,(e+1)*xk
def verify_exact(lines,model,meta,model_digest):
    r=lines[-1];rawrows=lines[:-1]
    assert r['model']==model and r['modelDigest']==model_digest
    assert r['slots']==meta['slots'] and r['comparisons']==len(rawrows)==r['gates']['different']
    assert r['peakZ']<=meta['maxZBits'] and r['peakPow']<=meta['maxPowerBits']
    assert sum(r['gates'].values())==meta['slots'] and r['actualExponent']<20000
    stable={k:v for k,v in r.items() if k not in ('rssKiB','elapsedMs','receiptDigest')}
    assert h(pack(stable))==r['receiptDigest']
    start=time.monotonic();hh=hashlib.sha256()
    for x in rawrows:
        p,q,rr,b,c,d,a0,b0,v=x['residual'];hh.update(pack(x['residual']))
        assert p==53 and p<q<rr and (p,q,rr)!=(53,131,1361) and v in (p,q,rr)
        assert 1<=b<20000 and 1<=c<20000 and 1<=d<20000
        D,H,S=2,1,1
        for base,exp in ((2,36),(p,b),(q,c),(rr,d)):
            k,s,u=local(base,exp);D*=u;H*=k;S*=s
        direct=H+S-D
        assert direct!=0 and direct==int(a0) and direct*(v-1)**2==int(b0)
        assert time.monotonic()-start<44
    assert hh.hexdigest()==r['exactResidualDigest']
    return {k:v for k,v in r.items() if k not in ('rssKiB','elapsedMs')}
def captured(raw):
    assert len(raw)<=2000000 and raw.endswith(b'\n')
    result=[json.loads(z) for z in raw.splitlines()]
    a=result[-1]
    assert a['elapsedMs']<44000 and a['rssKiB']<=150*1024
    return result
p=argparse.ArgumentParser()
p.add_argument('--catalog',type=pathlib.Path,required=True);p.add_argument('--manifest',type=pathlib.Path,required=True)
p.add_argument('--worker',type=pathlib.Path);p.add_argument('--out',type=pathlib.Path)
p.add_argument('--mode',choices=('model','exact'),default='model')
p.add_argument('--lo',type=int,required=True);p.add_argument('--hi',type=int,required=True)
p.add_argument('--exact-scope',default='');p.add_argument('--verbose',action='store_true')
a=p.parse_args()
assert 1<=a.lo<=a.hi<=41
assert a.exact_scope==(f'p53-fixed:{a.lo}-{a.hi}' if a.mode=='exact' else '')
catalog=fromfile(a.catalog,400000,CAT_SHA).splitlines(keepends=True)
manifest=fromfile(a.manifest,15000,SEL_SHA).splitlines()
assert len(catalog)==1260 and len(manifest)==41
rows=[json.loads(x) for x in manifest]
assert [j for x in rows for j in range(*x['range']) if j not in x['omitted']]==[j for j in range(1260) if j!=488]
assert sum(x['slots'] for x in rows)==2106146 and sum(x['windows'] for x in rows)==83387
assert all(x['id']==i and x['rows']<=80 and x['slots']<=55000 for i,x in enumerate(rows,1))
if a.worker:
    worker=fromfile(a.worker,40000,WORKER_SHA)
    base=['node','--max-old-space-size=64',str(a.worker.resolve())]
    env=os.environ.copy()
else:
    worker=os.environ['P53_WORKER'].encode('ascii')
    assert len(worker)<=40000 and h(worker)==WORKER_SHA
    base=['node','--max-old-space-size=64','-e','process.argv.splice(1,0,"worker.js");eval(process.env.P53_WORKER)']
    env=os.environ.copy()
if a.out:a.out.mkdir(parents=True,exist_ok=True)
union=hashlib.sha256(); aggregate={};slots=0; comparisons=0
def run(id,stage,x,payload,md=''):
    file=a.out/f'{id:03d}-{stage}.raw.ndjson' if a.out else None
    if file and file.exists():
        assert file.stat().st_size<=2000000
        return file.read_bytes()
    cmd=['timeout','-k','1','45']+base+[stage,str(id),str(a.manifest.resolve())]+([md] if stage=='exact' else [])
    y=subprocess.run(cmd,input=payload,stdout=subprocess.PIPE,stderr=subprocess.PIPE,env=env,check=False)
    if y.returncode or y.stderr:
        if a.out:
            tag=a.out/f'{id:03d}-{stage}.fail-{time.time_ns()}'
            atomic(pathlib.Path(str(tag)+'.stdout'),y.stdout);atomic(pathlib.Path(str(tag)+'.stderr'),y.stderr)
        log({'selector':id,'stage':stage,'exit':y.returncode,'stdout':y.stdout.decode('ascii','replace'),'stderr':y.stderr.decode('ascii','replace')})
        raise RuntimeError('stopped without running later selectors')
    if file:atomic(file,y.stdout)
    if a.verbose:log({'selector':id,'stage':stage,'raw':y.stdout.decode('ascii')})
    return y.stdout
for id in range(a.lo,a.hi+1):
    x=rows[id-1]
    payload=b''.join(catalog[j] for j in range(*x['range']) if j!=488)
    assert len(payload)==x['bytes'] and h(payload)==x['packetSHA']
    model_raw=run(id,'model',x,payload)
    only,=captured(model_raw);model=only['model'];md=only['modelDigest']
    assert md==MODEL_PINS[id-1]==h(pack(model)) and only['terminalTests']==0 and model['maxFixedExponent']<20000
    assert model['branch']=='fixed' and model['selector']==id and model['packetPlan']==x
    assert model['ownSlots']==x['slots'] and model['ownWindows']==x['windows']
    if a.mode=='model':
        commit={'id':id,'packetSHA':x['packetSHA'],'modelDigest':md,'slots':x['slots'],'windows':x['windows'],
            'ownerDigest':model['ownerDigest'],'supportOwnerDigest':model['supportOwnerDigest'],'maxFixedExponent':model['maxFixedExponent']}
    else:
        exact_raw=run(id,'exact',x,payload,md)
        result=captured(exact_raw)
        b=verify_exact(result,model,x,md)
        full=b''.join(pack(y) for y in result[:-1])+pack(b)
        if a.out:
            can=a.out/f'{id:03d}-exact.receipt.ndjson'
            if can.exists():assert can.read_bytes()==full
            else:atomic(can,full)
        commit={'id':id,'packetSHA':x['packetSHA'],'modelDigest':md,'slots':x['slots'],'windows':x['windows'],'gates':b['gates'],
            'receiptDigest':b['receiptDigest'],'fullReceiptSHA':h(full),'rayDigest':b['rayDigest'],
            'nonemptySupportRayDigest':b['nonemptySupportRayDigest'],'exactResidualDigest':b['exactResidualDigest'],'comparisons':b['comparisons'],
            'verifiedResiduals':len(result)-1}
        for k,z in b['gates'].items():aggregate[k]=aggregate.get(k,0)+z
        comparisons+=b['comparisons']
    slots+=x['slots'];union.update(pack(commit));log(commit)
    assert resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
assert slots==sum(x['slots'] for x in rows[a.lo-1:a.hi])
if a.mode=='exact':assert sum(aggregate.values())==slots and comparisons==aggregate['different']
log({'aggregate':{'mode':a.mode,'lo':a.lo,'hi':a.hi,'selectors':a.hi-a.lo+1,'slots':slots,
 'windows':sum(x['windows'] for x in rows[a.lo-1:a.hi]),'gates':aggregate,'comparisons':comparisons,'unionDigest':union.hexdigest()}})
