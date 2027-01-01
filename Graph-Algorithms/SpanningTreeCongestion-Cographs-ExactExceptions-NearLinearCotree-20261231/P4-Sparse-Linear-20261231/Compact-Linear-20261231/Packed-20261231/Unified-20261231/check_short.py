"""Reconstruct table volumes and compare bounded witness logs against full logs."""
from audit_dyadic import bad_encodings,result,shapes,code
from verify_packed import prepare
from itertools import chain,islice
import sys

def volume(t):
    root,_=prepare(t)
    todo=[root]
    slots=0
    while todo:
        node=todo.pop()
        top=len(node)
        steps=[]
        while not node.terminal():
            a,b=node.left,node.right
            if len(a)<len(b):a,b=b,a
            todo.append(b)
            steps.append(len(b))
            node=a
        for j in range(top.bit_length()):
            runs=[]
            for i in steps:
                if runs and runs[-1]+i<=1<<j:
                    runs[-1]+=i
                else:
                    runs.append(i)
            steps=runs
            slots+=len(steps)+1
    return len(root),slots

def test(exe,n):
    assert __debug__
    graphs=probes=before=after=storage=charge=0
    it=chain((t for row in shapes(n) for t in row),bad_encodings(),
             (('J',)+((),)*m for m in (2,3,8,16,32,64,128)))
    while batch:=list(islice(it,64)):
        lines=[mode+' '+code(t) for t in batch for mode in ('RUN','SHORT')]
        outs=result([exe],lines)
        for t,full,thin in zip(batch,outs[::2],outs[1::2],strict=True):
            m,w=volume(t)
            a=full.split()
            b=thin.split()
            assert a[:5]==b[:5]
            assert int(a[0])==w<=16*m and int(a[1])<=1843557*m
            assert int(a[3])==len(a)-5<=5*m.bit_length()
            for x,y in zip(a[5:],b[5:],strict=True):
                left,i=x.rsplit(',',1)
                right,j=y.rsplit(',',1)
                assert left==right and int(j)==min(1,int(i))
                before+=int(i);after+=int(j)
            graphs+=1;probes+=int(a[3]);storage+=w;charge+=int(a[1])
    print(f'order={n} extras=47 inputs={graphs} probes={probes} storage={storage} charge={charge}')
    print(f'full_hit_entries={before} short_hit_entries={after}')
    print('PASS table volumes, probe order, counters, and shortened hit counts')
if __name__=='__main__':
    test(sys.argv[1],int(sys.argv[2]))
