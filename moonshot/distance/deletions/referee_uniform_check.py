"""Independent finite checks for the local operator and boundary clauses. Python 3.10+."""
from collections import Counter
from itertools import product, combinations
from math import comb, exp, log

def kept(w, S):
    return tuple(c for i,c in enumerate(w) if i not in S)

def canonical_skips(w, y):
    j=0
    skipped=[]
    for i,z in enumerate(w):
        if j < len(y) and y[j] == z:
            j+=1
        else:
            skipped.append(i)
    assert j==len(y)
    return tuple(skipped)

def runs(w):
    return sum(i==0 or c !=w[i-1] for i,c in enumerate(w))

def audit_masks():
    count=0
    intervals=0
    for q,limit in [(2,8),(3,6)]:
        for n in range(limit+1):
            for t in range(n+1):
                deg=Counter()
                for w in product(range(q), repeat=n):
                    r=runs(w)
                    outputs=set()
                    for S in combinations(range(n),t):
                        y=kept(w,S)
                        outputs.add(y)
                        rhs=0
                        for i in S:
                            for j in range(i,n):
                                if j not in S: break
                                short=w[:i]+w[j+1:]
                                remaining=tuple(k if k<i else k-(j-i+1) for k in S if k<i or k>j)
                                assert kept(short,remaining)==y
                                if canonical_skips(short,y)==remaining:
                                    rhs += int(w[i]==w[j])-int(j+1<n and w[i]==w[j+1])
                                intervals+=1
                        lhs=t*int(canonical_skips(w,y)==S)
                        assert lhs==rhs, (w,S,lhs,rhs)
                        assert r-2*t<=runs(y)<=r
                        count+=1
                    if t:
                        assert max(1,comb(max(0,r-t+1),t))<=len(outputs)<=comb(r+t-1,t)
                    deg.update(outputs)
                assert len(deg)==q**(n-t)
                assert set(deg.values())=={sum(comb(n,j)*(q-1)**j for j in range(t+1))}
    return count, intervals

def audit_windows():
    # Distinct letters for each position let the symbolic check cover all substitutions.
    count=0
    invalid=0
    for m in range(14):
        w=tuple(range(m))
        def lookup(v,k): return v[k] if 0<=k<len(v) else None
        for a in range(1,9):
            for i in range(m):
                if lookup(w,i+a-1) is None:
                    invalid+=1
                    assert i+a>m
                    continue
                w2=w[:i]+w[i+a:]
                for u in range(-5,1):
                    for v in range(6):
                        length=v-u+1
                        def window(z,k): return tuple(lookup(z,k+d) for d in range(u,v+1))
                        exact=Counter(window(w2,j) for j in range(m-a))
                        exact.subtract(window(w,j) for j in range(m))
                        guess=Counter()
                        def shifted(k):
                            return tuple(lookup(w,p if p<i else p+a) for p in range(k+u,k+v+1))
                        budget=0
                        for j in range(i-v,i):
                            lo,hi=j+u,j+v+a
                            assert lo<=i and hi>=i+a-1 and hi-lo+1<=a+length
                            budget+=2
                            if lookup(w,j) is None: continue
                            guess[window(w,j)]-=1
                            guess[shifted(j)]+=1
                        for j in range(i+a,i+a-u):
                            lo,hi=j+u-a,j+v
                            assert lo<=i and hi>=i+a-1 and hi-lo+1<=a+length
                            budget+=2
                            if lookup(w,j) is None: continue
                            guess[window(w,j)]-=1
                            guess[shifted(j-a)]+=1
                        for j in range(i,i+a):
                            lo,hi=min(i,j+u),max(i+a-1,j+v)
                            assert hi-lo+1<=a+length
                            budget+=1
                            guess[window(w,j)]-=1
                        assert budget==2*(length-1)+a<=(a+1)*length
                        assert exact==guess,(m,a,i,u,v,exact,guess)
                        count+=1
    return count, invalid

if __name__=='__main__':
    print('Deletion masks and subintervals',audit_masks())
    print('Local window tests and invalid starts',audit_windows())
    print('Worst-case coefficient checks')
    print('Weight error',exp(34/1024)-1,1/16)
    print('Repair 1', (16/7)**2*exp(6/1024))
    print('Repair 2', 5/(.25-4/1024),exp(21/1024))
    print('Binomial tail cost', (1+log(1024))/1024,1/128)
    print('Total',2*16*16/7/9+17,2+32/9)
    print('Exponent',1-log(16/9)/(1024*log(2)))
