import hashlib,json,sys
from collections import Counter
from math import prod
from pathlib import Path
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(20000)
def pack(a):return (json.dumps(a,separators=(',',':'))+'\n').encode()
def sha(b):return hashlib.sha256(b).hexdigest()
r=Path(sys.argv[1]).read_bytes()
assert sha(r)=='6455a768cfdd916c6f27dc7edd0bc9cd930294e58a6b5ef53a358a22bb2f19cf'
rows=[json.loads(line) for line in r.splitlines()]
assert len(rows)==625
d=Path(sys.argv[2]);acc=Counter();counts=Counter();res=[]
gates=['composite','notDivisibleByR','zeroCoefficient','valuationBit','aboveExactValuation','nonzeroResidual']
def local(p,e):
    s=h=power=1
    for i in range(1,e+1):power*=p;s+=power;h+=(i+1)*power
    return h,s,(e+1)*power
def residual(k):
    a,e,b,f,r,v,orig,scaled,z=k
    assert (a,b) in [(59,97),(97,59)] and r>=101 and r.bit_length()<=41 and (a!=59 or e>=15)
    H,S,U=map(prod,zip(local(2,36),local(a,e),local(b,f),local(r,v)))
    direct=H+S-2*U
    assert direct and direct==int(orig) and int(scaled)==direct*(r-1)**2 and (r**v).bit_length()==z
for j,a in enumerate(rows,1):
    assert j==a['selector'] and a['range'][0]==acc['columns'] and a['range'][1]-a['range'][0]==a['columns']
    p=d/f'q97-exact-{j:04}.receipt.ndjson';b=p.read_bytes()
    seq=[json.loads(x) for x in b.splitlines()];f=seq.pop()
    assert f['plan']==a and f['numSlots']==a['slots'] and list(f['gates'])==gates and sum(f['gates'].values())==a['slots']
    assert len(seq)==f['numComparisons']==f['gates']['nonzeroResidual']
    assert f['numSingletonRuns']<=f['numRuns']<=f['modelMaximumRuns']<=a['slots']
    assert f['actualExponent']<20000 and f['maxZBits']<=a['maxZBits'] and f['maxYBits']<=a['maxPowerBits']
    assert sha(pack({k:v for k,v in f.items() if k!='receiptDigest'}))==f['receiptDigest']
    assert sum(x['columns'] for x in f['prefixReceipts'])==a['columns']
    assert sum(x['slots'] for x in f['prefixReceipts'])==a['slots']
    assert sum(x['runs'] for x in f['prefixReceipts'])==f['numRuns']
    for k in gates:assert sum(x['gates'][k] for x in f['prefixReceipts'])==f['gates'][k]
    assert sha(b''.join(pack(x['residual']) for x in seq))==f['exactResidualDigest']
    for x in seq:residual(x['residual']);res.append([j,x['residual']])
    counts.update(f['gates'])
    acc.update(columns=a['columns'],slots=a['slots'],runs=f['numRuns'],singletons=f['numSingletonRuns'])
    print(json.dumps([j,a['columns'],a['slots'],f['numRuns'],[f['gates'][k] for k in gates],sha(b)],separators=(',',':')))
assert acc['columns']==346807 and acc['slots']==93462837 and sum(counts.values())==acc['slots']
Path('final-audit.json').write_bytes(pack(dict(selectors=len(rows),totals=dict(acc),gates=dict(counts),residuals=res)))
