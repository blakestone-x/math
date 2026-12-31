
function perms(n){let a=[];function rec(p,left){if(!left.length)a.push(p);else for(let i=0;i<left.length;i++)rec([...p,left[i]],[...left.slice(0,i),...left.slice(i+1)])}rec([],Array.from({length:n},(_,i)=>i));return a}
function canonicalPat(a){let d=new Map(),i=1;return a.map(x=>x===0?0:d.has(x)?d.get(x):(d.set(x,i),i++)).join(',')}
function patt(n){let a=[];function rec(v,m){if(v.length===n){a.push(v);return}for(let i=0;i<=m+1;i++)rec([...v,i],Math.max(m,i))}rec([],0);return a}
function calc(n,p){
 const G=perms(n),N=G.length,key=x=>x.join(','),idx=new Map(G.map((g,i)=>[key(g),i])),id=0;
 const mul=G.map(a=>G.map(b=>idx.get(key(b.map(v=>a[v]))))),inv=G.map((g,i)=>mul[i].indexOf(id));
 function ppow(x){while(x%p===0)x/=p;return x===1}
 const order=G.map((g,i)=>{let q=id,k=0;do{q=mul[q][i];k++}while(q!==id);return k});
 const pgens=order.map((v,i)=>ppow(v)?i:-1).filter(i=>i>=0);
 function close(h,g){const gens=[...h,g],S=new Set([0]),a=[0];for(let j=0;j<a.length;j++)for(const s of gens){let x=mul[a[j]][s];if(!S.has(x)){S.add(x);a.push(x)}}return [...S].sort((a,b)=>a-b)}
 const subs=[[0]],seen=new Set(['0']);for(let i=0;i<subs.length;i++)for(const g of pgens){if(subs[i].includes(g))continue;const h=close(subs[i],g);if(!ppow(h.length))continue;const k=key(h);if(!seen.has(k)){seen.add(k);subs.push(h)}}
 const conj=(h,g)=>h.map(s=>mul[mul[g][s]][inv[g]]).sort((a,b)=>a-b);
 const done=new Set(),Pr=[];for(const h of subs){const k=key(h);if(done.has(k))continue;Pr.push(h);for(let g=0;g<N;g++)done.add(key(conj(h,g)))}
 const patterns=patt(n),pcan=new Map(),orbitP=[];for(const a of patterns){const z=canonicalPat(a);if(pcan.has(z))continue;const i=orbitP.length;orbitP.push(a);for(const g of G)pcan.set(canonicalPat(g.map(j=>a[j])),i)}
 let factors=[];
 for(const h of Pr){
  const hk=key(h),normal=G.map((g,i)=>key(conj(h,i))===hk?i:-1).filter(i=>i>=0);
  const w=[],wi=Array(n).fill(-1);for(let i=0;i<n;i++)if(wi[i]<0){const orb=[...new Set(h.map(g=>G[g][i]))];const j=w.length;w.push(orb);for(const a of orb)wi[a]=j}
  const transform=(mask,g)=>{let z=0;for(let j=0;j<w.length;j++)if(mask>>j&1)z|=1<<wi[G[g][w[j][0]]];return z};
  let used=new Set();
  for(let K=0;K<(1<<w.length);K++){
   if(used.has(K))continue;for(const g of normal)used.add(transform(K,g));
   let stab=normal.filter(g=>{for(let j=0;j<w.length;j++)if((K>>j&1)&&wi[G[g][w[j][0]]]!==j)return false;return true}).length/h.length;
   if(stab%p===0)continue;
   let F=new Set();for(const a of patterns){let ok=true;for(let j=0;j<w.length;j++){let val=a[w[j][0]];if(w[j].some(i=>a[i]!==val)||(!(K>>j&1)&&val!==0)){ok=false;break}}if(ok)F.add(pcan.get(canonicalPat(a)))}
   let fam=[...F].sort((a,b)=>a-b);factors.push({pOrder:h.length,K,w,stab,fam,mask:fam.reduce((acc,j)=>acc|(1n<<BigInt(j)),0n)})
  }
 }
 let unique=new Set(factors.map(f=>f.fam.join(',')));if(unique.size!==factors.length)throw Error('collision n'+n+'p'+p);
 const m=factors.length;let lt=0;for(let i=0;i<m;i++)for(let j=0;j<m;j++)if(i!==j&&(factors[i].mask&factors[j].mask)===factors[i].mask)lt++;
 // count downsets recursively with closure; pick vertex in available residual, count solutions excluding it (remove upset) or including it (remove downset)
 const counts=factors.map(f=>{const k=[];for(let j=0;j<f.w.length;j++)if(f.K>>j&1){let a=0,x=f.w[j].length;while(x>1){if(x%p)throw Error('non-p-power orbit');x/=p;a++}k[a]=(k[a]??0)+1}return Array.from(k,x=>x??0)});let checks=0;function dominates(a,b){let u=0,v=0,pow=1;for(let i=0;i<Math.max(a.length,b.length);i++,pow*=p){u+=(a[i]??0)*pow;v+=(b[i]??0)*pow;if(u<v)return false}return true}for(let i=0;i<m;i++)for(let j=0;j<m;j++){const inc=(factors[i].mask&factors[j].mask)===factors[j].mask;if(inc!==dominates(counts[i],counts[j]))throw Error('dominance mismatch '+n+'p'+p);checks++}let all=[];function gen(v,pow,remain){if(pow>n){while(v.length&&v[v.length-1]===0)v.pop();all.push(v.join(','));return}for(let a=0;a*pow<=remain;a++)gen([...v,a],pow*p,remain-a*pow)}gen([],1,n);if(new Set(counts.map(a=>a.join(','))).size!==m||all.length!==m||all.some(k=>!counts.some(c=>c.join(',')===k)))throw Error('p-ary vector census mismatch'); let idealCount=null;if(m<=80){const down=factors.map((f,i)=>factors.reduce((r,g,j)=>(g.mask&f.mask)===g.mask?r|(1n<<BigInt(j)):r,0n)),up=factors.map((f,i)=>factors.reduce((r,g,j)=>(g.mask&f.mask)===f.mask?r|(1n<<BigInt(j)):r,0n));let memo=new Map();function count(mask){if(!mask)return 1n;if(memo.has(mask))return memo.get(mask);let idx=down.findIndex((_,i)=>(mask>>BigInt(i)&1n)!==0n);let v=count(mask&~down[idx])+count(mask&~up[idx]);memo.set(mask,v);return v}idealCount=count((1n<<BigInt(m))-1n).toString()}
 return {n,p,subgroups:subs.length,conjugacy:Pr.length,patterns:patterns.length,patternOrbits:orbitP.length,primes:m,strictComparabilities:lt,idealCount,dominanceChecks:checks,primeOrders:factors.reduce((o,f)=>(o[f.pOrder]=(o[f.pOrder]??0)+1,o),{})}
}

