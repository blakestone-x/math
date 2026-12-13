"""Independent rational audit of the frozen 2399 proposal. Run python3 -IB."""
from itertools import combinations_with_replacement, combinations
from fractions import Fraction as Q
from collections import Counter
assert __debug__
def guard():
    # With p<.124 and q<.06, cos(5 arctan sqrt p) is strictly
    # decreasing in p and the small-angle inequality requires
    # 2*(1-10p+5p^2) >= x (1+p)^2. Independent of arctan rounding.
    assert (Q('0.106') + Q('0.75')) < (Q('0.06') + Q('0.866'))**2
    assert (20+2*(1+Q('.124')))*Q('.06') < 2*Q('.86')
    for M,X,F0 in [('19','0','1'),('26','.47','.971'),('20.456','.09','.998')]:
        q,x,f = 1/Q(M),Q(X),Q(F0)
        assert f*f <= 1-x*x/4
        p=2*q*f+q*q
        G=x*(1+p)**2-2*(1-10*p+5*p*p)
        assert G>0
        print('cosine excess:',M,X,G)
    assert Q('.866')**2<Q('.75')
    assert (1-Q('.106'))**2*5**2 < 20
    assert (Q('1.932')**2-2)**2>3
    assert (2+Q(1,19)) < Q('1.1')*(1+Q('.94'))
    assert 1-2*Q(1,19)-Q(1,19)**2 > Q('.94')**2
    assert Q('.4')-1/(4*Q('.8')*19**2)>Q('.39')
    assert (Q('.74')+1/(2*Q('.8')*19))**2<Q(39,64)
    assert Q('.39')+Q('.74')>1
    assert Q('.97')**2<1-Q('.47')**2/4
    assert 1/(2*(1+Q('.97')))<Q('.27')
    assert Q('.27')*Q('.47')<Q('.127')
    assert (Q('.27')*Q('.47')**2+Q('.5')*Q('.127'))/Q('1.44') < Q('.086')
    assert Q('.127')**2+Q('.086')**2<Q('.18')**2
    assert Q('.99')**2<1-Q('.09')**2/4
    assert Q('1.98')>Q('.09')*Q('20.456')
    assert Q(9,19)>Q('.47')
    assert Q('1.932') < 2-Q(22,7)**2/24**2
    print('strict scalar bounds OK')

def high_edges():
    # Every possible double-edge subset on k<=6 ranks. For a vertex c
    # outside a double edge ab, at most one of ac,bc may be double and
    # in that case the other must be absent. Charge all other singles.
    for k in range(1,7):
        edges=list(combinations(range(k),2))
        best=0
        for code in range(1<<len(edges)):
            doubles={edge for j,edge in enumerate(edges) if code>>j&1}
            absent=set()
            for a,b in doubles:
                for c in range(k):
                    if c in (a,b): continue
                    ac=tuple(sorted((a,c))); bc=tuple(sorted((b,c)))
                    if ac in doubles: absent.add(bc)
                    if bc in doubles: absent.add(ac)
            if absent & doubles: continue
            best=max(best,len(edges)+len(doubles)-len(absent))
        assert best==k*k//2
    print('weighted high-rank graph maxima OK, 1 through 6')

def sweep():
    S=list(range(11))
    hs={19:Counter(),26:Counter()}
    seen=[]
    for e in combinations_with_replacement(range(10),11):
        if any(v>j for j,v in enumerate(e)): continue
        for hsM in hs.values(): hsM['words']+=1
        entries=[[(j,i) for j in range(e[i],i)] for i in S]
        if sum(map(len,entries))<11: continue
        upper=[Q(1)]
        for i in range(1,11):
            a=upper[-1]*(Q(483,250) if i==1 else 2)
            if e[i]!=i: a=min(a,1+upper[e[i]])
            upper.append(a)
        for M,s in hs.items():
            s['length']+=1
            low=[Q(0)]*8+[M-Q(11,10),Q(M),M+Q(43,50)]
            # DAG: constraints coming into i from larger ranks.
            for i in range(9,-1,-1):
                low[i]=max([low[i],low[i+1]/2]+[low[j]-1 for j in range(i+1,11) if e[j]==i])
            low=[max(low[:i+1]) for i in S]
            if any(a<b for a,b in zip(upper,low)): continue
            s['valid']+=1
            t=e[-1]
            cap={-1:0}
            for i in S:
                incoming=[u for u,v in entries[i] if M==26 or not (t<=u<v<=9)]
                costs=[cap[i-1]+2*len(incoming)]
                for start in range(i):
                    if low[start]<Q(4,5)*(M+1): continue
                    crossing={(a,b) for row in entries[start:i+1] for a,b in row if a<start}
                    costs.append(cap[start-1]+2*len(crossing)+(i-start+1)**2//2)
                if upper[i]<M*Q(17,20):
                    allowed={j for j in S if upper[j]+upper[i]>=M+Q(43,50)}
                    assert allowed.issuperset((9,10))
                    if M==19 and 47*upper[i]<97: allowed.remove(10)
                    if M==19 and upper[i]<=Q(M,4) and low[0]>=Q(9,50):
                        assert allowed.issuperset(range(t,10))
                        allowed -= set(range(t,9))
                    pairs={(a,b) for a in allowed for b in allowed}
                    pairs-={(9,9),(10,10)}
                    costs.append(len(pairs))
                cap[i]=min(costs)
            s['max']=max(s['max'],cap[10])
            if cap[10]<21: continue
            assert M==19 and cap[10]==22 and low[1]>1
            key=''.join(map(str,e)); seen.append(key)
            j={'00014566668':6,'00134555557':5,'00222267778':7,'00224555557':5}[key]
            assert e[j]==j and low[j]>=16
            assert cap[j-1]+(11-j)**2//2==22
            need_mates=21-cap[j-1]-(10-j)**2//2
            if key.startswith('000'):
                assert upper[2]==2 and low[3]>2
                assert [len(entries[i]) for i in [3,4,5]]==[2,0,0]
                assert 4+4+5*5//2<21
            elif key.startswith('001'):
                assert need_mates==5 and low[4]==9
            else:
                assert need_mates>=3 and upper[9]==Q(2557,125)
            print(key,[cap[j] for j in S],'forced mates',need_mates)
    print('sweeps',sorted((M,dict(s)) for M,s in hs.items()))
    assert seen==['00014566668','00134555557','00222267778','00224555557']
    assert hs[26]==Counter(words=41990,length=37514,valid=137,max=20)
    assert hs[19]==Counter(words=41990,length=37514,valid=627,max=22)
guard()
high_edges()
sweep()
