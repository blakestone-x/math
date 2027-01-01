"""All connected census inputs, including those with separate STC formulas."""
from compare import order, good, code, graph, shapes
from subprocess import run
from itertools import islice
import sys

def test(lean,cpp,n):
    census=(t for row in shapes(n) for t in row)
    tests=calls=ticks=candidates=checks=0
    while batch:=list(islice(census,256)):
        s=[code(t) for t in batch]
        lines=''.join(f'OPT {w}\n' for w in s)
        answers=run([lean],input=lines,check=True,capture_output=True,text=True).stdout.splitlines()
        queries=[]
        expected=[]
        for w,t,v in zip(s,batch,answers,strict=True):
            P,c,h,*hits=map(int,v.split())
            m,layout=order(w)
            g=graph(t)
            degrees=list(map(len,g))
            want=[i for i,r in layout if good(g,degrees,r,P)]
            assert want and want==hits,(w,P,want,hits)
            assert 0<=P<=2*m and c<=(2*m).bit_length()+1 and h<=20484*m*c
            queries.append(f'1 {P} : {w}')
            expected.append('1')
            candidates+=len(layout)
            if P:
                assert not any(good(g,degrees,r,P-1) for r in range(m)),(w,P)
                candidates+=m
                queries.append(f'1 {P-1} : {w}')
                expected.append('0')
            calls+=c
            ticks+=h
        for mode in ([],['--force']):
            out=run([cpp,'--threshold']+mode,input='\n'.join(queries)+'\n',check=True,
                    capture_output=True,text=True).stdout.splitlines()
            assert out==expected
        checks+=len(queries)
        tests+=len(s)
    print(f'census_n={n} optimizations={tests} decision_calls={calls} cursor_iterations={ticks}')
    print(f'center_comparisons={candidates} cpp_threshold_checks_per_mode={checks}')
    print('PASS least pair limit, exact represented centers, accounting, C++ in both modes')
if __name__=='__main__':
    test(sys.argv[1],sys.argv[2],int(sys.argv[3]))
