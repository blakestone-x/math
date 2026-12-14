#!/usr/bin/env python3
"""Cold replay for the nine-label square repair, with stdlib integer/rational arithmetic."""
from network import *
from collections import Counter

def verify():
    if not __debug__:raise RuntimeError('Enable assertions')
    guards();components()
    records=defaultdict(list)
    paths=sorted(Path(__file__).parent.glob('tests-*.json'))
    assert paths
    for path in paths:
        for idx,(m,txt,*args) in enumerate(json.loads(path.read_text()),1):
            assert type(m)==int and type(txt)==str
            c=tuple(map(int,txt))
            records[m,c].append(args)
            if m==9 and len(args[1])>1:
                assert path.name=='tests-16.json' and idx==16
                assert [a for a,b in args[1]]==[250,670]
    nword=nrow=ngraph=direct=0
    floors=defaultdict(list)
    segments=Counter()
    print('m h : words, complete, graphs requiring masks, records')
    for m in range(3,10):
        for h in range(min(m-3,3 if m<9 else 4)+1):
            classes=words(m-h)
            count=full=need=0
            for c in classes:
                rows=records.pop((m,c))
                assert rows
                count+=len(rows)
                tests=[]
                for args in rows:
                    if m<9:
                        E0,d,f=component(c,m,*args)
                        floors[m,0].append(f[0])
                        floors[m,67].append(f[1])
                    else:
                        E0,d,f=single(c,*args)
                        start,lists=args
                        segments[start,len(lists)]+=1
                        floors[start,len(lists)].append(f)
                        if len(lists)>1:
                            assert c==(0,1,0,1,0,1,0,1) and start==32
                            G=rim(8)|{(i,8)for i in range(8)if i not in (1,3)}|{(0,2),(2,4)}
                            assert E0==G and d==[6,4,5,4,6,3,6,3,8]
                            assert f>F(3901326892,10**9)
                    assert rim(len(c))<=E0
                    tests.append((E0,d))
                if any(len(G)==m*(m-1)//2 and min(d)==m-1 for G,d in tests):
                    full+=1
                else:
                    allbits,coverage=mask_builder(c,m)
                    union=0
                    for G,d in tests:union|=coverage(G,d)
                    assert union==allbits,(m,c,(allbits^union).bit_count())
                    need+=allbits.bit_count()
            print(m,h,':',len(classes),full,need,count)
            nword+=len(classes);nrow+=count;direct+=full;ngraph+=need
    assert not records
    print('files, words, complete, masked graphs, records',len(paths),nword,direct,ngraph,nrow)
    for m in range(3,9):
        print('component',m,'floors 1e-6',min(floors[m,0]),min(floors[m,67]))
    for key in sorted(segments):
        print('single start 1e-4 and lists',key,'rows',segments[key],'floor 1e-9',min(floors[key])*10**9//1)
    print('PASS finite checks')

if __name__=='__main__':verify()
