# Independent arithmetic-only verification and deterministic grouping of the frozen catalog.
# No recovery of r, divisibility or terminal equality in any mode.
import sys, json, hashlib, resource, time
from functools import lru_cache
start=time.monotonic()
assert len(sys.argv) in (2,3) and sys.argv[1] in ('summary','manifest','prefixes','model-packet','pilot-packets')
mode=sys.argv[1]
assert (len(sys.argv)==3)==(mode=='model-packet')
requested=int(sys.argv[2]) if mode=='model-packet' else 0
if mode=='model-packet':assert 1<=requested<=2000
requests={1,313,625} if mode=='pilot-packets' else ({requested} if requested else set())
packets={k:[] for k in requests}
sha=lambda :hashlib.sha256()
def pack(row): return (json.dumps(row,separators=(',',':'))+'\n').encode('ascii')
def merkle_leaf(row):
    return hashlib.sha256(b'leaf\0'+pack(row)).digest()
def merkle_node(a,b):
    return hashlib.sha256(b'node\0'+a+b).digest()
def merkle_levels(rows):
    levels=[[merkle_leaf(row) for row in rows]]
    while len(levels[-1])>1:
        a=levels[-1]
        levels.append([merkle_node(a[i],a[min(i+1,len(a)-1)]) for i in range(0,len(a),2)])
    return levels
def merkle_proof(levels,selector):
    i=selector-1;proof=[]
    for a in levels[:-1]:
        proof.append(a[min(i^1,len(a)-1)].hex());i//=2
    return proof
def guard():
    assert time.monotonic()-start<43 and resource.getrusage(resource.RUSAGE_SELF).ru_maxrss<=150*1024
def roll(rows):
    h=sha()
    for row in rows: h.update(pack(row))
    return h.hexdigest()
T=1<<37;G=36*T+1;J=T-1
MAXSLOTS=150000;MAXCOLS=2200;MAXPACKET=160000
prefixes=[(59,e,97) for e in range(15,511)]+[(97,e,59) for e in range(1,423)]
catalogHash=sha(); globalCols=sha()
bands=[]; pinRows=[]; footer=None
totalCols=totalSlots=0; previousF=0
prefixHash=sha(); prefixCol=prefixSlots=prefixMaxf=prefixMaxd=prefixMaxR=prefixMaxPow=0
prefixStart=0
band=None
@lru_cache(maxsize=4096)
def loc(base,e):
    assert base in (59,97) and 1<=e and e+1<20000
    x=base**e
    u=(e+1)*x
    s=(base*x-1)//(base-1)
    return (base*u-s)//(base-1),s,u,x.bit_length()
