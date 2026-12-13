"""Compile exact, checked inputs for verify.cpp and one.cpp."""
from allorders import HERE, ninth, copies, require
from ninth import LABEL, basis, slope, E, denom, digits, dot
from allorders import S
# Both all-order calculators have the same basename. Load the eighth by path.
from runpy import run_path
eighth = run_path(str(HERE.parent.parent/'eighth/cutoff/allorders.py'))['eighth']
from audit import weights


def expand(x,w):
    c = []
    for t in reversed(w):
        a,x = divmod(x,t)
        c.append(a)
    return tuple(reversed(c))


def earlier(h):
    return weights(h)+[eighth(h)]


def data(h,generate):
    w = earlier(h)
    B = list(basis(h))
    if dot(B[-1],w)!=0:
        B[-1] = expand(w[-1],w[:7])+(-1,)
    require(all(dot(v,w)==0 for v in B))
    require((LABEL[h%600]==1)==(h%30 in S))
    target = dot(digits(h),w) if generate else ninth(h)
    return [h,*w,target,*(x for col in B for x in col[:7])]


def unusual(h):
    if h>=1000:
        return False
    v = expand(eighth(h),weights(h))
    return 2*sum(abs(a-b) for a,b in zip(v,basis(h)[-1]))>h


def batches(lo,hi,j,generate=False):
    ids = [h for h in range(lo,hi) if LABEL[h%600]==j]
    special = {h for h in ids if unusual(h)}
    groups = [[h for h in ids if h not in special]]+[[h] for h in sorted(special)]
    for group in groups:
        if not group:
            continue
        A = [row[:7] for row in slope(j)]
        if group[0] in special:
            h = group[0]
            A[-1] = tuple(x*600//h for x in expand(eighth(h),weights(h)))
        yield [len(group),j,E[j][-1]//denom(j)]
        yield from A
        for h in group:
            yield data(h,generate)


def single_rows():
    # All S rows at 113 and above are covered by the one-copy mode of verify.cpp.
    for line in (HERE.parent/'terms.txt').read_text().splitlines():
        h,*w,x = map(int,line.split())
        require(x==ninth(h))
        if copies(h)<=1:
            yield [h,*w,x]
    for h in range(113,359):
        if copies(h)==1 and h%30 not in S:
            yield [h,*earlier(h),ninth(h)]
