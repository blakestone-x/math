# Deterministic candidate-free p53 remainder packet plans. No terminal mode.
import hashlib,json,resource,sys,time
start=time.monotonic()
assert len(sys.argv) in (3,4) and sys.argv[1] in ('fixed','ordinary') and sys.argv[2] in ('summary','manifest','packet')
kind,mode=sys.argv[1:3]
assert (mode=='packet')==(len(sys.argv)==4)
goal=int(sys.argv[3]) if mode=='packet' else 0
if mode=='packet':assert 1<=goal<=1000
def sha():return hashlib.sha256()
def pack(x):return (json.dumps(x,separators=(',',':'))+'\n').encode('ascii')
def guard():
    assert time.monotonic()-start<44 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
def h(b):return hashlib.sha256(b).hexdigest()
fixed_rows='2d7864931b030a37afca2b66bbdfb58d604d6376bcc231d03eb80797dd719f41'
support='a378970bc1e7433b5f4944c62234653d52f80cf58d75677cbd2c9ea1c02756f4'
ordinary=[[59,75,1056,"7ab85d35a4c853f67789ea6de4ad88d478c71747cdd1e986ffc7760bbaef7c4e",268],[61,83,1065,"59e3e74b8e4d2cd12901692b33967696778c126574952bc6bc3bd61cd193dff2",302],[67,111,1477,"1861b90564bbdc021430a55a0a01459159b683a6026147dc6df26b660045826d",289],[71,121,1468,"f3ed209bc4030e527ee15cc1f4ac18c8fd1321094d9fb4122dd610ab70a70467",276],[73,135,1689,"96d53204de8dcea64d2213936ba494091adbc1139007040602dc0b24cd2ac2a3",265],[79,197,2722,"0122c9f3da3e5538a774a5da0dc5fef29985616a3f0edb464e465462403efa2a",307],[83,254,3547,"28595ddb3b4308a8c756b6aad6532aaa4115f5a7b52d786610bb04697067d96a",380],[89,358,5701,"01e33c83a974362e0d20218b71371d82988aa9519e3c4f94ebd0de2fd028c85d",390],[97,632,11314,"2bf23da1e05b676fa84cfbef7ecbdb36417b4d492f09e9b58414ecfbeb6c67c8",460],[101,902,18051,"3cf73213ddc9be1a2679c6d3c50b1f170c6b29e0a0628b613ba5bfb3ee946390",662],[103,1055,23344,"a10e6a01b80e483dfda806354f5c0c8ef250e77fa7ae5e3bf496f54ca0cae42d",576],[107,1724,44875,"8b144cbea0851abe004025cc49dfbd9fdd8c24683b304054cf49e3fb8b4204e0",724],[109,2283,66695,"06bb4636c7bea229edb64861ad48f6837201008d07752bbb1ff3c19d7226d870",892],[113,5018,205398,"d95ba498030d86992a22ef1c565ba8e431ea44591c8b4cffe0e8f8d20a968d59",1191]]
bucket=[];state=None; packet=None;wide=0; kept=0
whole=sha();included=sha();support_hash=sha();prev=(0,0);qoff=-1;qidx=-1;qhash=sha();qs=0;seen=0
oldRange=None
def close():
    global state
    if state is None:return
    state['packetSHA']=state.pop('hasher').hexdigest()
    assert 1<=state['slots']<=55000 and state['bytes']<=60000
    assert state['rows']<= (80 if kind=='fixed' else 2200)
    assert state['range'][1]-state['range'][0]==state['rows']+len(state['omitted'])
    bucket.append(state);state=None
def add(q,ord,key,line,slots,windows,z,powBits,actual):
    global state,packet,wide,kept
    if state and (q!=state['q'] or state['slots']+slots>55000 or state['bytes']+len(line)>60000 or
        state['rows']==(80 if kind=='fixed' else 2200)):close()
    if not state:
        state=dict(id=len(bucket)+1,q=q,range=[ord,ord],first=key,last=key,omitted=[],rows=0,
           windows=0,slots=0,bytes=0,maxZBits=0,maxPowerBits=0,maxKnownExponent=0,hasher=sha())
    previous=state['range'][1]
    if ord!=previous:
        assert kind=='fixed' and previous==488 and ord==489
        state['omitted'].append(488)
    state['last']=key;state['range'][1]=ord+1
    state['rows']+=1;state['windows']+=windows;state['slots']+=slots;state['bytes']+=len(line)
    state['hasher'].update(line);included.update(line);wide+=slots;kept+=1
    state['maxZBits']=max(state['maxZBits'],z);state['maxPowerBits']=max(state['maxPowerBits'],powBits)
    state['maxKnownExponent']=max(state['maxKnownExponent'],actual)
    if goal==state['id']:
        if packet is None:packet=bytearray()
        packet.extend(line)
