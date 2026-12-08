#!/usr/bin/env python3
"""Verify an exact conditional optimum in J(32,15). Requires Python >=3.10 and Node.js.
Usage: python3 verify_551_core.py [seven-source-checkpoints-directory]
No packages, network, or solver required. Optional argument verifies provenance.
Raw inputs: https://github.com/AppleLamps/codeword-research/tree/755b0e740e0ad8ada5997c80ab3225344c732f9c/results/a32.12.15-646-checkpoints
"""
import json, hashlib, sys, subprocess
from pathlib import Path
from math import comb
from time import perf_counter
started=perf_counter()
C=[int(w,16) for w in """
0098ff66 0358a6fc 036495f3 03ce5665 03cea99a 03f29a95 055e6cc9 05c863af 05fd8e44 0634f6c5 
069e3553 069ecaac 06a2f9a3 0952f653 096ec55c 09974ee2 09c4f935 09f835c5 09f8ca3a 0a31bdb4 
0a386c5f 0a92afc9 0aae6339 0aae9cc6 0c3e5995 0c3ea66a 0c9465fc 0ca856f3 0f543c66 0f54c399 
0f680f69 0f68f096 1110bbbb 112c774b 1186b4dd 118f9a36 11ba782d 11ba87d2 1246ed47 127a21b7 
127ade48 12d01dde 12d95aa3 12ec2ed1 147c147d 147ceb82 14eae4e4 1716718e 17168e71 1745a03f 
17807ee8 17bcb218 184cbde8 18708ee7 18da4d71 18dab28e 18efc603 1b1a14eb 1b1aeb14 1b2627e4 
1b26d81b 1b8c1b8d 1b8ce472 1d20edd1 1d8a2e47 1db61d48 1e7644d2 1ed5a6a0 1ee04bb4 1ee0b44b 
211cd1ed 21293cf9 2173c3a3 218ade8b 21b6127b 21b6ed84 222565af 224a78ee 2276b41e 228fcf50 
22dc7788 22dc8877 22e0bb78 244cb2db 24707e2b 24b5399a 24d39356 24e6714d 24e68eb2 271a1bd8 
271ae427 272628d7 278c14be 27b0d84e 2840d7be 287c1b4e 287ce4b1 28d62727 28d6d8d8 2b2a4db2 
2b2ab24d 2b8071db 2bbc42d4 2bd3390c 2d104b77 2d19f30a 2d436539 2dba88e1 2de95950 2e46e274 
2e835a3a 2ed012ed 2ed0ed12 2eec21e2 303e56a6 303ea959 30946acf 30a8a63f 3354ccaa 353d1b21 
3552069f 3552f960 356e3590 35c409f9 35f8c509 3604af9c 36389c93 36925f05 36a742e1 36ae6c0a 
395e9c05 396250f5 3962af0a 39c86c9c 39c89363 39f4a06c 3a08caf9 3a3d2712 3aa2f690 3c3233c3 
3c32cc3c 3c5d48e4 3c980faa 3c98f055 3ca43ca5 3ca4c35a 3f585630 3f649ac0 3fa14417 412fca69 
4175a35a 41d641d7 41d6be28 41ea72d8 41ea8d27 4216e7b2 4223fa56 422ad4bd 42455f6a 442ce177 
4486dd1e 44baee11 47ec4712 481cb71d 48207bed 488ab87b 48b6748b 48b68b74 4b4a1e1e 4b4ae1e1 
4b762d11 4bdc1178 4be02277 4be0dd88 4d1f0565 4d4c2bd4 4d4cd42b 4d7018db 4d70e724 4dda24b2 
4de6e842 4e1a7d28 4e1a82d7 4e264e27 4e26b1d8 4e8c724e 5062c9fa 50a771b4 50c8f593 50f43963 
50f4c69c 53017d1d 530853f6 533460f9 53349f06 539e5c90 550e99c3 55325533 5598695a 559896a5 
55a45a55 55a4a5aa 56374b18 5651e1d4 56cec059 56f20ca9 56fb2242 5902fca6 593e3056 59514b8e 
59940c3f 5994f3c0 59a83f30 59a8c0cf 5a5455a5 5a5d844e 5a6866aa 5a689955 5ac2a53c 5c52606f 
5c6e5360 5cc46f09 5cc490f6 5cf85c06 5f04c96c 5f92c60a 5fc17122 60526f5c 606e5c53 60c49fc5 
60f8acca 6304c65f 630de8b4 63380aaf 6338f550 635718e1 639236c6 6392c939 63ae05c9 6502f395 
653ec09a 6551b44d 659d2217 66545a96 66689666 66c255f0 66c2aa0f 66fe9900 690e690f 690e96f0 
69986669 69989996 69a45566 69a4aa99 6ace3095 6af2039a 6c5e0a39 6c623936 6c62c6c9 6cc8055f 
6cc8faa0 6cf43650 6f085cc5 6f349035 6fa260ac 714c24e7 714cdb18 7170e817 71da2b81 71e6188e 
721a721b 7285ac69 72b04e72 72b0b18d 741c47d1 742074de 748a48b7 748ab748 74b68447 774a112d 
77e02d44 7810dd4b 782c11bb 782cee44 78862dd2 78bae122 7b467448 7bd084d1 7bec4821 7d8506cc 
7dea8214 7e16e881 7e2a2471 8116e87e 811f369a 81bc2be8 81bcd417 827c7272 827c8d8d 82d64e1b 
82d6b1e4 82ea7d14 82ea82eb 847ab847 84d07bd1 84ecb721 87436a9c 8786d2d2 87ba1e22 881959fa 
884aee2d 887622dd 8876dd22 88b3f305 88dc1eb4 88dce14b 88e02dbb 8b1cb8d1 8b208bde 8b295a35 
8bb684b8 8be53390 8d1a72e4 8d1a8d1b 8d2641eb 8d26be14 8d75093c 8d8c7d82 8d8c827d 8db04e8d 
8db0b172 8e70e8e8 8eb550a6 8edad481 8ee61871 8eefa00c 90346f35 909eaca3 90a29fac 90abd8d1 
935e0ac6 9362c636 93f4c950 95583f0c 9558c0f3 959de124 95c78718 95ce306a 95f20365 960e960f 
96986696 96989969 96a45599 96a4aa66 9954a596 99686966 99689699 99c2550f 99c2aaf0 9a0b2d8e 
9a371e81 9a3ec065 9a94fc0c 9aa830fc 9c923639 9c92c9c6 9cae0536 9f52905c 9fc460c5 a038fa9c 
a06b2bd2 a092c6f5 a301be2e a36eac60 a3f8a306 a554555a a554aaa5 a5686655 a56899aa a602fc59 
a63e30a9 a6a11ed4 a958303f a958cfc0 a9a1d2e8 a9cec0a6 a9f20c56 aa0e66c3 aa0e993c aa3255cc 
aa32aa33 aa9869a5 aa98965a aaa4a555 ac08acf6 ac9ea390 aca2909f af62c905 afc80a93 b18c72b1 
b18c8d4e b1b041be b1b0be41 b24cd4d4 b2da244d b44a1ee1 b44ae11e b476d211 b4b36550 b71c481d 
b7207b12 b72084ed b78ab884 b8467b84 b846847b b87a488b b8d074e2 b8d08b1d b8ecb812 bb102d78 
bb86221e bbba1111 bd1618b2 bd2ad442 bd80e82b be404e4e beb9ca00 bed64128 c05856cf c0649a3f 
c0ce59a9 c0cea656 c0f26aa6 c0f29559 c332333c c332ccc3 c36174e4 c398f0aa c3a43c5a c501727b 
c53406f6 c534f909 c55b822e c5ab288b c5cd14d1 c6572478 c6c86c63 c6f4a093 c9386393 c9389c6c 
c9ae930a ca6eca90 ca972847 caf83a09 cc5433aa cc54cc55 ccc23ccc cf026556 cf029aa9 cf946a30 
cfa1114d cfa8a6c0 d1461d74 d146e28b d17ad184 d1ec211d d210b477 d22c7887 d22c8778 d28644ee 
d286bb11 d2e9a9a0 d4167e42 d41681bd d42a4d4d d42ab2b2 d4790a95 d4808edb d4bc422b d740d741 
d81a1b27 d81ae4d8 d8b0274e d8df3500 db4cb224 db70812b db899c03 dd4a7811 dddc8888 dde04478 
de1cd112 de201de2 de20e21d de4f00a3 e119a963 e14a7722 e14a88dd e176442d e1dc7844 e1e04b4b 
e21c21de e21cde21 e28a2eb8 e2b6e248 e2e5cc06 e426271b e426d8e4 e4495c3c e48ce48d e4b0287d 
e4b0d782 e74c42e8 e7708e18 e8167171 e8168e8e e82abd81 e8807e17 e8bc4d18 e8d3a0a9 eb40278d 
eb40d872 ed461247 ed7a2148 ed83cc90 edd01d21 ee1044bb ee2c884b ee86b422 f0543c99 f054c366 
f068f069 f0917b28 f0fe00f0 f3026a65 f35122b2 f3946503 f3a8560c f5386ca0 f6520953 f6c40635 
f9083aca f908c535 f93409c5 f9674112 f9a206a3 fa62a0c6 fac86350 fc0b11d4 fc372224 fc58a603 
ff980066
""".split()]
def valid(ws):
 return (len(set(ws))==len(ws) and all(x.bit_length()<=32 and x.bit_count()==15 for x in ws)
         and all((x^y).bit_count()>=12 for i,x in enumerate(ws) for y in ws[:i]))
