"""2306: all cut words and all single counts. Python 3, no dependencies."""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter
from math import comb

if not __debug__:
    raise RuntimeError("Assertions required")

A='123456789'
L,R='12345','6789'
J=['34','78']
def edge(x,y): return ''.join(sorted((x,y)))

def geometry(second,word):
    D=set('16 26 27 37 48 59'.split())|{second}
    marks=set('17 36 38 47'.split())|({'49','58'}-{second})
    mates={v:{x for x in A if edge(x,v) in D} for v in A}
    for a,b in ['12','23','67','45','89']:
        assert len(mates[a] & mates[b])==1 and a+b not in D | marks
    assert not set(J+['19','56']) & (D | marks)
    assert set('1223674589')==set(A)
    for z in D:
        for t in D | marks:
            if set(z) & set(t): continue
            a,b,c,d=sorted(z+t)
            cross={a+c,b+d}
            assert {z,t}==cross or (t not in D and cross<=D)
    X='abcdefg'[:word.count('x')+1]
    Y='mnopqrs'[:word.count('y')+1]
    H=list(L+X+R+Y)
    i=j=0
    cuts=[X[i]+Y[j]]
    for letter in word:
        i+=letter=='x'
        j+=letter=='y'
        cuts.append(X[i]+Y[j])
    arms=['5'+Y[0],'6'+Y[-1],'9'+X[0],'1'+X[-1]]
    high={v:set() for v in H}
    for v,t in list(D | marks)+cuts+arms:
        high[v].add(t)
        high[t].add(v)
    assert len(H)==11+len(word)
    assert len(cuts)==len(X)+len(Y)-1
    assert sum(map(len,high.values()))==2*(7+5+4+len(cuts))

    # Local exterior-side witnesses B,C,W,Z with BW,CZ >= 1 and
    # CW,BZ,WZ <= 1, all distinct. Also test active gaps without cuts.
    for a,b,u,v in [('3','4','7','8'),('7','8','3','4'),
                    ('5','6','9','1'),('9','1','5','6'),
                    ('5',X[0],'9',Y[0]),(X[-1],'6',Y[-1],'1'),
                    ('9',Y[0],'5',X[0]),(Y[-1],'1',X[-1],'6')]:
        assert len({a,b,u,v})==4 and b not in high[a]
        assert u in high[a] and v in high[b]
        assert {edge(a,v),edge(b,u),edge(u,v)}.isdisjoint(D)
    for shore,opp in [(X,Y),(Y,X)]:
        for a,b in zip(shore,shore[1:]):
            assert high[a] & high[b] & set(opp)
    prev={v:H[k-1] for k,v in enumerate(H)}
    nxt={u:v for v,u in prev.items()}
    flank={}; ext={}
    for k,v in enumerate(H):
        row=H[k+1:]+H[:k]
        p=[j for j,t in enumerate(row) if t in high[v]]
        assert p==list(range(min(p),max(p)+1))
        assert min(p)>0 and max(p)+1<len(row)
        flank[v]={row[min(p)-1],row[max(p)+1]}
        if v not in A: continue
        a=min(row.index(t) for t in mates[v])
        b=max(row.index(t) for t in mates[v])
        assert set(row[a:b+1])==mates[v]
        f,l=row[min(p):a],row[b+1:max(p)+1]
        assert len(f)<=1 and len(l)<=1
        for side,h in [(f,prev[v]),(l,nxt[v])]:
            for t in side:
                if t in A:
                    assert h in mates[t]
                else:
                    assert h not in A and h in high[t]
        ext[v]=f,l
    return H,D,mates,high,prev,nxt,flank,ext

def score(data,bases):
    H,D,mates,hh,prev,nxt,flank,ext=data
    high={v:set(a) for v,a in hh.items()}
    single=[v+'s'+str(j) for j,v in enumerate(bases)]
    sites=J+single
    for s in sites:
        high[s]=set(s) if s in J else {s[0]}
        for v in high[s]: high[v].add(s)
    assert len(high)==19
    assert sum(map(len,high.values()))==2*(7+20)
    # Labeled singles stay in list order at their unique support.
    tests={v:[] for v in high}
    for v in A:
        f,l=ext[v]
        g,h=prev[v]+v,v+nxt[v]
        row=f+([g] if g in J else [])+[s for s in single if s[0]==v]+([h] if h in J else [])+l
        assert len(row)==len(high[v]-mates[v]) and set(row)==high[v]-mates[v]
        for k,t in enumerate(row):
            tests[t].append((v,set(row[:k]),set(row[k+1:])))

    def permits(x,y):
        # x is the tested entry, y the radius-d pin. Requiring last
        # (first) is equivalent to adding an unconditional left (right)
        # blocker, since rejection needs blockers on both sides.
        for v,left,right in tests[x]:
            if ((y==nxt[v] or left-high[y]) and
                (y==prev[v] or right-high[y])):
                return False
        return True

    n=0
    for x,y in combinations(H+sites,2):
        if y in high[x]: continue
        if x in H and y in H:
            if y not in flank[x] or x not in flank[y]: continue
        elif x in H:
            if x not in (prev[y[0]],nxt[y[-1] if y in J else y[0]]): continue
        elif x in single and y in single:
            if edge(x[0],y[0]) not in D: continue
        if permits(x,y) and permits(y,x):
            n+=1
    return n

def run():
    print('c extra_D rows maximum maximizing_rows')
    total=0
    for c in range(2,9):
        for second in ['58','49']:
            counts=Counter()
            for word in product('xy',repeat=c-2):
                data=geometry(second,word)
                for bases in combinations_with_replacement(A,8-c):
                    counts[score(data,bases)]+=1
            n=sum(counts.values())
            assert n==2**(c-2)*comb(16-c,8)
            print(c,second,n,max(counts),counts[max(counts)])
            assert max(counts)<=19
            total+=n
    assert total==19898
    print('total',total)

run()
