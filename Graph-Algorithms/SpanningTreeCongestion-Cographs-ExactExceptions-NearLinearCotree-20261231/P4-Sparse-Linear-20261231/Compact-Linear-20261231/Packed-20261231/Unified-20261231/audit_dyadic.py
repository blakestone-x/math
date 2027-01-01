"""Replay every adaptive probe and its charge. Requires assertions enabled."""
import sys
from itertools import chain,islice,groupby
from subprocess import run
from compare import graph, shapes, code
from verify_packed import labels, oracle, difficult

def result(cmd,lines):
    return run(cmd,input='\n'.join(lines)+'\n',text=True,capture_output=True,
               check=True).stdout.splitlines()

def bad_encodings():
    # Long combs, balanced joins, equal-size sides and spiders with heads.
    for m in (2,3,4,7,8,15,16,31,32,63):
        a=('U',)+((),)*m
        yield ('J',a,a)
        yield ('J',('U',(),()),('U',('J',(),()),('T',m,None)))
        b=()
        for i in range(m):
            b=(('U','J')[i%2],(),b) if i%3 else (('U','J')[i%2],b,())
        yield ('J',('U',(),()),b)
        yield ('J',('F',m,('T',2,('U',(),()))),('T',m,None))

def main(lean,cpp,n,extra):
    assert __debug__
    it=chain((t for row in shapes(n) for t in row),bad_encodings(),
             (difficult(i) for i in range(extra)))
    cases=trials=ticks=groups=large=work=rows=probes=side=0
    floor_diffs=up=down=0
    worst=0
    while batch:=list(islice(it,96)):
        src=[code(t) for t in batch]
        vals=result([lean],['RUN '+w for w in src])
        checks=[];expected=[];tests=[];targets=[]
        for t,w,line in zip(batch,src,vals,strict=True):
            G=graph(t)
            m=len(G)
            storage,charge,p,c,h,*records=line.split()
            p,c,h=map(int,(p,c,h))
            assert int(storage)<=16*m and int(charge)==2*int(storage)+h<=1843557*m
            assert c==len(records) and c<=5*m.bit_length() and h<=1843525*m
            actual=0
            a,b=0,6
            levels=[]
            for j,items in groupby((list(map(int,s.split(','))) for s in records),lambda v:v[0]):
                levels.append(j)
                g=1<<j
                D=labels(t,g)
                floor_diffs+=int(D!=[len(v)//g for v in G])
                items=list(items)
                assert 1<=len(items)<=5
                for idx,(_,k,u,r,f,v,y,hits) in enumerate(items):
                    assert (k==a==b if idx==len(items)-1 else a<b and k==(a+b)//2),(w,line)
                    assert u<=2*r+4*f and (f+1)*g<=m
                    cut=min(g,m.bit_length())
                    assert cut*v+y<=2*m+2*cut*f
                    good=oracle(G,D,k)
                    assert bool(hits)==good,(w,D,k,line)
                    if good:b=k
                    else:a=k+1
                    checks.append(f'{g} {k} : {w}')
                    expected.append(str(int(good)))
                    actual+=u+f+v+2
                    ticks+=u;groups+=v+1;large+=f+1
                assert a==b and oracle(G,D,a) and (a==0 or not oracle(G,D,a-1)),(w,j,a,D,line)
                assert -4*(g-1)<=g*a-p<=3*(g-1)
                up+=int(g*a>p);down+=int(g*a<p)
                if cases<350 or m>n:
                    tests.append(f'{j} {a} {w}')
                    targets.append(D)
                prev=a
                a=max(0,2*prev-6)
                b=2*prev+8
            assert levels==list(reversed(range(m.bit_length()))) and prev==p
            assert actual==h
            rows+=len(levels);cases+=1;probes+=c;work+=h
            worst=max(worst,h/m)
        for flags in ([],['--force']):
            out=result([cpp,'--threshold']+flags,checks)
            assert len(out)==len(expected)
            for i,z in enumerate(out):
                assert z==expected[i],(checks[i],expected[i],z)
        if tests:
            for v,D,s in zip(result([lean],tests),targets,tests,strict=True):
                assert list(map(int,v.split()[1].split(',')))==D,(s,v,D)
            side+=len(tests)
        trials+=len(checks)
    assert trials==probes and work==ticks+groups+large
    print(f'order={n} extras={extra}+40 inputs={cases} levels={rows} probes={probes}')
    print(f'packed_ticks={ticks} fork_slots={large} portion_slots={groups} total={work} max_per_vertex={worst:.4f}')
    print(f'labels_checked={side} levels_distinct_from_floor={floor_diffs} above_exact={up} below_exact={down}')
    print('PASS every bracket, threshold, minimum, cost and both C++ predicate modes')
if __name__=='__main__':
    main(sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4]))
