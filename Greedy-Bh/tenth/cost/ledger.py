"""Join the batch results, the point certificates and the inherited covers."""
from hashlib import sha256
from collections import Counter

from data import (HERE, OFFSETS, TRIPLES, S, START, check, groups, payload,
                  inherited, needs_box, order, tenth, decreases, table)
from signed_cost import witness

HEADER = ('model lo hi width count shifts shared residual individual direct learned '
          'escapes input_sha256 output_sha256')


def digest(a):
    return sha256(a).hexdigest()


def report(batch,data,out,err):
    j,lo,hi,width,hs = batch
    rows = [tuple(map(int,row.split())) for row in out.splitlines()]
    check([row[0] for row in rows]==hs,'batch partition')
    got = {}
    for row in rows:
        check(len(row) in (5,6),row)
        h,y,n,k,l = row[:5]
        check(y==tenth(h) and n>=0 and 0<=l<=k,row)
        if len(row)==6:
            x = row[-1]
            check(order(h)[-1]<x<y and k>l,'escape',row)
            got[h] = x
    first,label,count,rules,shared,residual,individual,direct = map(int,err.split())
    check((first,label,count)==(hs[0],j,len(hs)))
    check(individual==sum(row[2] for row in rows) and direct==sum(row[3] for row in rows))
    check(rules>0 and shared>0 and residual>=0)
    learned = sum(row[4] for row in rows)
    line = ' '.join(map(str,(j,lo,hi,width,count,rules,shared,residual,individual,
                             direct,learned,len(got),digest(data),digest(out))))
    return line,got


def direct(text):
    d = dict(table(text,'h x'))
    check(all(needs_box(h) for h in d),'unexpected direct escape')
    check(set(TRIPLES)<=set(d),'missing triple-order escape')
    return d


def classes(got):
    ans = {}
    for h in range(2,START):
        if h in TRIPLES:
            ans[h] = 3
        elif h in OFFSETS or h in got:
            ans[h] = 2
        else:
            check(inherited(h) or needs_box(h),h,'missing')
            ans[h] = 1
    return ans


def check_batch(batch,out,err,expected,escapes):
    line,got = report(batch,payload(batch),out,err)
    check(got=={h:escapes[h] for h in batch[-1] if h in escapes},'witness list')
    check(line==expected,'transcript',line)


def plan():
    header,*lines = (HERE/'coverage.txt').read_text().splitlines()
    check(header==HEADER)
    batches = groups()
    d = direct((HERE/'escapes.txt').read_text())
    totals = Counter()
    for batch,line in zip(batches,lines,strict=True):
        j,lo,hi,width,hs = batch
        fields = line.split()
        check(len(fields)==14 and list(map(int,fields[:5]))==[j,lo,hi,width,len(hs)])
        check(int(fields[11])==sum(h in d for h in hs))
        check(digest(payload(batch))==fields[-2],j,lo,'input digest')
        totals.update(dict(zip(HEADER.split()[4:12],map(int,fields[4:12]),strict=True)))
    return list(zip(batches,lines,strict=True)),d,totals


def classification():
    from cost import CHANGES, cost, counts, eventual
    batches,d,totals = plan()
    print('batches',len(batches),*(f'{k}={v}' for k,v in totals.items()))
    for h,x in d.items():
        m = 3 if TRIPLES.get(h)==x else 2
        witness(h,x,m)
    ans = classes(d)
    changes = {h:c for h,c in ans.items() if c!=eventual(h)}
    check(CHANGES==changes and cost(1)==0,'corrections')
    c = Counter()
    for h in range(2,START):
        c[ans[h]] += 1
        check(cost(h)==ans[h],h)
        if h<=100 or h%100==0 or h==START-1:
            check(counts(h)==tuple(c[i] for i in (1,2,3)),h)
    print('nonempty orders',len(ans),'counts',*counts(START-1))
    print('corrections',len(changes))
    for k in (1,2,3):
        ids = [h for h,t in changes.items() if t==k]
        print('change to',k,'count',len(ids),'first',ids[0],'last',ids[-1])
    print('orders in S changed to two',*(h for h,t in changes.items() if t==2))
    print('permanent onset',max(changes)+1)
    m = max(changes)
    for h in (m,m+1,m+30):
        print('boundary',h,order(h)[-1],tenth(h),cost(h))
    print('count correction for one',sum((k==1)-(eventual(h)==1) for h,k in changes.items()))
    print('order residues with cost-one corrections, count and last')
    for r in range(30):
        a = [h for h,t in changes.items() if t==1 and h%30==r]
        if a:
            print(r,len(a),a[-1])
    return ans


def joint():
    from cost import cost,eventual
    from complete import eventual_down
    check(all(any(eventual(h)!=eventual(h+d) for h in range(30)) for d in range(1,30)))
    def triple(h):
        return (cost(h),cost(h+1),'down' if decreases(h) else 'up')
    def limit(h):
        return (eventual(h),eventual(h+1),'down' if eventual_down(h) else 'up')
    check(max(h for h in range(1,START) if triple(h)!=limit(h))==11394)
    print('joint onset 11395')
    for label,counts in [('through 23323',Counter(triple(h) for h in range(1,START))),
                         ('period',Counter(limit(h) for h in range(36000)))]:
        for key,n in sorted(counts.items()):
            print(label,*key,n)
    from allorders import copies
    differences = Counter()
    for h in range(1,START):
        if copies(h)!=cost(h):
            differences[copies(h),cost(h)] += 1
    print('ninth vs tenth maximum cost')
    for k,n in sorted(differences.items()):
        print(*k,n)
    print('last disagreement',max(h for h in range(1,START) if copies(h)!=cost(h)))
    # Last failure of either implication over the full infinite column.
    for name,test in [('leaving one increases',lambda a,b,s:a!=1 or s=='up'),
                      ('entering one decreases',lambda a,b,s:b!=1 or s=='down')]:
        check(all(test(*limit(h)) for h in range(36000)))
        bad = [h for h in range(1,START) if not test(*triple(h))]
        print(name,'exceptions',len(bad),'last',max(bad,default=0))


if __name__=='__main__':
    classification()
    joint()
