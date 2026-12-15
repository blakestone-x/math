from hashlib import sha256
from itertools import combinations_with_replacement
from pathlib import Path
from collections import Counter
import gzip, json, re, sys

N=505714
EXPECTED_WORDS=20335
UNIT=1024000
GRID=65536
ROOT_TOTALS=dict(splits=11462277,algebra=136589,population=7306252,path=3897951,prefix=627199)
WORD_HASH="73758df51812476e5e532ccb565a5ddab61ecce57f21883fa1a6472dcc35ad3a"
ROOT_HASH="840e6dff717bf58dc29a583834d521df260dde6c8087fea11015efdab31eb4a5"
COLUMNS=list(ROOT_TOTALS)

def survive(w,Mmin):
    # Monotone lower/upper hulls of the elementary rank relations, using
    # integer endpoints, and three geometrical upper capacities per prefix.
    upper=[UNIT]
    for i,j in enumerate(w[1:],1):
        x=(1932*UNIT//1000 if i==1 else 2*upper[-1])
        if j!=i: x=min(x,upper[j]+UNIT)
        upper.append(x)
    lower=[0]*9+[Mmin-119*UNIT//100,Mmin,Mmin+86*UNIT//100]
    for i in reversed(range(1,12)):
        lower[i-1]=max(lower[i-1],lower[i]//2)
        if w[i]!=i: lower[w[i]]=max(lower[w[i]],lower[i]-UNIT)
    for i in range(1,12):
        lower[i]=max(lower[i-1],lower[i])
    if any(x>y for x,y in zip(lower,upper)):
        return None
    def admissible_cells(i):
        for j in range(w[i],i):
            if not (i<11 and j>=w[-1]):
                yield j
    cells=[list(admissible_cells(i)) for i in range(12)]
    capacity={-1:0}
    for i in range(12):
        bounds=[capacity[i-1]+2*len(cells[i])]
        for j in range(i):
            if 5*lower[j]<4*(Mmin+UNIT):continue
            crossing=sum(k<j for h in range(j,i+1) for k in cells[h])
            bounds.append(capacity[j-1]+2*crossing+(i+1-j)**2//2)
        if 20*upper[i]<17*Mmin:
            sphere=sum(x+upper[i]>=Mmin+86*UNIT//100 for x in upper)
            bounds.append(sphere**2-2)
        capacity[i]=min(bounds)
    if capacity[11]<23:return None
    return lower,upper

def independent():
    words=[];points=[]
    n=0
    # Flat weak-combination enumeration, not a port of native DFS.
    for tail in combinations_with_replacement(range(11),11):
        if any(v>i for i,v in enumerate(tail,1)):continue
        w=(0,*tail); n+=1
        if sum(range(12))-sum(w)<12: continue
        assert survive(w,335*UNIT//10) is None,(n,w)
        cap=survive(w,95*UNIT//10)
        if cap is None:continue
        lower,upper=cap
        words.append((len(words)+1,n,len(points),*w))
        for i in range(10):
            if not lower[i]*GRID//UNIT<=GRID<=-(-(upper[i]*GRID)//UNIT):continue
            for j in range(11):points.append((len(points),i,j))
    assert (n,len(words),len(points))==(149226,EXPECTED_WORDS,N)
    return words,points


def main():
    w_expected, points = independent()
    word_stream=b"".join(("w "+" ".join(map(str,row))+"\n").encode() for row in w_expected)
    assert sha256(word_stream).hexdigest()==WORD_HASH
    print("Independent flat precheck: words 149226, retained",len(w_expected),"roots",len(points),"word SHA",WORD_HASH,flush=True)
    if len(sys.argv)==1:return
    root_hash=sha256(); global_totals=Counter(); depth=0; proof_parts=[]; pos=0
    d=Path(sys.argv[1])
    parts=[]
    for p in d.glob("p-*.log.gz"):
        a,b=map(int,re.fullmatch(r"p-(\d+)-(\d+)\.log\.gz",p.name).groups())
        parts.append((a,b,p))
    for lo,hi,p in sorted(parts):
        assert lo==pos and lo<hi<=N,(p,pos,lo,hi)
        err=p.with_suffix("").with_suffix(".err")
        assert err.stat().st_size==0,err
        words=bytearray(); counts=Counter(); n=lo; tail=None
        s=sha256()
        with gzip.open(p,"rb") as h:
            for row in h:
                assert row.endswith(b"\n") and tail is None,(p,row)
                s.update(row)
                if row.startswith(b"w "):
                    words.extend(row)
                elif row.startswith(b"r "):
                    assert n<hi
                    ident,qi,xi,op,*rejections=map(int,row.split()[1:])
                    assert (ident,qi,xi)==points[n] and op==0,(p,row,points[n])
                    assert len(rejections)==5 and min(rejections)>=0 and 1+rejections[0]==sum(rejections[1:])
                    counts.update(dict(zip(COLUMNS,rejections)))
                    n+=1
                    root_hash.update(row)
                else:
                    tail=row
        assert words==word_stream and n==hi and tail is not None,p
        fields=tail.decode().split()
        assert len(fields)==28 and fields[:6]==["tenth-band","95","100","range",str(lo),str(hi)],(p,fields)
        stats=dict(zip(fields[6::2],map(int,fields[7::2])))
        assert stats.pop("words")==149226 and stats.pop("kept")==EXPECTED_WORDS and stats.pop("roots")==N
        assert stats.pop("open")==0 and stats.pop("examined")==hi-lo
        h=stats.pop("depth"); assert 0<=h<=100
        depth=max(depth,h)
        assert stats==dict(counts)
        global_totals.update(counts)
        proof_parts.append(dict(lo=lo,hi=hi,sha256=s.hexdigest(),depth=h,**stats))
        pos=hi
    assert pos==N
    assert root_hash.hexdigest()==ROOT_HASH
    assert dict(global_totals)==ROOT_TOTALS and depth==31
    summary=dict(band_tenths=[95,100],shards=len(parts),words=149226,kept=EXPECTED_WORDS,roots=N,depth=depth,open=0,
                 **dict(global_totals),word_sha256=WORD_HASH,root_sha256=ROOT_HASH)
    print(json.dumps(summary,indent=2))
    if len(sys.argv)>2:
        Path(sys.argv[2]).write_text(json.dumps(proof_parts,indent=2)+"\n")
if __name__=="__main__":main()
