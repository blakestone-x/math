from pathlib import Path
import json
q=json.loads(Path('p59-bounded-selectors.json').read_text())
for j in range(1,42):
 x=json.loads(Path(f'exact-remainder/r{j}.json').read_text())
 lo,hi,n,slots,pin=q[j-1]
 assert x['range']==[lo,hi] and len(x['rows'])==n and x['aggregate']['entered']==slots and x['authenticatedInput']==pin and x['aggregate']['confirmed']==0
 for k in ['rows','elapsedMs','rssKiB']:x.pop(k)
 print(json.dumps(x,separators=(',',':')))
