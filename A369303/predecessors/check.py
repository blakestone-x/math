"""Independent finite checks of the strip scores, probabilities, and tail cases."""
from fractions import Fraction as Q
from itertools import combinations, product
from verify import (B,L,A,X,H,PENALTY,RATIO,DEPTH,strip,free,word_lists,
                    profiles,BAN,avoid)


def regroup(parts):
    """Summarize child blocks using the total and the two record partial sums."""
    total = low = peak = rise = 0
    for value,minimum,maximum,up in parts:
        rise = max(rise,up,total+maximum-low)
        peak = max(peak,total+maximum)
        low = min(low,total+minimum)
        total += value
    return total,low,peak,rise


def alternate(q, group, n, D):
    d = (q-2)%9+1
    states = list(product((False,True), repeat=2))
    rows = {}
    for hit,excluded in states:
        v = -n if excluded else D-n
        rows[hit,excluded] = (v,min(0,v),max(0,v),max(0,v))
    for _ in range(27):
        rows = {(hit,excluded): regroup(
            rows[t in group, excluded or q<=t<=7] for t in range(10)
            if not (t==d and hit)) for hit,excluded in states}
    total,low,peak,rise = rows[9 in group,False]
    return total,peak,total-low,rise


def check_carry():
    total = count = 0
    for q,(n,D) in enumerate(PENALTY,1):
        best = [0]*10
        for mask in range(512):
            group = {r for r in range(1,10) if mask >> (r-1) & 1}
            result = alternate(q,group,n,D)
            assert result == strip(q,group)
            count += 1
            best[len(group)] = max(best[len(group)],result[-1])
        total += (n*H+sum(best))//D
        print("Cumulative budget",q,total)
    assert total == 878933278762627182072
    print("Full scaled summary comparisons",count)


def check_ratios():
    # Use interval threshold tests. The maximum of a linear form on
    # a box is obtained by selecting endpoints by coefficient sign.
    # The proposed upper endpoint is found by integer binary search.
    scale = 10**11
    for p,R in RATIO.items():
        k = p+1
        count = 0
        for c in profiles(p):
            a = len(c)
            L0, U0 = scale//k,-(-scale//k)
            cols = [k+a+1]*k+[1]+[x+a+1 for x in c]
            cols = [sum(cols)]*k+[cols[0]]+[x*cols[0]+sum(cols[k:]) for x in c]
            for _ in range(DEPTH[p]-2):
                assert cols[0]*scale+sum(cols[k:])*U0 <= R*(scale+c.count(k)*L0)
                count += 1

                def safe(u):
                    return (scale**2-u*(k*scale+L0)
                            +sum(max((scale-u*x)*v for v in (L0,U0)) for x in c))<=0

                left,right = 0,10*scale
                while left+1<right:
                    mid = (left+right)//2
                    if safe(mid):
                        right = mid
                    else:
                        left = mid
                assert safe(right)
                L0,U0 = scale**2//(k*scale+(1+sum(c))*U0),right
        print("Second interval tests",p,count)


def check_words():
    # Reverse scan of 23-digit complements. For offset b, B-1-b ends
    # with digits 9-e, where e runs through padded digits of b.
    def rank(limit, blocked):
        # (right neighbour, less than low part so far)
        states = {('',False):1}
        for digit in reversed(str(limit).zfill(23)):
            nxt = {}
            for (r,lt),n in states.items():
                for x in range(10):
                    y = str(9-x)
                    if y in blocked or y+r in blocked:
                        continue
                    key = (y,x<int(digit) or (x==int(digit) and lt))
                    nxt[key] = nxt.get(key,0)+n
            states = nxt
        return sum(n for (r,lt),n in states.items() if lt and '9'+r not in blocked)

    n = 0
    all_words = {w for p in (5,6,7) for tight in (False,True)
                 for w in word_lists(p,tight)}
    for w in sorted(all_words|{()}):
        for i,ans in enumerate(free(w)):
            blocked = set(BAN)|set(w)|({'8'} if i else set())
            top = rank(L,blocked)
            assert top-rank(100,blocked) == ans
            if not w:
                assert top == (A,X)[i]
            n += 1
    print("Reverse word comparisons",n)
    # A negative control for the join. The prefix ends with 9.
    j = sum('97' in '9'+str(i).zfill(2) for i in range(100))
    assert j == 11
    print("Forbidden 97 in two digits with/without the join",j,1)


def check_cases():
    words = {str(i) for i in range(1,100) if i%10}
    def label(x):
        return {w for w in words if w in str(x)}
    C = {'7','9','79','99'}
    for t in range(10):
        extra = set() if t in (0,9) else {str(t),str(90+t)}
        assert label(B-10+t)==C|extra
    for r in range(9):
        start = B-100+10*r
        extra = label(start+9)-label(start)
        assert extra == (set() if r in (0,7) else {str(10*r+9)})
    assert label(B-100)==C
    assert label(B-3) & {w for w in words if w.endswith('7')} == {'7','97'}
    n = 0
    for p in (5,6,7):
        for k in range(2*p-10,p):
            for d in combinations(range(1,p),k):
                if k>2*p-10:
                    assert min(d)<=9-p
                elif p==7:
                    for r in set(range(1,7))-set(d):
                        assert min((*d,r))<=2
                n += 1
    print("Final ten, nine rows, direct-set cases",n)
    # Independent arithmetic after regenerating the aligned bare counts.
    a,b = 1,0
    N = [1]
    for j in range(1,22):
        # a,b count endings zero and nonzero at the new length.
        a,b = a+b,9*a+8*b
        N.append(a+b)
        assert a+b==avoid(j,9,1,0)
    for p,C0 in [(3,459404287615396401),(4,28223477490602088164),
                 (5,878933278762627182072)]:
        alpha = loss = Q()
        for j in range(2,DEPTH[p]+1):
            gain = Q(1,91) if j==2 else (1-alpha)/RATIO[p]
            loss += (83-10*p)*N[j]*gain
            alpha += gain
        cap = ((1-alpha)*C0+loss)//alpha
        print("Residual outside final hundred",p,cap)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    check_carry()
    check_ratios()
    check_words()
    check_cases()
