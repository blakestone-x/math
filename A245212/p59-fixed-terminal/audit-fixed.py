from collections import Counter
from functools import lru_cache
from hashlib import sha256
import json,sys
from pathlib import Path
@lru_cache(65536)
def local(p,e): # separately sum literal local terms rather than the closed form used by Node
    v=1;s=1;h=1
    for k in range(1,e+1):
        v*=p;s+=v;h+=(k+1)*v
    return h,s,(e+1)*v
def across(j):
    want=json.loads(Path(f'exact-remainder/r{j}.json').read_text())
    plans=[json.loads(l) for l in Path(f'w{j}.ndjson').read_text().splitlines()]
    assert list(x[0] for x in plans)==[x[0] for x in want['rows']]
    names='oneZero oppositeSign shiftTooSmall outsideOwner valuationBit notDivisible different'.split()
    record=[]
    for (V,windows),locked in zip(plans,want['rows']):
        h0,s0,u0=local(2,36)
        h=sha256();witnesses=0;cnt=Counter();maxz=maxd=maxp=0
        for i,e,jj,u,lo,hi,kk,v,floor,zb,pb in windows:
            hp,sp,up=local(V[i],e);w=v-1
            assert u==V[jj] and v==V[kk] and len({i,jj,kk})==3
            for f in range(lo,hi):
                hf,sf,uf=local(u,f)
                H=h0*hp*hf;S=s0*sp*sf;W=2*u0*up*uf
                Z=w*S-H;T=w*W-v*H
                b=0;orig=scaled='';zz=abs(Z).bit_length()
                assert zz<=zb and (Z or T)
                maxz=max(zz,maxz)
                if not Z or not T: gate='oneZero'
                elif Z*T<0:gate='oppositeSign'
                else:
                    b=v*Z//(w*T);d=b-1
                    if b<2:gate='shiftTooSmall'
                    elif d<floor:gate='outsideOwner'
                    elif d>=zz:gate='valuationBit'
                    else:
                        y=v**d
                        yy=y.bit_length();assert yy<=pb
                        maxd=max(d,maxd);maxp=max(yy,maxp)
                        if Z%y:gate='notDivisible'
                        else:
                            hv,sv,uv=local(v,d); orig=H*hv+S*sv-W*uv
                            scaled=(v*y-1)*Z-w*b*y*T
                            assert orig and orig*w*w==scaled
                            record.append([V,i,e,u,f,v,d,str(orig),str(scaled)])
                            witnesses+=1;gate='different'
                jpair=0 if jj==min({jj,kk}) else 1
                h.update((','.join(map(str,(i,e,jpair,u,f,v,Z,T,b,gate,orig,scaled)))+'\n').encode())
                cnt[gate]+=1
        assert h.hexdigest()==locked[3] and [cnt[k] for k in names]==locked[6],V
        assert [sum(cnt.values()),witnesses,witnesses,0,maxz,maxd,maxp]==[locked[5],*locked[7:]],V
    assert record==want['residualRows']
    return [j,len(plans),want['aggregate']['entered'],want['rayDigest']]
for j in range(int(sys.argv[1]),int(sys.argv[2])+1):print(json.dumps(across(j),separators=(',',':')),flush=True)
