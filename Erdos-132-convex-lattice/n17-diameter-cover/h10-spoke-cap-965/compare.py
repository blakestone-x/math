from pathlib import Path
from ast import literal_eval
import json
H=Path(__file__).resolve().parent
a={}
for line in (H/'python.out').read_text().splitlines():
 m,s=line.split(' ',1);a[int(m)]={','.join(map(str,k)):v for k,v in literal_eval(s)}
b={}
for line in (H/'js.out').read_text().splitlines():
 m,s=line.split(' ',1);b[int(m)]=json.loads(s)
assert a==b
ns=[sum(x.values()) for m,x in sorted(a.items())]
assert ns==[5,27,98,180,130,36]
assert all(int(k.split(',')[1])==2 and int(k.split(',')[3])>=8 for A in a.values() for k in A)
assert max(int(k.split(',')[2]) for A in a.values() for k in A)==5
print('All grouped counts for 476 shapes agree by both implementations; counts by diameter multiplicity:',ns)
