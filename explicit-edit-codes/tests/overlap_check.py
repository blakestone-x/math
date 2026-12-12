"""Adversarial one-edit bubble check on a binary de Bruijn word. Python 3."""
from itertools import product

def cycle(k):
    a=[0]*(2*k+1)
    out=[]
    def rec(t,p):
        if t>k:
            if k%p==0:
                out.extend(a[1:p+1])
            return
        a[t]=a[t-p]
        rec(t+1,p)
        if a[t-p]==0:
            a[t]=1
            rec(t+1,t)
    rec(1,1)
    return ''.join(map(str,out))

def test(k,b):
    raw=cycle(k)
    shift=len(raw)//2
    raw=raw[shift:]+raw[:shift]
    x=raw+raw[:k-1]
    N=len(x)
    assert len(set(x[i:i+k] for i in range(N-k+1)))==2**k
    m=3*(k+b+1)-1
    starts={x[i:i+m]:i for i in range(N-m+1)}
    assert len(starts)==N-m+1
    cases=overlap=0
    extreme=0
    minlen=m
    for p in range(2*(m+b+1),N-2*(m+b+1)-b):
        for u in range(b+1):
            for v in range(b+1):
                for V in map(''.join,product('01',repeat=v)):
                    if x[p:p+u]==V: continue
                    y=x[:p]+V+x[p+u:]
                    delta=v-u
                    l=p
                    while x[l]==y[l]:
                        l+=1
                    c=p+u
                    while x[c-1]==y[c+delta-1]:
                        c-=1
                    a=l-m
                    alpha=l-p
                    beta=p+u-c
                    assert alpha<k+b and beta<k+b
                    old=x[a:c+m]
                    new=y[a:c+delta+m]
                    assert old[:m]==new[:m] and old[-m:]==new[-m:]
                    assert min(len(old),len(new))-m>=k+b+4
                    assert old[:m]!=old[-m:]
                    matches=[]
                    seen=set()
                    for j in range(a,c+delta+1):
                        word=y[j:j+m]
                        assert word not in seen
                        seen.add(word)
                        if word in starts:
                            matches.append((starts[word],j))
                    assert matches==[(a,a),(c,c+delta)],(p,u,V,matches)
                    cases+=1
                    excess=max(0,l-min(c,c+delta))
                    overlap+=int(excess>0)
                    extreme=max(extreme,excess)
                    minlen=min(minlen,min(len(old),len(new))-m)
    print(f'PASS k={k} b={b} m={m} cases={cases} positive_overlap={overlap} '
          f'largest_overlap={extreme} shortest_path_edges={minlen}')
for b in (1,2,3):
    test(9,b)