const expected=[
  {
    "n": 1,
    "p": 2,
    "subgroups": 1,
    "conjugacy": 1,
    "patterns": 2,
    "patternOrbits": 2,
    "primes": 2,
    "strictComparabilities": 1,
    "idealCount": "3",
    "dominanceChecks": 4,
    "primeOrders": {
      "1": 2
    }
  },
  {
    "n": 1,
    "p": 3,
    "subgroups": 1,
    "conjugacy": 1,
    "patterns": 2,
    "patternOrbits": 2,
    "primes": 2,
    "strictComparabilities": 1,
    "idealCount": "3",
    "dominanceChecks": 4,
    "primeOrders": {
      "1": 2
    }
  },
  {
    "n": 1,
    "p": 5,
    "subgroups": 1,
    "conjugacy": 1,
    "patterns": 2,
    "patternOrbits": 2,
    "primes": 2,
    "strictComparabilities": 1,
    "idealCount": "3",
    "dominanceChecks": 4,
    "primeOrders": {
      "1": 2
    }
  },
  {
    "n": 2,
    "p": 2,
    "subgroups": 2,
    "conjugacy": 2,
    "patterns": 5,
    "patternOrbits": 4,
    "primes": 4,
    "strictComparabilities": 5,
    "idealCount": "6",
    "dominanceChecks": 16,
    "primeOrders": {
      "1": 2,
      "2": 2
    }
  },
  {
    "n": 2,
    "p": 3,
    "subgroups": 1,
    "conjugacy": 1,
    "patterns": 5,
    "patternOrbits": 4,
    "primes": 3,
    "strictComparabilities": 3,
    "idealCount": "4",
    "dominanceChecks": 9,
    "primeOrders": {
      "1": 3
    }
  },
  {
    "n": 2,
    "p": 5,
    "subgroups": 1,
    "conjugacy": 1,
    "patterns": 5,
    "patternOrbits": 4,
    "primes": 3,
    "strictComparabilities": 3,
    "idealCount": "4",
    "dominanceChecks": 9,
    "primeOrders": {
      "1": 3
    }
  },
  {
    "n": 3,
    "p": 2,
    "subgroups": 4,
    "conjugacy": 2,
    "patterns": 15,
    "patternOrbits": 7,
    "primes": 6,
    "strictComparabilities": 13,
    "idealCount": "9",
    "dominanceChecks": 36,
    "primeOrders": {
      "1": 2,
      "2": 4
    }
  },
  {
    "n": 3,
    "p": 3,
    "subgroups": 2,
    "conjugacy": 2,
    "patterns": 15,
    "patternOrbits": 7,
    "primes": 5,
    "strictComparabilities": 8,
    "idealCount": "8",
    "dominanceChecks": 25,
    "primeOrders": {
      "1": 3,
      "3": 2
    }
  },
  {
    "n": 3,
    "p": 5,
    "subgroups": 1,
    "conjugacy": 1,
    "patterns": 15,
    "patternOrbits": 7,
    "primes": 4,
    "strictComparabilities": 6,
    "idealCount": "5",
    "dominanceChecks": 16,
    "primeOrders": {
      "1": 4
    }
  },
  {
    "n": 4,
    "p": 2,
    "subgroups": 20,
    "conjugacy": 7,
    "patterns": 52,
    "patternOrbits": 12,
    "primes": 10,
    "strictComparabilities": 33,
    "idealCount": "26",
    "dominanceChecks": 100,
    "primeOrders": {
      "1": 2,
      "2": 4,
      "4": 2,
      "8": 2
    }
  },
  {
    "n": 4,
    "p": 3,
    "subgroups": 5,
    "conjugacy": 2,
    "patterns": 52,
    "patternOrbits": 12,
    "primes": 7,
    "strictComparabilities": 17,
    "idealCount": "12",
    "dominanceChecks": 49,
    "primeOrders": {
      "1": 3,
      "3": 4
    }
  },
  {
    "n": 4,
    "p": 5,
    "subgroups": 1,
    "conjugacy": 1,
    "patterns": 52,
    "patternOrbits": 12,
    "primes": 5,
    "strictComparabilities": 10,
    "idealCount": "6",
    "dominanceChecks": 25,
    "primeOrders": {
      "1": 5
    }
  },
  {
    "n": 5,
    "p": 2,
    "subgroups": 76,
    "conjugacy": 7,
    "patterns": 203,
    "patternOrbits": 19,
    "primes": 14,
    "strictComparabilities": 67,
    "idealCount": "49",
    "dominanceChecks": 196,
    "primeOrders": {
      "1": 2,
      "2": 4,
      "4": 4,
      "8": 4
    }
  },
  {
    "n": 5,
    "p": 3,
    "subgroups": 11,
    "conjugacy": 2,
    "patterns": 203,
    "patternOrbits": 19,
    "primes": 9,
    "strictComparabilities": 30,
    "idealCount": "16",
    "dominanceChecks": 81,
    "primeOrders": {
      "1": 3,
      "3": 6
    }
  },
  {
    "n": 5,
    "p": 5,
    "subgroups": 7,
    "conjugacy": 2,
    "patterns": 203,
    "patternOrbits": 19,
    "primes": 7,
    "strictComparabilities": 17,
    "idealCount": "12",
    "dominanceChecks": 49,
    "primeOrders": {
      "1": 5,
      "5": 2
    }
  }
];
const actual=[];for(let n=1;n<=5;n++)for(const p of [2,3,5])actual.push(calc(n,p));if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error('expected census mismatch');console.log(JSON.stringify(actual,null,2));console.log('PASS all 15 S_n characteristic cases, '+actual.reduce((s,r)=>s+r.dominanceChecks,0)+' exact pair dominance comparisons');

