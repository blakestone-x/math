from pathlib import Path
import json
def receipts(m):
 out={}
 for p in Path('.').glob(f'receipts-{m}-*.json'):
  for k,v in json.loads(p.read_text()).items():
   i=int(k); assert i not in out; out[i]=v
 return out
