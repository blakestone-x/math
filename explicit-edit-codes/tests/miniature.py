"""A runnable two-edit toy code, with the paper's shrinking buffer.

The six payloads have a 3-bit index, and we protect *all* pairs of payloads.
Unit index differences use one parity bit. Every other difference gives a
rank-one certificate, encodable in two bits when a 3x3 hash fails. Ninefold
repetition protects the tag. This substitutes small finite gadgets for the
asymptotic catalogue and tag. It is not benchmark evidence for the rate.
"""
from collections import Counter
from itertools import product
from random import Random
from prefix_encoder import PrefixEncoder
from functools import lru_cache

P=PrefixEncoder(2,6,4)
S=9
INIT=11
TAG=14
N=6+9*TAG
IRREGULAR=(3,5,6,7)
def bits(z,k):
    return format(z,f'0{k}b')

def tail_index(u):
    assert 1<=len(u)<=2
    return int('1'+u,2)-2

def payload(i):
    return ''.join(map(str,P.encode_rank(i+2)))

def label(seed,i):
    return ''.join(str((int(seed[a:a+3],2)&i).bit_count()%2) for a in (0,3,6))

def color(i):
    return str(i.bit_count()%2)

def failure(seed,i):
    for z in IRREGULAR:
        if (i^z)<6 and label(seed,z)=='000':
            return z
    return None

def pack(seed,z):
    # A rank-one equation eliminates the most significant live column per row.
    j=3-z.bit_length()
    return bits(IRREGULAR.index(z),2)+''.join(a for m,a in enumerate(seed) if m%3!=j)

def unpack(code,i):
    z=IRREGULAR[int(code[:2],2)]
    j=3-z.bit_length()
    seed=''
    for l in (2,4,6):
        row=code[l:l+2]
        line=row[:j]+'0'+row[j:]
        v=str((int(line,2)&z).bit_count()%2)
        seed+=row[:j]+v+row[j:]
    if failure(seed,i)!=z:
        raise ValueError("noncanonical certificate")
    return seed

@lru_cache(maxsize=None)
def encode(message):
    if not 0<=message<2**INIT:
        raise ValueError("bad message")
    buf=bits(message,INIT)
    while len(buf)>S:
        seed,u=buf[:S],buf[S:]
        i=tail_index(u)
        z=failure(seed,i)
        if z is None:
            x=payload(i)
            tag='0'+seed+label(seed,i)+color(i)
            break
        buf=pack(seed,z)+u
    else:
        x='0'*6
        tag='1'+buf+'0000'
    return x+''.join(b*9 for b in tag),INIT-len(buf),tag

def within_two(a,b):
    # Ukkonen band. Check a global Levenshtein alignment with cost <= 2.
    if abs(len(a)-len(b))>2:
        return False
    prev={j:j for j in range(3)}
    for i,ca in enumerate(a,1):
        row={}
        for j in range(max(0,i-2),min(i+2,len(b))+1):
            row[j]=min(prev.get(j,4)+1,row.get(j-1,4)+1,
                       prev.get(j-1,4)+(ca!=b[j-1]) if j else i)
        prev=row
    return prev[len(b)]<=2

def decode(received,check_distance=True):
    if abs(len(received)-N)>2 or any(c not in "01" for c in received):
        raise ValueError("invalid received word")
    # Trim or pad on the right. This costs <=2 additional edits. Each
    # original ninefold block thus has <=4 edits in the aligned interval.
    y=(received+'00')[:N]
    tag=''.join(str(int(y[a:a+9].count('1')>=5)) for a in range(6,N,9))
    seed=tag[1:10]
    if tag[0]=='1':
        buf=seed
    else:
        possible=[i for i in range(6) if label(seed,i)+color(i)==tag[10:]
                  and failure(seed,i) is None]
        if len(possible)!=1:
            raise ValueError("not a valid label")
        buf=seed+bin(possible[0]+2)[3:]
    while len(buf)<INIT:
        a,u=buf[:S-1],buf[S-1:]
        buf=unpack(a,tail_index(u))+u
    message=int(buf,2)
    if check_distance and not within_two(encode(message)[0],received):
        raise ValueError("no word in the decoding radius")
    return message

def edit(x,op,rng):
    j=rng.randrange(len(x)+(op=='I'))
    if op=='I': return x[:j]+str(rng.randrange(2))+x[j:]
    if op=='D': return x[:j]+x[j+1:]
    return x[:j]+str(1-int(x[j]))+x[j+1:]

if __name__=='__main__':
    rng=Random(611252)
    tags=set()
    hist=Counter()
    channels=Counter()
    for message in range(1<<INIT):
        word,count,tag=encode(message)
        assert tag not in tags and len(word)==N
        tags.add(tag)
        hist[count]+=1
        assert decode(word)==message
        for a,b in product('IDS',repeat=2):
            sample=edit(edit(word,a,rng),b,rng)
            # All corruptions are in the radius by construction. For a
            # reproducible subset, also run the slower banded distance check.
            assert decode(sample,check_distance=(message%19==0))==message
            channels[a+b]+=1
    print("messages",len(tags),"word bits",N,"message bits",INIT)
    print("compression steps",dict(sorted(hist.items())))
    print("two-edit checks",dict(sorted(channels.items())))
    print("all raw tags unique, hence distinct words have distance >= 9 by trimming")
    print("All miniature checks passed.")

