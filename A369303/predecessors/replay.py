"""Literal Shannon-seed diagnostics only, with no substitution of trial histories."""
# Adapted from A369303/retirement/replay.py. Also track the actual tail
# requests and both preceding values. These scales do not stand for the trial.
from collections import Counter


def trajectory(cap):
    # One monotone search per exact request. Only used numbers may be skipped.
    used = bytearray(cap)
    used[1] = used[2] = 1
    a,b = 1,2
    n = 2
    pointers = {}
    while True:
        word = str(10*(a%10)+int(str(b)[0]))
        c = pointers.get(word,1)
        while used[c] or word not in str(c):
            c += 1
        pointers[word] = c+1
        used[c] = 1
        n += 1
        yield n,word,c,used
        a,b = b,c


def target(x):
    s = str(x)
    return "8" not in s and all(s[i]!="7" or s[i-1]=="0" for i in range(1,len(s)))


def main():
    scales = [8*10**k for k in range(3,6)]
    first = [1,2]
    prior = None
    last, now = 1,2
    for n,w,c,used in trajectory(10_000_000):
        a,b = last,now
        last,now = now,c
        if n<=66:
            first.append(c)
            if n==66:
                assert first == [
                    1,2,12,21,22,112,121,210,120,10,11,13,110,31,3,113,131,231,122,111,
                    211,123,114,310,43,4,34,143,41,134,115,141,51,15,116,151,61,16,117,
                    161,71,17,118,171,81,18,119,181,91,19,311,93,190,312,23,220,32,30,223,
                    20,132,14,212,42,24,221]
                print("first 66 terms agree with OEIS revision 11")
        B = scales[0]
        T = B//8
        if prior is None:
            if c < B:
                continue
            prior = n
            tests = {}
            trace = []
            later = Counter()
            old = Counter()
            mx = c
            tail = [v for v in range(B-10,B) if target(v)]
            open_at_start = [v for v in tail if not used[v]]
            print("B",B,"crossing",n,w,c,"last-ten targets open",len(open_at_start))
            print("p, test index, answer, last-ten p-targets open before test,",
                  "later outputs below pT, with leading digit outside [p,8]")
        if B-10<=c<B:
            trace.append((n,a,b,w,c))
        mx = max(mx,c)
        for p in range(1,8):
            if p not in tests:
                if w!="8" or c<p*T:
                    continue
                # c contains 8, so marking it used preserves every target count.
                subset = [v for v in tail if v%10 < p or v%10 == 9]
                tests[p] = (n,c,sum(not used[v] for v in subset))
            if c<p*T:
                later[p] += 1
            if not p <= int(str(c)[0]) <= 8:
                old[p] += 1
        if c != B:
            continue
        assert w=="8"
        for p in range(1,8):
            print(p,*tests[p],later[p],old[p])
        leftover = [B-v for v in tail if not used[v]]
        print("maximum",mx,"stop",n,"remaining last-ten target offsets",leftover)
        print("Last ten in time order: index, older, preceding, request, output")
        for step in trace:
            print(*step)
        if B==8000:
            assert len(open_at_start)==8 and not leftover
            assert tests[5] == (7637,5803,6) and later[5] == 29
            assert tests[6] == (7846,6108,6) and later[6] == 36
            assert tests[7][2] > 4 and later[7] == 39
        if B==800000:
            assert mx<9*T and len(leftover)==8
            assert sum(later.values()) == sum(old.values()) == 0
        prior = None
        scales.pop(0)
        if not scales:
            return


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    main()
