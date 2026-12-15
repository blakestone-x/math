"""Bulk and layer counts with actual inputs, plus a second cone calculation."""
from inputs20 import base, S, tables, check
from poly import count, part
from chambers import Chamber, bits, cone

def generate():
    # The prior region.txt has all ordinary orders from 4000 onward.
    for h in range(1,4000):
        if h%30 not in S:
            b9,b8=base(h)[-2:]
            print(h,part(9,b9),part(8,b8),flush=True)

def alternate(path):
    rows=[tuple(map(int,line.split())) for line in path.read_text().splitlines()]
    check([h for h,_,_ in rows]==[h for h in range(1,4000) if h%30 not in S])
    inherited=tables()[1]
    for h in [4000,4016,4124,4517,5103,5646,5647,5999]:
        v,w=count(h)
        check(v+w==inherited[h])
        rows.append((h,v,w))
    for n in (8,9):
        c=Chamber(n,reverse=True)
        total=terms=0
        for h,v,w in rows:
            b=base(h)[-2 if n==9 else -1]
            mask=c.all
            for q,_,exclude0,exclude1 in c.tests:
                mask&=~(exclude1 if sum(x*y for x,y in zip(q,b))>0 else exclude0)
            value=0
            for i in bits(mask):
                I,d,D=c.bases[i]
                value+=cone(d,D,tuple(b[k] for k in I),73)
                terms+=1
            check(value==(v if n==9 else w),'cone disagreement',n,h)
            total+=value
        print('reverse rational',n,'orders',len(rows),'cones',terms,'sum',total,flush=True)

if __name__=='__main__':
    generate()
