"""Extra verification of all 30 infinite lower bounds using only integers."""
from check import parameters, CARRIES, verify, check_digits
from threshold import add, scale, sub, const, subtract, survives, violation, neg
from sys import argv, path
from pathlib import Path
path.insert(0, str(Path(__file__).resolve().parent.parent))
import checker



def cover(H):
    check_digits(H)
    # threshold.py represents inequalities in the four digits and m>=1.
    # The parameter n in the main paper is m-1.
    i,j,k,l,m = (tuple(int(q==idx) for q in range(6)) for idx in range(5))
    args = [add(scale(y-x,m),const(2*x-y)) for x,y in
            zip(parameters(H,0),parameters(H,1),strict=True)]
    h,b,t,z,L,K,J,I,Q,R,S,T,U = args

    def region(q,a,d,c,e):
        D = (add(i,scale(a,b),const(d),scale(c,z),scale(e,I)),
             add(j,const(-a),scale(d,h),scale(c,t),scale(e,J)),
             add(k,const(-d),scale(c,t),scale(e,K)),add(l,const(-c),scale(e,L)))
        last = sub(q,const(e))
        verify(e<=0 and last[-2]>=0 and sum(last)>=0,'last sign')
        out = [sub(last,h)]
        for mask in range(1,16):
            x = add(*(val for ix,val in enumerate(D) if mask >> ix & 1))
            out.extend([sub(add(x,last),h),sub(violation(x),h)])
        return out

    base = [neg(v) for v in [i,j,k,l]] + [sub(i,h),sub(j,h),sub(k,t),sub(l,L)]
    boxes = [base]
    for digit,bound in [(l,R),(k,S),(j,T),(i,U)]:
        boxes.append(base+[violation(sub(bound,digit))])
        base = base+[sub(digit,bound),sub(bound,digit)]
    counts = []
    for ix,box in enumerate(boxes):
        parts = [box]
        peak = 1
        # Reducing q further only relaxes the positive budget.
        q = sub(Q,const(1)) if ix == 0 else Q
        for carry in CARRIES[H%2]:
            poly = region(q,*carry)
            parts = [p for cell in parts for p in subtract(cell,poly)]
            peak = max(peak,len(parts))
        # The faster projection in threshold.py can retain spurious
        # cells. Also eliminate the parameter in each survivor, using
        # the five-variable procedure from the fifth-term checker.
        for cell in parts:
            system = cell+[sub(const(1),m)]
            verify(not checker.survives(checker.merge(system)),(H,ix,cell))
        checker.survives.cache_clear()
        counts.append(peak)
        survives.cache_clear()
    print(H,counts,flush=True)


if __name__ == '__main__':
    for H in (map(int,argv[1:]) if len(argv)>1 else range(22,52)):
        cover(H)