for raw in sys.stdin.buffer:
    assert raw.endswith(b'\n') and len(raw)<800
    whole.update(raw)
    if kind=='fixed':
        r=json.loads(raw);v=r['V'];u,q,p=v
        assert u==53 and u<q<p and (q,p)>prev
        prev=(q,p);support_hash.update(f'{u},{q},{p}\n'.encode())
        assert r['slots']<=6180 and r['windows']<=154 and r['zMax']<=3360 and r['powerBits']<=36949
        if seen==488:
            assert v==[53,131,1361] and r['slots']==4 and r['windows']==1
        else:
            assert v!=[53,131,1361]
            # zMax-1 is a terminal degree cap, independent of the prospective trial power bit cap.
            add(0,seen,v,raw,r['slots'],r['windows'],r['zMax'],r['powerBits'],max(0,r['zMax']-1))
    else:
        qp,rawOwner=raw.split(b',',1);q=int(qp)
        owner=list(map(int,rawOwner.strip().split(b',')))
        assert len(owner)==8
        u,e,v,f,lo,hi,rb,pb=owner
        if qidx<0 or ordinary[qidx][0]!=q:
            if qidx>=0:
                assert (qoff+1,qs,qhash.hexdigest())==tuple(ordinary[qidx][1:4])
            qidx+=1;assert q==ordinary[qidx][0];qoff=-1;qs=0;qhash=sha()
            prev=(0,0,0)
        qoff+=1; qhash.update(rawOwner)
        assert sorted((u,v))==[53,q] and (u,e,f)>prev and 1<=f<=138 and 1<=e<=55 and 2<=lo<=hi<=91
        prev=(u,e,f)
        assert 6<=rb<=34 and pb==rb*(hi-1)<=1500
        width=hi-lo+1;qs+=width
        if q==67 and qoff==110:
            assert owner==[67,4,53,4,6,8,17,119] and width==3
        else:
            assert not(q==67 and (u,e)==(67,4))
            add(q,qoff,owner[:4],rawOwner,width,1,ordinary[qidx][4],pb,max(e+1,f+1,hi-1))
    seen+=1
    if seen%256==0:guard()
close()
if kind=='fixed':
    assert (seen,kept,wide)==(1260,1259,2106146)
    assert whole.hexdigest()==fixed_rows and support_hash.hexdigest()==support
else:
    assert (qoff+1,qs,qhash.hexdigest())==tuple(ordinary[qidx][1:4]) and qidx+1==len(ordinary)
    assert (seen,kept,wide)==(12948,12947,388399)
assert len(bucket)>0 and sum(s['rows'] for s in bucket)==kept and sum(s['slots'] for s in bucket)==wide
assert all(z['id']==j for j,z in enumerate(bucket,1))
if kind=='fixed':
    owned=[i for row in bucket for i in range(*row['range']) if i not in row['omitted']]
    assert owned==[i for i in range(1260) if i!=488]
else:
    for q,ncol,_,_,_ in ordinary:
        owned=[i for row in bucket if row['q']==q for i in range(*row['range']) if i not in row['omitted']]
        assert owned==[i for i in range(ncol) if (q,i)!=(67,110)]
manifest=b''.join(pack(x) for x in bucket)
assert h(manifest)=={'fixed':'3f39581fe7d21e85f6278730937a8c59eab217b8d28b7cc39cb7c9c303206bf0','ordinary':'35381420616220816fff8c9d4211e9b6ab6a7c82fb40ecc32e7878f34eb8511c'}[kind]
replay=dict(kind=kind,unit='support' if kind=='fixed' else 'affine owner column',
 scopeOriginal=seen,scopeKept=kept,slots=wide,windows=sum(r['windows'] for r in bucket),
 selectors=len(bucket),resourceMaximums={k:max(r[k] for r in bucket) for k in ('rows','windows','slots','bytes','maxZBits','maxPowerBits','maxKnownExponent')},
 originalSHA=whole.hexdigest(),retainedSHA=included.hexdigest(),manifestSHA=h(manifest),
 first=bucket[0],last=bucket[-1],smallest=min((r for r in bucket if r['slots']),key=lambda r:(r['slots'],r['rows'],r['id'])))
guard()
if mode=='summary':sys.stdout.buffer.write(pack(replay))
elif mode=='manifest':sys.stdout.buffer.write(manifest)
else:
    assert 1<=goal<=len(bucket) and packet is not None
    row=bucket[goal-1]
    assert len(packet)==row['bytes'] and h(packet)==row['packetSHA']
    sys.stdout.buffer.write(packet)