def digest(ws):
 return hashlib.sha256(''.join(f'{x:08x}\n' for x in sorted(ws)).encode()).hexdigest()
assert len(C)==551 and valid(C)
files=["a32.12.15.646.C83_2g16_c0_35.hex","ab_k3_s1001_646.hex","k2_seed1_646.hex","k2_seed2_646.hex","k2_seed3_646.hex","k2_seed4_646.hex","k2_seed5_646.hex"]
if len(sys.argv)>1:
 codes=[]
 for name in files:
  code=[int(w,16) for w in (Path(sys.argv[1])/name).read_text().split()]
  assert len(code)==646 and valid(code)
  codes.append(set(code))
 assert set.intersection(*codes)==set(C)
 print("Seven size-646 completions verified.")
# Enumerate each possible high half; group all possible low halves by weight.
# Filtering by increasing high distance only changes visit order. Low halves
# omitted from the result have failed at least one exact Hamming-distance check.
js=r"""
function allExtensions(C,K=0){
 const pc=new Uint8Array(65536),levels=Array.from({length:17},()=>[]);
 for(let i=0;i<65536;i++){pc[i]=i?pc[i>>1]+(i&1):0;levels[pc[i]].push(i)}
 const RR=levels.map(x=>Uint16Array.from(x)),tmp=new Uint16Array(12870),bins=Array.from({length:17},()=>new Uint16Array(C.length)),len=new Uint16Array(17);
 const lo=Uint16Array.from(C,x=>x&65535),hi=Uint16Array.from(C,x=>x>>>16),res=[];
 const cnt=new Uint8Array(12870);for(let a=0;a<65536;a++){
  let w=15-pc[a];if(w<0)continue;
  len.fill(0);for(let i=0;i<C.length;i++){let d=pc[a^hi[i]];bins[d][len[d]++]=lo[i]}
  let n=RR[w].length;tmp.set(RR[w]);cnt.fill(0,0,n);
  for(let d=0;d<12&&n>0;d++)for(let j=0;j<len[d]&&n>0;j++){
   let e=bins[d][j],p=0;
   for(let i=0;i<n;i++){let b=tmp[i];let h=cnt[i]+(pc[e^b]+d<12);if(h<=K){cnt[p]=h;tmp[p++]=b}}
   n=p;
  }
  for(let i=0;i<n;i++)res.push(a*65536+tmp[i]);
 }
 return res;
}

console.log(JSON.stringify(allExtensions(JSON.parse(require('fs').readFileSync(0,'utf8')),2)));
"""
possible=json.loads(subprocess.check_output(['node','-e',js],input=json.dumps(C).encode()))
groups=[[] for _ in C]; pairs={}; cand=[]; core_set=set(C)
assert len(possible)==2696
for w in possible:
 if w in core_set:continue
 blockers=[i for i,c in enumerate(C) if (w^c).bit_count()<12]
 if not blockers:cand.append(w)
 elif len(blockers)==1:groups[blockers[0]].append(w)
 elif len(blockers)==2:pairs.setdefault(tuple(blockers),[]).append(w)
 else:raise AssertionError("Unexpected survivor")
