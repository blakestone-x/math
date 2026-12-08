import hashlib,json,sys
from pathlib import Path
data=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(data).hexdigest()=='3f8a81ea29895411ab82c7e4a9290384997132d65ba16659393e2d0689ae7d8e'
for s in data.splitlines():
 sid,r,L,P,B,C,M=json.loads(s)
 print(sid,r,len(M),*P,*[e for ab in L for e in ab],*M)
