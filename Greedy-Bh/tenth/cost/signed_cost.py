"""Independent signed recursion, input integrity and direct witness checks."""
from collections import Counter
from hashlib import sha256
from pathlib import Path

from data import (HERE, OLD, S, OFFSETS, TRIPLES, check, shortcut, inherited,
                  model, order, tenth, START, groups, table, needs_box)
from complete import VALUES
from tenth import value

ROW_HASH = '4b689e357f0e07e7023d1bc92fc779b7779e15eacfe80fe676ed567ddc1c32f3'
PRIOR = {
    'exceptions.txt': 'ffd4f0cfdae9fd601bff44039cee4d091e6d32bcf45e5e0f0f9778ac9fd7f467',
    'coverage.txt': '4d51d2e5c92e6b53e5a80854c0037ffe5accd74a4dcdc7b95c681e3bff43d7ae',
    'verify.cpp': '1d01fde8140ce2378123ace198302fb8efef234e8db95596b711b0e74c081d31',
    'build.py': '51a2371bf9d550a7a6ec93e75a64785d81e9bdec4a25395fb4712718612a8b51',
}


def signed(w,h,x,m):
    """Split the coefficient into nonnegative and strictly negative cases."""
    def rec(i,t,p,n):
        if i==0:
            return (t,) if -n<=t<=p else None
        a,b = w[i],w[i-1]
        # k>=0. Spend k units of positive budget.
        lo,hi = max(0,-((p*b-t)//(a-b))),min(p,(t+n*b)//a)
        for k in range(lo,hi+1):
            v = rec(i-1,t-k*a,p-k,n)
            if v is not None:
                return v+(k,)
        # k<0. Write -k=j and spend j units of negative budget.
        lo,hi = max(1,-((n*b+t)//(a-b))),min(n,(p*b-t)//a)
        for j in range(lo,hi+1):
            v = rec(i-1,t+j*a,p,n-j)
            if v is not None:
                return v+(-j,)
        return None
    check(1<=m<=h and w[0]==1,'parameters')
    v = rec(len(w)-1,m*x,h,h-m)
    if v is not None:
        check(sum(c*a for c,a in zip(v,w,strict=True))==m*x,h,x,m)
        check(sum(max(c,0) for c in v)<=h and sum(max(-c,0) for c in v)<=h-m,h,x,m)
    return v


def witness(h,x,m):
    w = order(h)
    check(w[-1]<x<tenth(h),h,x,'range')
    for k in range(1,m):
        check(signed(w,h,x,k) is None,h,x,'smaller multiplicity',k)
    v = signed(w,h,x,m)
    check(v is not None,h,x,'missing collision',m)
    return v


def inputs():
    for name,digest in PRIOR.items():
        check(sha256((OLD/'finite'/name).read_bytes()).hexdigest()==digest,name)
    prefix = dict(tuple(map(int,row.split())) for row in
                  (OLD/'terms.txt').read_text().splitlines())
    check(list(prefix)==list(range(1,172)))
    check(START==23324 and len(VALUES)==7397)
    # Batches 5 to 8 of ../finite have fixed targets and model 1.
    lines = (OLD/'finite/coverage.txt').read_text().splitlines()
    seen = []
    for line in lines[5:9]:
        mode,j,lo,hi,width,count,*rest = map(int,line.split()[:-2])
        hs = [h for h in range(lo,hi) if model(h)==j]
        check((mode,j)==(0,1) and len(hs)==count and rest[-2:]==[0,0])
        seen.extend(hs)
    check(seen==[h for h in range(2,START) if inherited(h)])
    print('checkpoint 15 fixed model 1 orders',len(seen))
    rows = sha256()
    tests = 0
    for h in range(1,START):
        w,y = order(h),tenth(h)
        check(len(w)==9 and w[0]==1 and all(a<b for a,b in zip(w,w[1:])))
        check((model(h)==1)==(h%30 in S),h,'model')
        check(w[-1]<y<=h*w[-1]+1 and (y==w[-1]+1)==(h==1),h,'gap')
        check((value(h)!=y)==(h in VALUES),h,'correction')
        if h<=171:
            check(prefix[h]==y,h,'prefix')
        for m in range(1,h*w[-1]//y+1):
            check(signed(w,h,y,m) is None,h,y,'inadmissible',m)
            tests += 1
        rows.update((' '.join(map(str,(h,*w,y)))+'\n').encode())
    check(rows.hexdigest()==ROW_HASH,'row digest')
    print('old rows and targets',START-1,'admissibility tests',tests)
    print('rows SHA-256',rows.hexdigest())


def points():
    inputs()
    for h,x in TRIPLES.items():
        print('cost three',h,x,*witness(h,x,3))
    for h,t in OFFSETS.items():
        witness(h,shortcut(h,t),2)
    print('secondary-system points',len(OFFSETS),'zero offsets',
          list(OFFSETS.values()).count(0),'maximum offset',max(OFFSETS.values()))
    batches = groups()
    print('remaining box orders',sum(len(g[-1]) for g in batches),'batches',len(batches))


if __name__=='__main__':
    points()