@lru_cache(maxsize=1)
def prefix(u,e,v):
    hu,su,uu,ub=loc(u,e)
    H,S,W=G*hu,J*su,37*T*uu
    native=H*v-W*(v-1)
    assert native!=0
    R=(1+H*v//(-native)) if native<0 else 0
    return H,S,W,R,ub
def newband(owner):
    return dict(selector=len(bands)+1,range=[totalCols,totalCols],first=owner,last=owner,
         columns=0,slots=0,bytes=0,maxf=0,maxd=0,maxRbits=0,maxPowerBits=0,maxZBits=0,
         maxUPowerBits=0,maxVPowerBits=0,maxActualFixedExponent=0,packet=sha(),owners=sha())
def closeband():
    global band
    if band is None:return
    assert band['columns']==band['range'][1]-band['range'][0] and 1<=band['slots']<=MAXSLOTS
    assert band['columns']<=MAXCOLS and band['bytes']<=MAXPACKET
    band['packetDigest']=band.pop('packet').hexdigest()
    band['ownerDigest']=band.pop('owners').hexdigest()
    bands.append(band);band=None
    guard()
for line in sys.stdin.buffer:
    assert footer is None and len(line)<700 and line.endswith(b'\n')
    catalogHash.update(line)
    if line.startswith(b'C,'):
        fields=line.rstrip(b'\n').split(b',')
        assert len(fields)==11 and len(pinRows)<len(prefixes)
        u,e,v,f,lo,hi,rb,pb,zcap,R=map(int,fields[1:])
        assert (u,e,v)==prefixes[len(pinRows)] and f>previousF and f>=(1 if u==59 else 511)
        assert 1<=f<=1479 and 2<=lo<=hi<=518 and 7<=rb<=41 and 0<pb<=11517
        assert pb==rb*(hi-1) and 0<=R<=294757782
        width=hi-lo+1
        H,S,W,R0,ub=prefix(u,e,v)
        hv,sv,uv,vb=loc(v,f)
        P,Q,eta=H*hv,S*sv,W*uv-H*hv
        assert R==R0 and eta>0 and zcap==max(P.bit_length(),rb+Q.bit_length())
        g0,g1=lo*eta-Q,hi*eta-Q
        n0,n1=(lo-1)*P+Q,(hi-1)*P+Q
        assert 0<g0<=g1 and n0>100*g0 and n1>100*g1
        if R:assert n0<=R*g0 and n1<=R*g1
        ends=[]
        for N,G0 in [(n0,g0),(n1,g1)]:
            k=N.bit_length()-G0.bit_length()
            assert k>=1
            ends.append(k-(N<G0<<k))
        lower=max(6,min(ends));upper=max(ends)+2
        if R:upper=min(upper,R.bit_length())
        assert rb==upper and lower<rb and (hi-1)*lower<zcap
        assert ub<=7*e and vb<=7*f
        sourceOwner=b','.join(fields[1:9])+b'\n'
        this=[u,e,v,f]
        if band is not None and (band['first'][0]!=u or band['slots']+width>MAXSLOTS or
             band['columns']==MAXCOLS or band['bytes']+len(line)>MAXPACKET):
            closeband()
        if band is None:band=newband(this)
        totalCols+=1;totalSlots+=width
        band['range'][1]=totalCols;band['last']=this;band['columns']+=1;band['slots']+=width;band['bytes']+=len(line)
        quotas=[('maxf',f),('maxd',hi-1),('maxRbits',rb),('maxPowerBits',pb),('maxZBits',zcap),
            ('maxUPowerBits',ub),('maxVPowerBits',vb),('maxActualFixedExponent',max(e+1,f+1))]
        for key,val in quotas:band[key]=max(band[key],val)
        band['packet'].update(line);band['owners'].update(sourceOwner)
        if band['selector'] in requests:packets[band['selector']].append(line)
        globalCols.update(sourceOwner);prefixHash.update(sourceOwner)
        prefixCol+=1;prefixSlots+=width
        prefixMaxf=max(prefixMaxf,f);prefixMaxd=max(prefixMaxd,hi-1)
        prefixMaxR=max(prefixMaxR,rb);prefixMaxPow=max(prefixMaxPow,pb)
        previousF=f
    elif line.startswith(b'P,'):
        encoded,dig=line[2:-1].rsplit(b',',1); row=json.loads(encoded)
        u,e,v=prefixes[len(pinRows)]
        assert (row['u'],row['e'],row['v'])==(u,e,v)
        assert (row['columns'],row['slots'])==(prefixCol,prefixSlots)
        assert (row['peakF'],row['peakD'],row['peakRbits'],row['peakPowerBits'])==(prefixMaxf,prefixMaxd,prefixMaxR,prefixMaxPow)
        assert prefixHash.hexdigest().encode('ascii')==dig
        pinRows.append(dict(u=u,e=e,v=v,range=[prefixStart,totalCols],columns=prefixCol,slots=prefixSlots,
            ownerDigest=dig.decode('ascii'),rowDigest=hashlib.sha256(encoded+b'\n').hexdigest()))
        prefixStart=totalCols
        prefixCol=prefixSlots=prefixMaxf=prefixMaxd=prefixMaxR=prefixMaxPow=previousF=0
        prefixHash=sha()
        guard()
    elif line.startswith(b'F,'):
        assert prefixCol==0 and len(pinRows)==len(prefixes)
        closeband()
        footer=json.loads(line[2:])
    else:raise AssertionError('off-schema catalog')
assert footer==dict(catCols=346807,catSlots=93462837,catPrefixes=918,excCols=529,excSlots=10843,
    rowDigest='ac2f17b6aa7f6ec6f781bf3ba652e19d2203a594e9df8208f2952c83197e68a1',
    columnDigest='3f130c4c6ef676b4e4d4bbd62e24704736d7c194df7e7c93cd88ca68c2ad672b',maxMaterializedExponent=1480)
assert (totalCols,totalSlots)==(footer['catCols'],footer['catSlots'])
assert sum(x['columns'] for x in bands)==totalCols and sum(x['slots'] for x in bands)==totalSlots
assert sum(x['columns'] for x in pinRows)==totalCols and sum(x['slots'] for x in pinRows)==totalSlots
assert sum(x['columns']!=0 for x in pinRows)==803 and len(pinRows)==918
assert all(x['selector']==k and x['range'][0]==(0 if k==1 else bands[k-2]['range'][1]) for k,x in enumerate(bands,1))
minima=[]
for u in (59,97):
    chosen=[x for x in bands if x['first'][0]==u]
    assert chosen and all(x['last'][0]==u for x in chosen)
    c=min(chosen,key=lambda x:(x['slots'],x['columns'],x['selector']))
    minima.append(c)
levels=merkle_levels(bands)
summary=dict(selectorRoot=levels[-1][0].hex(),excluded={'u':59,'firstE':1,'lastE':14,'columns':529,'slots':10843},
    frozenParent=footer,catalogDigest=catalogHash.hexdigest(),fullOwnerDigest=globalCols.hexdigest(),
    manifestDigest=roll(bands),prefixDigest=roll(pinRows),prefixes=len(pinRows),
    nonemptyPrefixes=803,selectors=len(bands),columns=totalCols,slots=totalSlots,
    maxSlots=max(x['slots'] for x in bands),maxColumns=max(x['columns'] for x in bands),
    maxBytes=max(x['bytes'] for x in bands),maxf=max(x['maxf'] for x in bands),maxd=max(x['maxd'] for x in bands),
    maxRbits=max(x['maxRbits'] for x in bands),maxPowerBits=max(x['maxPowerBits'] for x in bands),
    maxZBits=max(x['maxZBits'] for x in bands),maxUPowerBits=max(x['maxUPowerBits'] for x in bands),
    maxVPowerBits=max(x['maxVPowerBits'] for x in bands),maxActualFixedExponent=max(x['maxActualFixedExponent'] for x in bands),
    smallestByOrientation=minima)
guard()
if mode=='summary':
    sys.stdout.buffer.write(pack(summary))
elif mode=='manifest':
    for row in bands:sys.stdout.buffer.write(pack(row))
elif mode=='prefixes':
    for row in pinRows:sys.stdout.buffer.write(pack(row))
else:
    for requested in sorted(requests):
        assert 1<=requested<=len(bands)
        row=bands[requested-1]; data=b''.join(packets[requested])
        assert len(data)==row['bytes'] and hashlib.sha256(data).hexdigest()==row['packetDigest']
        sys.stdout.buffer.write(pack({'row':row,'proof':merkle_proof(levels,requested)})+data)
print(json.dumps(dict(rssKiB=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
  elapsedMs=round((time.monotonic()-start)*1000)),separators=(',',':')),file=sys.stderr)