print('ambient',comb(32,15),'core',len(C),digest(C),'extensions',len(cand),digest(cand))
assert len(cand)==len(set(cand))==224 and not set(cand)&set(C)
assert all(w.bit_count()==15 and all((w^c).bit_count()>=12 for c in C) for w in cand)
from functools import lru_cache
N=len(cand);adj=[0]*N
for i in range(N):
 for j in range(i):
  if (cand[i]^cand[j]).bit_count()<12:adj[i]|=1<<j;adj[j]|=1<<i
def ids(S):
 while S:
  e=S&-S;S-=e;yield e.bit_length()-1
@lru_cache(None)
def mis(S):
 if not S:return 0
 # include degree zero/one; decompose after easy cases
 best=-1;k=-1
 for i in ids(S):
  d=(adj[i]&S).bit_count()
  if d<=1:return 1+mis(S&~((1<<i)|adj[i]))
  if d>best:best=d;k=i
 # dominance: if closed N(i) subset closed N(j), may exclude j
 for i in ids(S):
  ni=(adj[i]|(1<<i))&S
  for j in ids(adj[i]&S):
   if ni&~(adj[j]|(1<<j))==0:return mis(S&~(1<<j))
 reach=0;front=S&-S
 while front:
  reach|=front;nei=0
  for i in ids(front):nei|=adj[i]
  front=nei&S&~reach
 if reach!=S:return mis(reach)+mis(S^reach)
 return max(mis(S&~(1<<k)),1+mis(S&~((1<<k)|adj[k])))

