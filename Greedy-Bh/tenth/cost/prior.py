"""Rebuild all the checkpoint-15 batch inputs, including the four reused covers."""
from pathlib import Path
from hashlib import sha256
import sys

OLD = Path(__file__).resolve().parent.parent
sys.path.insert(0,str(OLD/'finite'))
from build import payload, ids, require
from complete import tenth


def prior():
    header,*records = (OLD/'finite/coverage.txt').read_text().splitlines()
    require(len(records)==66)
    seen = []
    fixed = 0
    for i,line in enumerate(records,1):
        fields = line.split()
        args = tuple(map(int, fields[:5]))
        mode,j,lo,hi,width = args
        data = payload(*args)
        hs = ids(j,lo,hi)
        require(len(fields)==15 and len(hs)==int(fields[5]))
        require(sha256(data).hexdigest()==fields[-2],i)
        seen.extend(hs)
        if mode==0:
            for h,row in zip(hs,data.splitlines()[19:],strict=True):
                t = list(map(int,row.split()))
                require(t[0]==h and t[10]==tenth(h),i,h)
                fixed += 1
        if 5<=i<=8:
            require(mode==0 and j==1 and fields[11:13]==['0','0'])
            print('one-copy batch',i,'orders',len(hs),'input digest',fields[-2])
    require(sorted(seen)==list(range(172,23324)))
    print('checkpoint 15 input digests',len(records),'orders',len(seen),
          'fixed targets cross-checked',fixed)


if __name__=='__main__':
    prior()
