"""Read the preceding six-junction receipt and classify its 88 open labels."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import sys

def edge(i,j):
    return str(min(i,j))+str(max(i,j))

def word(*v):
    return ''.join(map(str,v))

def choices(M,J,G):
    for B in range(9):
        for s in (1,-1):
            off=lambda i:(B+s*i)%9
            A,P,C=off(-1),off(1),off(2)
            for d in range(3,7):
                E,F,Q,R=(off(i) for i in (d-1,d,d+1,d+2))
                v=(A,B,P,F,Q)
                h={edge(i,j) for i,j in combinations(v,2)}
                e={edge(B,F),edge(P,Q)}
                base={edge(B,Q),edge(P,F)}
                if (h&G==e and h&M in (base,base|{edge(A,F)})
                        and {edge(A,B),edge(B,P)}<=J):
                    if edge(F,Q) in J:
                        for i,j in ((A,off(-2)),(P,C),(F,E),(Q,R)):
                            if j not in v and edge(i,j) in J:
                                yield 'opposed',word(*v),word(i,j)
                    elif E not in v and edge(E,F) in J:
                        if R not in v and edge(Q,R) in J:
                            yield 'gapQ',word(*v),word(E,F),word(Q,R)
                        if C not in v and edge(P,C) in J:
                            yield 'gapP',word(*v),word(E,F),word(P,C)
                v=(B,P,C,F,Q)
                h={edge(i,j) for i,j in combinations(v,2)}
                base={edge(B,Q)}
                if (h&G==e and h&M in (base,base|{edge(C,Q)}) and E not in v
                        and {edge(B,P),edge(P,C),edge(F,Q),edge(E,F)}<=J):
                    yield 'flip',word(*v),word(E,F)

def run(path):
    cycle={edge(i,(i+1)%9) for i in range(9)}
    total=Counter()
    order=['opposed','gapQ','gapP','flip']
    for line in Path(path).read_text().splitlines():
        s=line.split()
        if s[0]=='D':G=set(s[1:s.index('flanks')])
        if s[-1]!='open':continue
        assert len(s)==8 and G==set('04 05 16 27 38'.split())
        J=cycle-set(s[:3])
        M=set(s[3:7])
        assert len(J)==6 and len(M)==4 and '45' not in J
        pick=min(choices(M,J,G),key=lambda w:order.index(w[0]))
        print(*s[:7],*pick)
        total[pick[0]]+=1
    print('total',sum(total.values()),sorted(total.items()))
    assert sum(total.values())==88

if __name__=='__main__':run(sys.argv[1])
