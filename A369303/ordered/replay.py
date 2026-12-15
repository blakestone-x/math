"""Recheck order. Artificial continuations only. No giant trial is evaluated."""
from itertools import count

F = [8969792919395949,1811713121416151,2822723212426252,3833732313436353,
     4844742414346454,5855752515356545,6866762616365646,7877672717375747]
T0 = 10**29
Z = [q*T0-10**27+(f+1)*10**11-1 for q,f in enumerate(F,1)]


def request(a,b):
    return str(10*(a%10)+int(str(b)[0]))


def transition(T,q,start,older,accelerate,limit):
    """Exact state at Z=start follows Z-1,Z. Earlier omissions retained by value.

    Each word searches the same increasing stream. Optionally skip candidates
    rejected at previous uses of that same word. The bound 'limit' aborts,
    never declares a crossing or a stop.
    """
    B = q*T
    a,b = start-1,start
    assert older == sorted(set(older)) and all(
        x<a and str(b)[0] not in str(x) for x in older)
    used = set()
    pos = {}
    log = []
    for step in range(limit):
        w = request(a,b)
        for i in count(pos.get(w,0)):
            x = older[i] if i<len(older) else start+1+i-len(older)
            if x not in used and w in str(x):
                break
        if accelerate:
            pos[w] = i+1
        assert x<(q+1)*T
        used.add(x)
        log.append((a,b,w,x))
        a,b = b,x
        if x==B:
            assert w==str(q)
            holes = [y for y in older if y not in used]
            holes.extend(y for y in range(start+1,B) if y not in used)
            assert all(str(q) not in str(y) for y in holes)
            return holes,log
    raise RuntimeError("test limit, no stopping conclusion")


def diagnostics():
    print("Boundary records (formula only)")
    for q,z in enumerate(Z,1):
        print(q,z)
        d = str(z)[0]
        assert d==str(9 if q==1 else q-1)
        assert all(str(i)+d in str(z) for i in range(1,10))
    print("Short artificial starts, same old holes in both searches")
    print("width steps in all trials, older holes entering trial 8, "
          "index of crossing, tests, stop, final holes")
    T = 10**7
    for width in (20,100,200,500):
        holes = []
        steps = 0
        for q in range(1,9):
            start = q*T-width-1
            before = len(holes)
            args = T,q,start,holes
            indexed = transition(*args,True,30000)
            direct = transition(*args,False,30000)
            assert direct==indexed
            holes,log = indexed
            steps += len(log)
        crossing = next(i for i,row in enumerate(log,1) if row[3]>=8*T)
        tests = [next(i for i,(_,_,w,x) in enumerate(log,1)
                      if i>=crossing and w=="8" and x>=p*T) for p in range(1,8)]
        assert tests==sorted(tests)
        for p,test in enumerate(tests,1):
            assert all(p*T<=x<9*T for a,b,w,x in log[test-1:])
        print(width,steps,before,crossing,*tests,len(log),len(holes))


def witness(T,report=False):
    """All positive integers through B+3980 except 'gaps' are used."""
    B = 8*T
    a,b = B+999,5*T-9
    gaps = {6*T-920,6*T-820,7*T-720,B-41,*range(B-10,B+1),
            *(B+x for x in (170,489,1779,2579,2679,3380,3870,3980))}
    assert a not in gaps and b not in gaps and len(gaps)==23
    tests = {}
    log = []
    if report:
        print("Artificial continuation, T =",T)
        print("step older preceding request answer test")
    for i in range(1,24):
        w = request(a,b)
        x = min(y for y in gaps if w in str(y))
        reached = []
        for p in range(1,8):
            if p not in tests and w=="8" and x>=p*T:
                reached.append(p)
                tests[p] = i
        log.append((a,b,w,x))
        if report:
            print(i,a,b,w,x,','.join(map(str,reached)) if reached else '-')
        gaps.remove(x)
        a,b = b,x
    assert not gaps and b==B
    assert list(tests.values()) == [4]*5+[23]*2
    assert [w for a,b,w,x in log] == (
        "94 17 48 8 95 7 97 7 77 18 95 7 57 28 96 7 67 38 98 7 87 98 8".split())
    assert [x-B for a,b,w,x in log if B-100<=x<B]==[
        -6,-41,-10,-3,-9,-5,-8,-4,-7,-2,-1]
    return [x-B for a,b,w,x in log if x>=B-100]


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    diagnostics()
    out = witness(10**6,True)
    assert all(witness(10**k)==out for k in (7,29,60))
    print("Same trace at exponents 6, 7, 29, 60. Artificial only.")
