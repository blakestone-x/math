"""End-to-end finite edit code. Python >= 3.10. See README.md for exact scope."""
from collections import Counter
from dataclasses import dataclass
from functools import lru_cache, reduce
from hashlib import shake_256
from itertools import combinations
from operator import xor
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent / "r2"))
import extract as closure
import witness_codec as wc
import seed as field

# Both rank-one and rank-two witnesses use the same field. The public payload
# determines the witness length before any part of the compressed seed is read.
PWIDTH, R, CAP, A = 4, 2, 2, 8
S, DTAIL = 2*A, 2
MSG, RAW = S+DTAIL, 1+S+R+1
REP = 5
H = 14
K = (H+(H-1).bit_length()-1)//(H-1).bit_length()
KWORD = 2*H + 3
L = 3*(KWORD+2)
M = L-1
D = 8*(L+2)
SITES = tuple(i*(D+32) for i in range(1,12))
N = 12*(D+32)
NWORD = N+RAW*REP
ALL = (1<<len(SITES))-1
TERMINAL = -1

class Geometry(wc.Parameters):
    @property
    def k(self):
        return KWORD

P = Geometry(q=2, b=1, t=2, n=NWORD)

def check(ok, why):
    if not ok:
        raise ValueError(why)

check(P.h == H and P.L == L and P.m == M, "geometry")
check((field.p,field.r,field.a)==(PWIDTH,R,A), "field setup")

def bits(z,w):
    check(0<=z<1<<w,"field overflow")
    return format(z, f"0{w}b") if w else ""

def subwords(text,w):
    return (text[i:i+w] for i in range(len(text)-w+1))

