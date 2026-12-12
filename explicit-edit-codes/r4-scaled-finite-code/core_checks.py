"""Core closure, field-seed and local reader checks, called by verify.py."""
from collections import Counter
from functools import lru_cache
from itertools import combinations,product
import core as F

def check(ok):
    if not ok: raise AssertionError("verification failed")

def mul(a,b):
    z=0
    for j in range(8):
        if b>>j&1: z^=a<<j
    for j in range(14,7,-1):
        if z>>j&1: z^=0x11b<<(j-8)
    return z

def geometry():
    print("n N h k L D K",F.NWORD,F.N,F.H,F.KWORD,F.L,F.D,F.K)
    print("indexed masks",F.BOOK,"oriented rules",F.ENDPOINTS)
    span={frozenset()}
    for x,y in combinations(F.BOOK,2):
        near=F.within(F.WORDS[x],F.WORDS[y],4)
        check(near==((x^y).bit_count()<=4))
        if near:
            v=F.GRAMS[x]^F.GRAMS[y]
            span|={w^v for w in span}
    check(len({F.project(w) for w in span})==len(span)==16)
    print("projected joint span",len(span))
    sizes=Counter()
    for x in F.BOOK:
        for i,(_,f,enc,stats) in enumerate(F.dictionary(x)):
            check(F.decode_header(x,i)==f)
            if enc: sizes[len(enc)]+=1
    print("full witness lengths before finite indexing",sorted(sizes.items()))

def seeds():
    hist=Counter()
    branches=Counter()
    calls=0
    for s in range(65536):
        a,b=divmod(s,256)
        check(mul(a,b)==F.field.M[a][b])
        v=b
        for j in range(4):
            check(F.hash_table(s)[1<<j]==(v&1)|((mul(v,2)&1)<<1))
            v=mul(v,a)
    for x in F.BOOK:
        images=set()
        for s in range(65536):
            result=F.test(x,s)
            table=F.hash_table(s)
            # Independent oracle: the regular triangle is inconsistent iff
            # all three differences vanish. Isolated pair has one conflict.
            bad=table[10]==0 if F.IRREGULAR[x] else all(table[z]==0 for z in (3,5,6))
            check(bad!=result.accepted())
            if not bad:
                hist["pass"]+=1
                continue
            code=F.compress(x,s)
            check(len(code)==15 and code not in images and F.expand(x,code)==s)
            images.add(code)
            _,f,_,stats=F.dictionary(x)[result.fail]
            hist["irregular" if len(f)==1 else "closure"]+=1
            calls+=stats.get("copies",0)>0
            branches[len(f),len(F.profile(f,s>>8)[0])]+=1
        for code in range(32768):
            raw=F.bits(code,15)
            if raw in images: continue
            try: F.expand(x,raw)
            except ValueError: continue
            raise AssertionError("invalid image accepted")
    print("seed/payload results",sorted(hist.items()))
    print("witness rank and initial scalar rank",sorted(branches.items()))
    print("actual closure failures using earlier supplier",calls)
    print("all 196608 compressed record memberships verified")
    check(calls>0)

def windows():
    for w in map("".join,product("01",repeat=11)):
        for a in set(F.MARKERS):
            b=a[:3]+"1"+a[4:]
            check(not (a in w and b in w))
            check(F.observe_window(w,a)==(0 if a in w else 1 if b in w else None))
    for w in map("".join,product("01",repeat=7)):
        for i in range(8):
            choices=[w[:i]+b+w[i:] for b in "01"]
            if i<7:
                choices+=[w[:i]+w[i+1:],w[:i]+str(1-int(w[i]))+w[i+1:]]
            for v in choices:
                check(abs(v[1:6].count("1")-w[1:6].count("1"))<=1)
    print("2048 marker windows and 3840 local vote transitions verified")

@lru_cache(None)
def classes(x,options):
    if x==F.TERMINAL:
        check(options==(x,))
        return 1
    count=0
    for n in range(3):
        for sites in combinations(range(11),n):
            for flags in product((0,1),repeat=n):
                known,ones=F.ALL,x
                for j,flip in zip(sites,flags):
                    if flip: ones^=1<<j
                    else:
                        known^=1<<j
                        ones&=known
                check(F.matches(options,known,ones)==(x,))
                count+=1
    check(count==243)
    return count
