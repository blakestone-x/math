"""Exact finite checks. All arithmetic and counts are deterministic integers."""
from collections import Counter
from functools import lru_cache
from hashlib import sha256
from itertools import combinations,product
from pathlib import Path
import core as C
import carrier as R
import scaled as S
import core_checks as old

def require(b,context):
    if not b:
        raise AssertionError(context)

def reject(f,*args):
    try: f(*args)
    except ValueError:return
    raise AssertionError("invalid record accepted")

def universal():
    # Previous starts are packed into bit masks, one per offset and letter.
    # Remove every previous start that disagrees at a fixed/fixed position.
    # A survivor would be compatible with this window for some settings.
    blocked=[{"0":0,"1":0} for _ in range(C.KWORD)]
    for i,window in enumerate(C.subwords(C.PATTERN,C.KWORD)):
        possible=(1<<i)-1
        for j,c in enumerate(window):
            if c in "01":
                possible&=~blocked[j][c]
                blocked[j]["1" if c=="0" else "0"]|=1<<i
        require(not possible,"compatible overlapping templates")
    require(tuple(i for i,c in enumerate(C.PATTERN) if c=="*")==C.SITES,"core centers")
    require(C.PATTERN.count("?")==len(S.BLOCKS)*4,"unknown data site")
    require(all("?" not in C.PATTERN[p-C.M:p+C.M+1] for p in C.SITES),"local words vary")
    require(all(a+10<=b for (a,_),(b,_) in zip(S.BLOCKS,S.BLOCKS[1:])),"block overlap")
    prefixes=sorted({v for _,v in S.BLOCKS})
    for z in prefixes:
        require(all(z[d:]!=z[:-d] for d in range(1,5)),"periodic marker")
        # Test every possible 14-bit neighborhood and every legal drift.
        for i in range(16384):
            y=f"{i:014b}"
            for j in range(5):
                if y[j:j+6]==z:
                    require(S.read_block(y,2,z)==int(y[j+6:j+10],2),"data reader")
    print("template SHA256",sha256(C.PATTERN.encode()).hexdigest())
    print("pairwise-incompatible 31-windows",C.N-C.KWORD+1,"all start pairs",
          (C.N-C.KWORD+1)*(C.N-C.KWORD)//2)
    print("data marker prefixes",len(prefixes),"available blocks",len(S.BLOCKS),"used",len(S.USED))

def poly_mul(a,b):
    z=0
    for i in range(12):
        if b>>i&1:z^=a<<i
    for i in range(22,11,-1):
        if z>>i&1:z^=R.MOD<<(i-12)
    return z

def symbolic_product(p,q):
    # Linear forms in two unknown error magnitudes X,Y. Return packed
    # coefficients of X^2, XY, Y^2. XOR is addition on packed triples.
    a,b=p
    c,d=q
    return R.mul(a,c)<<24 | (R.mul(a,d)^R.mul(b,c))<<12 | R.mul(b,d)

def carrier_checks():
    require(len(set(R.EXP[:R.Q-1]))==R.Q-1 and 0 not in R.EXP,"multiplicative order")
    for z in range(R.Q):
        for j in range(R.BITS):
            require(R.mul(z,1<<j)==poly_mul(z,1<<j),"field multiplication")
        if z:
            require(R.mul(z,R.ratio(1,z))==1,"inverse")
    # Exact field-linearity reduces all systematic inputs to these columns.
    for j in range(R.DATA):
        raw="0"*(12*j)+f"{1:012b}"+"0"*(12*(R.DATA-1-j))
        out=R.encode(raw)
        require(out[j]==1 and not any(R.syndrome(out)) and R.decode(out)==raw,"systematic encoding")
    cols=dict(enumerate(zip(*R.MATRIX),1))
    pairs=0
    for a in cols:
        single=tuple((c,0) for c in cols[a])
        require(R.quadratic(single,symbolic_product)==(0,0,0),"single error rank")
        require(R.locate(cols[a])==((a,1),),"one error")
    for a,b in combinations(cols,2):
        s=tuple(zip(cols[a],cols[b]))
        den,u,v=R.quadratic(s,symbolic_product)
        t=a^b
        square=R.mul(t,t)
        require(square and den==square<<12 and u==R.mul(t,square)<<12 and
                v==R.mul(R.mul(a,b),square)<<12,"locator identity")
        # S1 + b S0 = (a+b)X, so correct magnitudes recover even when S0=0.
        require(tuple(e^R.mul(b,d) for e,d in zip(s[1],s[0]))==(t,0),"magnitude identity")
        for x,y in ((1,1),(a,b)):
            values=tuple(R.mul(x,l)^R.mul(y,r) for l,r in s)
            require(R.locate(values)==((a,x),(b,y)),"locator implementation")
        pairs+=1
    require(R.locate((0,0,0,0))==(),"no errors")
    print("carrier field modulus",hex(R.MOD),"data symbols",R.DATA,"total",R.SYMS)
    print("symbolic two-error locator pairs",pairs,"nonzero magnitude pairs per location pair",(R.Q-1)**2)

@lru_cache(None)
def choices(seed,x):
    out=C.test(x,seed)
    tag="0"+C.bits(seed,16)+C.bits(out.label,2)+str(out.color)
    return tag,C.candidates(tag)

def graph():
    # Each frontier path fixes 18+depth initial message bits, leaving every
    # later bit independent. A failed record consumes one bit from the tail.
    states={(s,b):4*s+b for s in range(65536) for b in range(4)}
    hist=[]
    tests=0
    examples={}
    alt=0
    while states:
        depth=len(hist)
        require(depth<S.DTAIL-1,"unexpected terminal branch")
        nxt={}
        passed=0
        for (seed,b),prefix in states.items():
            x=C.BOOK[b+2]
            out=C.test(x,seed)
            if out.accepted():
                tag,candidates=choices(seed,x)
                require(old.classes(x,candidates)==243,"core channel class")
                # Check a full representative for each symbolic prefix.
                # Its unconstrained binary suffix is copied unchanged.
                msg=prefix<<(S.MSG-18-depth)
                data="0"*depth+"1"+"0"*(R.K-depth-1)
                require(S.frame(msg)==(x,data,tag) and S.undo(x,data,tag)==msg,"frame inverse")
                passed+=1
                alt+=len(candidates)>1
                examples.setdefault(depth,msg)
            else:
                successor=(int(C.compress(x,seed),2)<<1)|(b>>1)
                for new in (0,1):
                    nb=(b&1)*2+new
                    state=successor,nb
                    require(state not in nxt,"transition collision")
                    require(2*(successor&1)+(nb>>1)==b,"wrong previous class")
                    nxt[state]=2*prefix+new
            tests+=1
        hist.append(passed)
        states=nxt
    cover=sum(n<<(len(hist)-1-i) for i,n in enumerate(hist))
    require(cover==1<<(17+len(hist)),"uncovered control prefix")
    print("accepted disjoint prefixes by failed-seed count",hist)
    print("reachable state visits",tests,"accepted prefixes",sum(hist),"multiple candidates",alt)
    print("coverage",cover,"of",1<<(17+len(hist)),"control prefixes of",17+len(hist),"bits")
    print("all 2^"+str(S.MSG),"messages covered by arbitrary remaining suffixes; max retries",len(hist)-1)
    print("effective suffix lengths",R.K-len(hist),"through",R.K-1)
    return examples

def physical(examples):
    exact=other=0
    for depth,msg in examples.items():
        msg|=((1<<(S.MSG-18-depth))-1)//3
        x,data,tag=S.frame(msg)
        w=S.encode(msg)
        require(S.decode(w)==msg,"direct end-to-end")
        exact+=1
        for a,b in ((S.USED[0][0],S.USED[-1][0]),(C.SITES[0],C.SITES[-1]),
                    (C.N-1,C.N),(C.SITES[3],S.USED[35][0]+6)):
            for u,v in product("DS01",repeat=2):
                def edit(z,p,c):
                    if c=="D":return z[:p]+z[p+1:]
                    if c=="S":return z[:p]+str(1-int(z[p]))+z[p+1:]
                    return z[:p]+c+z[p:]
                z=edit(edit(w,a,u),b,v)
                require(S.decode(z,False)==msg,"physical edit")
                other+=1
        if depth in (0,len(examples)-1):
            require(S.decode(w[2:])==S.decode("01"+w)==msg,"drift")
            exact+=2
    # Re-evaluate the original gram engine on nonzero carriers, outside
    # the quotient. Its witnesses must decode on the actual data-bearing word.
    for x in C.BOOK:
        word=S.payload(x,"1"*R.K)
        for seed in (0,1234,65535):
            table=C.hash_table(seed)
            _,_,_,ones,odd,w=C.closure.analyse(C.P,word,C.RULES,lambda g:table[C.PROJECT.get(g,0)],K=C.K)
            t=C.test(x,seed)
            if C.IRREGULAR[x] and table[10]==0:
                require(not t.accepted(),"irregular coverage")
            elif odd:
                require(C.dictionary(x)[t.fail][0]==w.indices,"same extracted rules")
                enc=C.dictionary(x)[t.fail][2]
                recovered=C.wc.decode(C.P,word,enc)
                require(tuple(recovered)==tuple(b for j in w.indices for b in C.RULES[j].bubbles),
                        "carrier-dependent witness")
            else:
                require(t.accepted() and t.color==len(ones&set(C.subwords(word,C.L)))%2,"same color")
    print("physical codeword checks",exact,"radius verified and",other,"two-edit promises")
    print("full nonzero-carrier gram recomputations",len(C.BOOK)*3)

def negative():
    # Different arbitrary suffixes are real data. Removing the carrier
    # leaves identical core and tag on these two distinct messages.
    x,u,t=S.frame(0)
    y,v,s=S.frame(1)
    require(x==y and t==s and u!=v and S.encode(0)!=S.encode(1),"carrier control")
    # Removing the color bit makes two words differ only at four centers.
    a=S.frame(6<<(S.MSG-18))
    b=S.frame(7<<(S.MSG-18))
    require(a[1]==b[1] and a[2][:-1]==b[2][:-1] and (a[0]^b[0]).bit_count()==4,
            "color control")
    # If a fixed prefix has period 1, two shifted reads can disagree.
    bad="00000001111000"
    require(bad[:6]==bad[1:7] and bad[6:10]!=bad[7:11],"marker control")
    reject(S.decode,"0"*(C.NWORD+3))
    print("controls: dropping either carrier or color creates ambiguity; periodic marker fails")

if __name__=="__main__":
    universal()
    old.geometry()
    old.seeds()
    old.windows()
    carrier_checks()
    examples=graph()
    physical(examples)
    negative()
    print("PASS")
