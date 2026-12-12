"""Read the --open receipt of 1528 from stdin."""
import sys
from itertools import combinations
from collections import Counter
C=set(range(8))
J0={(0,7)}|{(a,a+1) for a in range(7)}
def word(*v):return ''.join(map(str,v))
def pair(x,y):return min(x,y),max(x,y)
def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    z=[s*(i-v[0])%9 for i in v]
    return z==sorted(set(z))
def decode(s):return set(zip(map(int,s[::2]),map(int,s[1::2])))

def words(G,J,M):
    N=[{sum(e)-x for e in G if x in e} for x in range(9)]
    def extend(path):
        if len(path)<6:
            for k in sorted(N[path[-1]]-set(path)):
                yield from extend(path+(k,))
            return
        a,b,c,d,e,f=path
        for x in sorted(C-set(path)):
            v=a,f,d,b,x,e,c
            old=any(ordered(v,s) for s in (-1,1))
            h=hull(v)
            if G&h!={pair(u,w) for u,w in zip(path,path[1:])}:continue
            base={pair(a,d),pair(b,e),pair(c,f)}
            if old and M&h==base|{pair(a,x),pair(f,x)} and {pair(b,x),pair(x,e)}<=J:
                yield 'mode2',word(*path,x)
            if not any(ordered((a,x,f,d,b,e,c),s) for s in (-1,1)):continue
            if not {pair(a,x),pair(x,d)}<=J:continue
            if M&h==base|{pair(e,x)}:yield 'mode0',word(*path,x)
            if M&h==base|{pair(e,x),pair(b,x)}:yield 'mode1',word(*path,x)
    for k in range(9):
        yield from extend((k,))

def run():
    counts=Counter()
    before=Counter()
    after=Counter()
    for line in sys.stdin:
        a=line.split()
        if len(a)!=6 or a[4:]!=['open','-']:continue
        p,g,j,m=a[:4]
        G,J,M=decode(g),J0-decode(j),decode(m)
        assert (len(G)>=4 and len(J)==4 and len(M)==6)
        before[len(M)]+=1
        t,w=next(words(G,J,M),('open','-'))
        if t=='open':after[len(M)]+=1
        if '--ledger' in sys.argv or '--open' in sys.argv and t=='open':
            print(p,g,j,m,t,w)
        counts[len(M),t]+=1
    assert before=={6:55} and after=={6:39}
    print('input',sum(before.values()),sorted(before.items()))
    print('tests',sorted(counts.items()))
    print('remaining',sum(after.values()),sorted(after.items()))
if __name__=='__main__':run()