assert sum(x.bit_count() for x in adj)//2==573
v=mis((1<<N)-1)
assert v==95
print('edges 573; independence number',v,'maximum size with core',len(C)+v)
# With one core word deleted, any code reaching 647 must pick 97 words
# outside the original core. At least two of these must be new one-blockers,
# since at most 95 old zero-blockers can coexist. For each such compatible
# subset, compute the largest possible complement from the old pool exactly.
from itertools import combinations
checked=0
for group in groups:
 for size in range(2,len(group)+1):
  for subset in combinations(group,size):
   if any((x^y).bit_count()<12 for x,y in combinations(subset,2)):continue
   available=sum(1<<i for i,x in enumerate(cand) if all((x^y).bit_count()>=12 for y in subset))
   assert size+mis(available)<=96
   checked+=1
print('one-blocker words:',sum(map(len,groups)),'compatible subsets of size >=2:',checked)
print('maximum size retaining at least 550 of 551 core words: 646')
# Delete two core words. An improvement now needs 98 exterior words, at
# least three with blockers. Enumerate all choices of this latter part.
N=len(cand);checked=uncert=maxextra=0
allnew=list(dict.fromkeys(x for g in [*groups,*pairs.values()] for x in g))
F=(1<<N)-1
allow={y:sum(1<<i for i,x in enumerate(cand) if (x^y).bit_count()>=12) for y in allnew}
@lru_cache(None)
def cmask(U):
 # greedy clique cover; every returned group consists of pairwise neighbors
 S=U;c=0
 while S:
  c+=1;i=min(ids(S),key=lambda i:(adj[i]&S).bit_count())
  S^=1<<i;P=adj[i]&S
  while P:
   i=max(ids(P),key=lambda i:(P&adj[i]).bit_count());S^=1<<i;P&=adj[i]
 return c
for (i,a),(j,b) in combinations(enumerate(groups),2):
 g=tuple(a+b+pairs.get((i,j),[]))
 if len(g)<3:continue
 maxextra=max(maxextra,len(g))
 for n in range(3,len(g)+1):
  for s in combinations(g,n):
   if any((x^y).bit_count()<12 for x,y in combinations(s,2)):continue
   avail=F
   for y in s:avail&=allow[y]
   checked+=1
   if cmask(avail)+n>=98:
    uncert+=1
    assert n+mis(avail)<=97
print('checks',checked,'not resolved by cover',uncert,'maxextra',maxextra,flush=True)
assert checked==28371 and uncert==12836 and maxextra==10
assert sum(map(len,pairs.values()))==1647
print('two-blocker words',sum(map(len,pairs.values())))
print('maximum size retaining at least 549 of 551 core words: 646')
print('elapsed seconds:',round(perf_counter()-started,2))