def make_template():
    # Fixed local flanks prevent overlap of the two opposite 7-bit markers
    # at any relative displacement of at most four. Their other L-contexts
    # are all different. All checks are rerun independently in verify.py.
    for nonce in range(100):
        raw=shake_256(f"private finite code / {nonce}".encode()).digest((N+7)//8)
        x=list(bits(int.from_bytes(raw,"big"),8*len(raw))[:N])
        for p in SITES:
            x[p-3:p+4]="0100110"
        x="".join(x)
        # Every KWORD-window sees zero or one variable position. Test both
        # settings at each possible start, detecting repeats across starts.
        candidates=[]
        for start,w in enumerate(subwords(x,KWORD)):
            candidates.append(w)
            offset=(-start)%(D+32)
            if offset<KWORD and start+offset in SITES:
                candidates.append(w[:offset]+"1"+w[offset+1:])
        if len(set(candidates))==len(candidates):
            return x
    raise ValueError("no valid template")

TEMPLATE=make_template()
def payload(mask):
    if mask==TERMINAL:
        return "0"*N
    result=list(TEMPLATE)
    for j,p in enumerate(SITES):
        result[p]=str(mask>>j&1)
    return "".join(result)

# Three nearby regular words, one separate four-change transition and an
# isolated irregular pair. Only these endpoints can be emitted in normal mode.
BOOK=tuple(sorted((0,15,51,960,341,1365),key=payload))
WORDS={x:payload(x) for x in (*BOOK,TERMINAL)}
def index(tail):
    check(1<=len(tail)<=DTAIL and set(tail)<={"0","1"},"tail length")
    return BOOK[int("1"+tail,2)-2]

def unindex(x):
    return bin(BOOK.index(x)+2)[3:]

def grams(x):
    return frozenset(subwords(WORDS[x],L))

GRAMS={x:grams(x) for x in BOOK}
# Projection columns are designated positive grams from five different sites.
# Its restriction to the span of all conflict differences has full rank four.
PROJECT={payload(1<<j)[SITES[j]:SITES[j]+L]:v
         for j,v in [(0,1),(2,2),(4,4),(6,8),(10,10)]}
def project(support):
    return reduce(xor,(v for g,v in PROJECT.items() if g in support),0)
COORD={x:project(GRAMS[x]) for x in BOOK}

def build():
    # Four differing markers force four separate edits. Any shorter
    # difference is handled directly as an irregular candidate instead.
    irregular={x:[] for x in BOOK}
    regular=[]
    for x,y in combinations(BOOK,2):
        changes=(x^y).bit_count()
        if changes<4:
            irregular[x].append(y)
            irregular[y].append(x)
        elif changes==4:
            regular.extend([(x,y),(y,x)])
    regular.sort(key=lambda xy:(xy[0]^xy[1],xy))
    rules=[]
    for x,y in regular:
        orig, dest=WORDS[x], WORDS[y]
        local=tuple(wc.Bubble(orig[p-M:p],orig[p],orig[p+1:p+1+M],dest[p])
                    for p in SITES if orig[p]!=dest[p])
        rule=closure.rule(P,local)
        check(GRAMS[x]-GRAMS[y]==rule.neg and GRAMS[y]-GRAMS[x]==rule.pos,
              "signed gram difference")
        rules.append(rule)
    return irregular,regular,tuple(rules)
IRREGULAR, ENDPOINTS, RULES=build()
IMAGES=tuple(project(g.row) for g in RULES)

@lru_cache(None)
def dictionary(x):
    """An exact finite replacement for the long witness description.

    Enumerate from x only. No seed, supplied witness ID or survivor test.
    The long R2 codec supplies the contents of each public dictionary entry.
    """
    if IRREGULAR[x]:
        check(len(IRREGULAR[x])==1,"irregular mode")
        y=IRREGULAR[x][0]
        f=project(GRAMS[x]^GRAMS[y])
        check(f!=0,"projection lost irregular conflict")
        return (((),(f,),None,{}),)
    entries=[]
    for i,g in enumerate(RULES):
        if not g.neg <= GRAMS[x]:
            continue
        for j,h in enumerate(RULES):
            if g.row==h.row or not g.vertices & h.vertices:
                continue
            if not h.neg<=GRAMS[x]|g.pos:
                continue
            seq=g.bubbles+h.bubbles
            enc,stats=wc.encode(P,WORDS[x],seq)
            rec=wc.decode(P,WORDS[x],enc)
            check(tuple(rec)==seq,"witness serialization")
            rows=[closure.rule(P,rec[a:a+4]).row for a in (0,4)]
            f=tuple(project(z) for z in rows)
            check(f[0] and f[1] and f[0]!=f[1],"lost witness rank")
            entries.append(((i,j),f,enc,stats))
    check(0<len(entries)<=4,"regular header overflow")
    return tuple(entries)

def header(x,idx):
    return bits(idx,0 if IRREGULAR[x] else 2)

@lru_cache(None)
def decode_header(x,idx):
    check(0<=idx<len(dictionary(x)),"witness outside dictionary")
    _,f,enc,_=dictionary(x)[idx]
    if IRREGULAR[x]:
        y=IRREGULAR[x][0]
        return (project(GRAMS[x]^GRAMS[y]),)
    rec=wc.decode(P,WORDS[x],enc)
    recovered=tuple(project(closure.rule(P,rec[j:j+4]).row) for j in (0,4))
    check(recovered==f,"projected description")
    return recovered

# Every possible nonzero input for the hash is represented by an integer
# from 1 through 15. Beta is in the polynomial basis, L(c) is its low bit.
@lru_cache(None)
def power_forms(a):
    out=[]
    power=1
    for _ in range(PWIDTH):
        out.append((power,field.M[2][power]))
        power=field.M[power][a]
    return tuple(out)

@lru_cache(None)
def hash_table(seed):
    a,b=divmod(seed,256)
    cols=[(field.M[b][u]&1)|((field.M[b][v]&1)<<1) for u,v in power_forms(a)]
    values=[0]
    for c in cols:
        values.extend([v^c for v in values])
    return tuple(values)

@dataclass(frozen=True)
class Result:
    fail: int | None
    color: int | None
    label: int
    def accepted(self):
        return self.fail is None

@lru_cache(None)
def saturation(x,live):
    # Live is the bitset of rules with zero syndrome, including disabled
    # rules. Use the R2 engine on actual gram sets. A representative linear
    # hash with this same kernel pattern suffices for this cached call.
    vals=LIVE_REP[live]
    result=closure.analyse(P,WORDS[x],RULES,
                           lambda g:vals[PROJECT.get(g,0)],K=K)
    return result

LIVE_REP={}
@lru_cache(None)
def run_test(x,values):
    label=values[COORD[x]]
    for y in IRREGULAR[x]:
        if label==values[COORD[y]]:
            return Result(0,None,label)
    live=sum(1<<j for j,f in enumerate(IMAGES) if values[f]==0)
    LIVE_REP.setdefault(live,values)
    _,_,_,ones,odd,witness=saturation(x,live)
    if odd:
        check(not IRREGULAR[x] and len(witness.indices)==2,"closure mode")
        idx=next(i for i,entry in enumerate(dictionary(x)) if entry[0]==witness.indices)
        check(all(values[f]==0 for f in decode_header(x,idx)),"nonzero syndrome")
        return Result(idx,None,label)
    return Result(None,len(ones & GRAMS[x])&1,label)

def test(x,seed):
    return run_test(x,hash_table(seed))

@lru_cache(None)
def polys(f):
    return tuple(field.trim([((v>>k)&1)<<j for k in range(PWIDTH)])
                 for v in f for j in range(R))

@lru_cache(None)
def profile(f,a):
    piv={}
    for i,p in enumerate(polys(f)):
        u=field.value(p,a)
        row=sum((field.M[u][1<<b]&1)<<b for b in range(A))
        used=1<<i
        while row:
            k=row.bit_length()-1
            if k not in piv:
                piv[k]=(row,used)
                break
            prior,which=piv[k]
            row^=prior
            used^=which
        else:
            return piv,used
    return piv,0

@lru_cache(None)
def roots(f,combination):
    q=()
    for j,p in enumerate(polys(f)):
        if combination>>j&1:
            q=field.plus(q,p)
    check(bool(q),"zero polynomial")
    return tuple(field.roots(q))

@lru_cache(None)
def compress(x,seed):
    idx=test(x,seed).fail
    check(idx is not None,"passing seed")
    a,b=divmod(seed,256)
    f=decode_header(x,idx)
    piv,relation=profile(f,a)
    s=len(piv)
    out=header(x,idx)
    if relation:
        pos=roots(f,relation).index(a)
        out+="1"+bits(s,2)+bits(relation^(1<<s),s)+bits(pos,2)
    else:
        out+="0"+bits(a,A)
    out+=field.write_free(b,piv)
    check(len(out)<=S-1,"bit budget")
    return out.ljust(S-1,"0")

def expand(x,code):
    check(len(code)==S-1 and set(code)<={"0","1"},"bad compressed length")
    cursor=0
    def read(n):
        nonlocal cursor
        check(cursor+n<=len(code),"truncated seed")
        z=code[cursor:cursor+n]
        cursor+=n
        return int(z,2) if n else 0
    idx=read(0 if IRREGULAR[x] else 2)
    f=decode_header(x,idx)
    relation=0
    if read(1):
        s=read(2)
        check(s<R*len(f),"invalid dependency")
        relation=(1<<s)|read(s)
        alphas=roots(f,relation)
        k=read(2)
        check(k<len(alphas),"invalid root")
        a=alphas[k]
    else:
        a=read(A)
    piv,actual=profile(f,a)
    check(actual==relation,"wrong profile")
    width=A-len(piv)
    b=field.solve(bits(read(width),width),piv)
    check(not any(v=="1" for v in code[cursor:]),"invalid padding")
    seed=(a<<A)|b
    check(test(x,seed).fail==idx and compress(x,seed)==code,"not in image")
    return seed

def frame(message):
    buf=bits(message,MSG)
    while len(buf)>S:
        seed,tail=int(buf[:S],2),buf[S:]
        x=index(tail)
        outcome=test(x,seed)
        if outcome.accepted():
            return x, "0"+buf[:S]+bits(outcome.label,R)+str(outcome.color)
        buf=compress(x,seed)+tail
    return TERMINAL,"1"+buf+"0"*(R+1)

def undo(x,tag):
    check(len(tag)==RAW and set(tag)<={"0","1"},"tag fields")
    check((tag[0]=="1")==(x==TERMINAL),"flag mismatch")
    buf=tag[1:S+1]+("" if x==TERMINAL else unindex(x))
    while len(buf)<MSG:
        code,tail=buf[:S-1],buf[S-1:]
        buf=bits(expand(index(tail),code),S)+tail
    msg=int(buf,2)
    check(frame(msg)==(x,tag),"invalid frame")
    return msg

def encode(message):
    x,tag=frame(message)
    return WORDS[x]+"".join(c*REP for c in tag)

def candidates(tag,ignore_color=False):
    if tag[0]=="1":
        return (TERMINAL,) if tag[1+S:]=="0"*(R+1) else ()
    seed=int(tag[1:1+S],2)
    return tuple(x for x in BOOK if (v:=test(x,seed)).accepted() and
                 int(tag[1+S:1+S+R],2)==v.label and
                 (ignore_color or int(tag[-1])==v.color))

def majority(w):
    return "1" if w.count("1")>=3 else "0"

MARKERS=tuple(TEMPLATE[p-3:p]+"0"+TEMPLATE[p+1:p+4] for p in SITES)
def observe_window(w,zero):
    one=zero[:3]+"1"+zero[4:]
    if zero in w:
        return 0
    if one in w:
        return 1
    return None

def observe(y):
    known=ones=0
    for j,p in enumerate(SITES):
        b=observe_window(y[p-5:p+6],MARKERS[j])
        if b is not None:
            known|=1<<j
            ones|=b<<j
    return known,ones

def matches(candidates,known,ones):
    return tuple(x for x in candidates if (((x^ones)&known)|(ALL^known)).bit_count()<=2)

def decoder_input(tag,obs):
    possible=candidates(tag)
    if tag[0]=="0":
        possible=matches(possible,*obs)
    check(len(possible)==1,"ambiguous or missing candidate")
    return undo(possible[0],tag)

def within(x,y,limit):
    """Exact banded Levenshtein threshold for off-channel checks."""
    if abs(len(x)-len(y))>limit:
        return False
    prev={j:j for j in range(min(len(y),limit)+1)}
    for i,c in enumerate(x,1):
        cur={}
        for j in range(max(0,i-limit),min(len(y),i+limit)+1):
            cur[j]=min(prev.get(j,limit+1)+1,cur.get(j-1,limit+1)+1,
                       prev.get(j-1,limit+1)+(c!=y[j-1]) if j else i)
        if min(cur.values())>limit:
            return False
        prev=cur
    return prev[len(y)]<=limit

def decode(received,verify_radius=True):
    check(abs(len(received)-NWORD)<=2 and set(received)<={"0","1"},"received format")
    padded=(received+"00")[:NWORD]
    tag="".join(majority(padded[j:j+REP]) for j in range(N,NWORD,REP))
    msg=decoder_input(tag,observe(received))
    if verify_radius:
        check(within(encode(msg),received,2),"outside radius")
    return msg
