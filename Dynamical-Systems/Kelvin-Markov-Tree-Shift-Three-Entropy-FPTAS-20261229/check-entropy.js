// Exact fixed alphabet/arity DP audit; Node.js, no dependencies.
let fixtures=0, words=0, vc=0, buckets=0, maskchecks=0, rounding=0;
const sum=v=>v.reduce((a,b)=>a+b,0n);
function mask(v){let m=0;v.forEach((x,i)=>{if(x>0n)m|=1<<i});return m}
function tuples(arr,d,fn){let a=[];function go(){if(a.length===d){fn(a);return}for(let x of arr){a.push(x);go();a.pop()}}go()}
for(let q of [2,3])for(let Z=0;Z<(1<<(q*q));Z++){
 let M=Array.from({length:q},(_,i)=>Array.from({length:q},(_,j)=>(Z>>(i*q+j))&1));
 if(M.some(r=>!r.some(Boolean))||M[0].some((_,j)=>!M.some(r=>r[j])))continue;
 for(let d of (q===2?[2,3]:[2])){
  let maxN=q===2?(d===2?3:2):2;
  let root=Array(q).fill(1n),cs=new Map(Array.from({length:q},(_,i)=>[1<<i,1n]));
  let rep=Array.from({length:q},(_,a)=>Array.from({length:q},(_,b)=>a===b?1n:0n));
  let pre=s=>M.reduce((v,row,i)=>v|(row.some((x,j)=>x&&(s&(1<<j)))?1<<i:0),0);
  let comb=vs=>M.map(row=>vs.reduce((p,v)=>p*row.reduce((s,m,j)=>s+BigInt(m)*v[j],0n),1n));
  let buck=x=>{if(x===0n)return -1;let k=0,a=3n,b=2n;while(a<=x*b){k++;a*=3n;b*=2n}return k};
  for(let n=1;n<=maxN;n++){
   root=comb(Array(d).fill(root));let nxt=new Map();
   tuples([...cs],d,ar=>{let R=(1<<q)-1,w=1n;for(let [s,c] of ar){R&=pre(s);w*=c}if(R)nxt.set(R,(nxt.get(R)||0n)+w)});cs=nxt;
   let R=new Map();tuples(rep,d,vs=>{let x=comb(vs);if(sum(x)>0n){let k=x.map(buck).join(",");if(!R.has(k))R.set(k,x);buckets++}});rep=[...R.values()];
   const L=d**n, max=q**L, counts=new Map();let P=0n,H=0n,S=0n;
   for(let z=0;z<max;z++){
    let a=z,letters=[];for(let i=0;i<L;i++){letters.push(a%q);a=Math.floor(a/q)}
    function rec(l,h){if(h-l===1)return Array.from({length:q},(_,i)=>i===letters[l]?1n:0n);let k=(h-l)/d;return comb(Array.from({length:d},(_,j)=>rec(l+j*k,l+(j+1)*k)))}
    let x=rec(0,L),h=sum(x);words++;if(h){S++;P+=h;if(h>H)H=h;let m=mask(x);counts.set(m,(counts.get(m)||0n)+1n);vc++;
     let e=(L-1)/(d-1),a=3n**BigInt(e),b=2n**BigInt(e);
     if(!rep.some(y=>mask(y)===m&&y.every((v,i)=>v*a>=x[i]*b)))throw Error("missing rounded vector");rounding++;
    }
   }
   if(sum(root)!==P||[...cs.values()].reduce((a,b)=>a+b,0n)!==S||cs.size!==counts.size)throw Error("count mismatch");
   for(let [m,c]of counts){if(cs.get(m)!==c)throw Error("mask mismatch");maskchecks++}
   let ht=rep.reduce((h,v)=>sum(v)>h?sum(v):h,0n),e=BigInt((L-1)/(d-1));
   if(ht>H||ht*3n**e<H*2n**e)throw Error("hidden mismatch");fixtures++;
  }
 }
}
console.log({fixtures,words,vc,buckets,maskchecks,rounding});
