from itertools import product
from collections import Counter
import json,pathlib
def prefixes(h,w):
    for axis in (0,1):
        L,R=(w,h) if axis==0 else (h,w)
        for b in range(R):
            for rev in (0,1):
                for k in range(1,L+1):
                    pos=range(L-k,L) if rev else range(k)
                    yield {(i,b) if axis==0 else (b,i) for i in pos}
def direct(h,w,S):
    ans=0
    for x,y in S:
        for a,b in [(0,1),(0,-1),(1,0),(-1,0)]:
            xx,yy=x+a,y+b
            while 0<=xx<w and 0<=yy<h and (xx,yy) not in S:
                ans+=1;xx+=a;yy+=b
    return ans
def small():
    res=[]
    for row in json.loads(pathlib.Path(__file__).with_name('small.json').read_text()):
        n=row['n'];P=list(prefixes(n,n));W=row['weights'];S=set(map(tuple,row['rooks']))
        assert row['den']==1 and len(P)==len(W) and set(W)<={0,1}
        loads=Counter(v for t,p in zip(W,P) if t for v in p)
        assert max(loads.values(),default=0)<=4
        assert all(0<=a<n and 0<=b<n for a,b in S)
        v=direct(n,n,S);assert v==4*n*n-sum(W);res.append(v)
    assert res==[0,4,12,28,48,76,108]
    print('Small optimum by independent ray tracking and exact prefix dual:',res)
def corner():
    W=[{1,2},{1,2,4},{1,2,3,4},{1,2,3,4}]
    load=[[sum(k>x for k in W[y])+sum(k>y for k in W[x]) for x in range(4)]for y in range(4)]
    assert sum(map(len,W))*2==26 and max(max(r) for r in load)<=4
    print('Corner loads:',load)
    motifs=[]
    for s in range(1<<16):
        rows=[(s>>(4*y))&15 for y in range(4)];cols=[sum((rows[y]>>x&1)<<y for y in range(4)) for x in range(4)]
        if 0 in rows+cols:continue
        d=4*s.bit_count()+sum((v&-v).bit_length()-1 for v in rows+cols)
        assert d>=26
        if d==26:motifs.append(tuple(rows))
    assert len(motifs)==8 and Counter(sum(a.bit_count() for a in m)for m in motifs)=={5:6,6:2}
    print('Equality motifs:',motifs)
    return motifs
def layouts(h,w,ms):
    side={(x,y) for y in range(h) for x in range(w) if (x in (0,w-1) and 4<=y<h-4) or (y in (0,h-1) and 4<=x<w-4)}
    M=[]
    for vert,hor in product(range(2),repeat=2):
        M.append([{(w-1-x if hor else x,h-1-y if vert else y) for y,m in enumerate(motif) for x in range(4) if (m>>x)&1}for motif in ms])
    hist=Counter()
    for a,b,c,d in product(*M):
        S=side|a|b|c|d;v=direct(h,w,S)
        assert v==4*(w-2)*(h-2)+8
        hist[len(S)]+=1
    return dict(sorted(hist.items()))
if __name__=='__main__':
    small();M=corner()
    for h,w in [(8,8),(8,11),(9,9),(11,17)]:print('All 4096 motifs direct ray replay',h,w,layouts(h,w,M))
