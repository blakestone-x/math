"""Join the finite certificates, recover all corrections and check the lookup."""
from collections import Counter
from functools import cache
from inputs20 import (ROOT, STOP, S, check, digest, tenth, order, lookup, tables,
                      direct_input, direct_line, partition, groups, remainder_bound)
from inputs20 import reports
from signed_cost import ROW_HASH, witness
from cost import cost
import values

def lines(name):
    return (ROOT/name).read_text().splitlines()

@cache
def assemble():
    direct,geom=partition()
    L=tables()[1].copy()
    rows=[tuple(map(int,line.split())) for line in lines('region.txt')]
    check([h for h,_,_ in rows]==[h for h in range(1,4000) if h%30 not in S])
    check(all(min(a,b)>=0 for h,a,b in rows))
    L.update({h:a+b for h,a,b in rows})
    L.update({h:0 for h in range(1,4000) if h%30 in S})
    check(set(L)==set(range(1,STOP)))
    N={h:lookup(h) for h in range(1,STOP)}
    check(sorted(h for h in N if N[h] is None)==sorted(direct+geom))
    outputs=lines('direct.txt')
    vals=[direct_line(x) for x in outputs]
    check([h for h,_,_ in vals]==direct)
    for h,n,_ in vals:N[h]=n
    covered=reports()
    extra={}
    for (name,width),batch in groups().items():
        txt=covered[name].decode('ascii').splitlines()
        check(txt[0]=='batch '+name and txt[1].startswith(f'orders from {batch[0][0]} shifts 4116 boxes '))
        hs={r[0] for r in batch}
        singles=0
        for ln in txt[3:-1]:
            h,n,v,*r=map(int,ln.split())
            check(h in hs and h not in extra and n>0 and v>=0)
            singles+=n
            extra[h]=v
            if v:
                lo,hi,u,l=r
                check(lo<=hi and 0<=u<2**64 and 0<=l<2**64)
                if v==1:check(lo==hi==u*2**64+l)
                w=order(h)
                for x in {lo,hi}:
                    check(x%w[8]%w[7]>remainder_bound(h,w))
                    witness(h,x,2)
            else:
                check(not r)
        tag,n,kind,k=txt[-1].split()
        check(tag=='individual' and kind=='unresolved' and int(k)==singles and int(n)>=0)
    for h in geom:N[h]=L[h]+extra.get(h,0)
    for h in N:
        check(0<=N[h]<=tenth(h)-order(h)[8]-1 and (N[h]>0)==(cost(h)>=2),h)
    return N,L,extra

def table():
    N,_,_=assemble()
    return ('h N2\n'+''.join(f'{h} {N[h]}\n' for h in N)).encode('ascii')

def correction_table():
    N,L,_=assemble()
    return ('h correction\n'+''.join(f'{h} {N[h]-L[h]}\n' for h in N if N[h]!=L[h])).encode('ascii')

def audit():
    check(digest(direct_input(range(1,STOP)))==ROW_HASH)
    print('old weights and endpoints',ROW_HASH)
    N,L,extra=assemble()
    check((ROOT/'N2.txt').read_bytes()==table())
    check((ROOT/'corrections.txt').read_bytes()==correction_table())
    check(all(N[h]==values.population(h) for h in N))
    for h in (23324,53323,53324):
        check(values.population(h)==lookup(h))
    print('table SHA256',digest(table()))
    print('corrections SHA256',digest(correction_table()))
    for bad in (table()[:-1],table()+b'\n',table().replace(b'5646 1565962541678',b'5646 1565962541677')):
        try:values.parse(bad)
        except ArithmeticError:pass
        else:check(False,'damaged table accepted')
    for x in (None,True,1.0,0,-1):
        try:values.population(x)
        except ValueError:pass
        else:check(False,'bad order accepted')
    print('rejected three table mutations and five invalid orders')
    direct,geom=partition()
    for name,orders in (('new direct',direct),('new geometric',geom),('all new',direct+geom)):
        print(name,len(orders),'sum',sum(N[h] for h in orders))
    scalar=lines('scalar.txt')
    check(len(scalar)==46 and set(scalar)<=set(lines('direct.txt')))
    controls=[direct_line(line) for line in lines('controls.txt')]
    check(len(set(h for h,_,_ in controls))==len(controls)==21)
    check(all(h in geom and N[h]==v for h,v,_ in controls))
    print('controls',len(scalar),'scalar duplicates',len(controls),'direct vs geometric including',
          sum(N[h]!=L[h] for h,_,_ in controls),'positive corrections')
    direct_counts=[list(map(int,line.split())) for line in lines('direct.txt')]
    print('direct boxes',sum(r[2] for r in direct_counts),'blocks',sum(r[3] for r in direct_counts))
    report=list(reports().values())
    shared=sum(int(r.splitlines()[1].split()[-1]) for r in report)
    individual=sum(int(r.splitlines()[-1].split()[1]) for r in report)
    residual=sum(int(r.splitlines()[-1].split()[-1]) for r in report)
    print('groups',len(report),'shared',shared,'individual',individual,'residual',residual)
    print('new extras',len(extra),'residual orders',sum(t>0 for t in extra.values()),
          'positive orders',sum(extra.values()),'skips')
    bad=[h for h in N if N[h]!=L[h]]
    print('range orders nonzero N2 L positive_orders positive_sum negative_orders negative_sum')
    for a,b in [(1,1299),(1300,3999),(4000,5999),(5647,23323),(6000,23323),(1,23323)]:
        hs=range(a,b+1)
        pos=[N[h]-L[h] for h in hs if N[h]>L[h]]
        neg=[N[h]-L[h] for h in hs if N[h]<L[h]]
        print(a,b,sum(N[h]>0 for h in hs),sum(N[h] for h in hs),sum(L[h] for h in hs),
              len(pos),sum(pos),len(neg),sum(neg))
    for sign in (-1,1):
        hs=[h for h in bad if (N[h]-L[h])*sign>0]
        print('sign',sign,'count',len(hs),'first',hs[0],'last',hs[-1])
        for h in (hs[-1],max(hs,key=lambda h:(N[h]-L[h])*sign)):
            print(h,'L',L[h],'correction',N[h]-L[h],'N2',N[h])
    check(max(bad)==5646 and N[5646]==L[5646]+1)
    x=16549265699476337368911203054213
    print('last extra',x,'witness',*witness(5646,x,2))
    print('last failures by residue, with signed correction')
    for r in range(30):
        hs=[h for h in bad if h%30==r]
        if hs:
            h=hs[-1]
            print(r,h,N[h]-L[h])
        else:print(r,'none')
    for h in (1,5,21,122,421,1300,1648,1798,2629,4124,5646,5647,23323,23324,53323,53324):
        print(h,values.population(h))

if __name__=='__main__':
    audit()
