from verify import prefixes,direct
from collections import Counter
from pathlib import Path
import json
def cap(h,ell):
    F=(1<<h)-1
    c=[4*m.bit_count()+((m&-m).bit_length()-1 + h-m.bit_length() if m else 2*h) for m in range(F+1)]
    g=min(c); mult=c.count(g)
    D={F:(0,1)}
    for i in range(ell):
        E={}
        for u,(v,cnt) in D.items():
            for s in range(F+1):
                t=u&~s;q=v+c[s]-g+t.bit_count()
                if t not in E or q<E[t][0]:E[t]=q,cnt
                elif q==E[t][0]:E[t]=q,E[t][1]+cnt
        D=E
    best=min(v for v,k in D.values());return g,best,D[0],min((v for t,(v,k) in D.items() if t),default=10**8),mult
def main():
    for h,(ell,expected) in enumerate(zip((2,2,2,3,3,4,4),(2,3,3,4,6,11,16)),1):
        g,b,(q,_),_,mu=cap(h,ell);assert b==q==expected
        for k in range(ell,ell+5):
            g,B,(q,t),other,mu=cap(h,k)
            if other>q:break
        assert q==b and other>b
        print('h, g, L, C, strict L, complete cap count, min-column count:',h,g,ell,b,k,t,mu)
    for row in json.loads(Path(__file__).with_name('small-rect.json').read_text()):
        h,w=row['h'],row['w'];Q=list(prefixes(h,w));W=row['weights'];S=set(map(tuple,row['rooks']))
        assert row['den']==1 and len(Q)==len(W) and set(W)<={0,1}
        loads=Counter(v for a,p in zip(W,Q) if a for v in p)
        assert max(loads.values(),default=0)<=4 and all(0<=a<w and 0<=b<h for a,b in S)
        M=direct(h,w,S);assert M==4*h*w-sum(W);print('Small nonsquare',h,w,M)
if __name__=='__main__':main()
