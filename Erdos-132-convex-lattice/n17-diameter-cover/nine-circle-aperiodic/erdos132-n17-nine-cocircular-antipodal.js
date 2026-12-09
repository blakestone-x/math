// Node.js >= 16. Exact antipodal-transversal audit for a regular eighteen-gon.
// All BigInt polynomials are reduced modulo Phi_{2h}.

const Z=0n,O=1n;
const reduce=(a)=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
const psub=(a,b)=>reduce(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??Z)-(b[i]??Z)));
const padd=(a,b)=>reduce(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??Z)+(b[i]??Z)));
const pmul=(a,b)=>{let c=Array(a.length+b.length-1).fill(Z); for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return reduce(c);};
const pq=(a,b,quot=false)=>{let c=[...a],q=Array(Math.max(1,c.length-b.length+1)).fill(Z);while(c.length>=b.length&&c.some(Boolean)){let i=c.length-b.length,s=c.at(-1);q[i]=s;for(let j=0;j<b.length;j++)c[i+j]-=s*b[j];reduce(c);} if(quot&&c.some(Boolean)) throw Error("remainder"); return quot?reduce(q):c;};
const cyclo=(n)=>{let a=Array(n+1).fill(Z);a[n]=O;a[0]=-O;for(let d=1;d<n;d++)if(n%d==0)a=pq(a,cyclo(d),true);return a;};
const is0=(a)=>a.length==1&&!a[0], eq=(a,b)=>is0(psub(a,b));

function assert(t,s){if(!t)throw Error(s);}
function popcount(m){let c=0;for(;m;m&=m-1)c++;return c;}

function nineCandidates(h,a) {
 const N=2*h, C=cyclo(N), rem=p=>pq(p,C), mul=(x,y)=>rem(pmul(x,y));
 function x(i){i=(i%N+N)%N;let v=Array(i+1).fill(Z);v[i]=O;return rem(v);}
 const cx=i=>padd(x(i),x(-i));
 const old=Array.from({length:(h>>1)-1},(_,i)=>psub([2n],cx(2*i+2)));
 const q=8-old.length,S=[],tested=[];
 for(let i=0;i<h;i++){
  let L=cx(2*i-a),k=S.findIndex(s=>eq(s.L,L));
  if(k<0)S.push({L,mask:1<<i});else S[k].mask|=1<<i;
 }
 const pass=[];
 let count=0,withAtLeastNine=0;
 for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++)for(let u of old)for(let v of old){
  if(eq(u,v))continue;
  count++;
  const B=psub(S[i].L,S[j].L), A=psub(v,u);
  if(eq(A,B)||is0(padd(A,B))) continue;
  const B2=mul(B,B), A2=mul(A,A), AB=mul(A,B), provided=old.map(w=>mul(B2,w));
  let oldBits=0, novel=[];
  for(const {L,mask} of S){
   const f=psub(padd(B2,A2),mul(AB,L));
   if(provided.some(w=>eq(w,f)))oldBits|=mask;else novel.push({mask,f});
  }
  if(popcount(oldBits)+novel.map(p=>popcount(p.mask)).sort((a,b)=>b-a).slice(0,q).reduce((a,b)=>a+b,0)<9)continue;
  withAtLeastNine++;
  if(tested.some(([A0,B0])=>eq(mul(A,B0),mul(A0,B))))continue;
  tested.push([A,B]);
  const acceptable=[];
  for(let m=0;m<(1<<9);m++){
   const mask=m|((((1<<9)-1)^m)<<9);
   if(novel.every(n=>(mask&n.mask)===0))acceptable.push(mask);
  }
  if(acceptable.length)pass.push({A,B,B2,novel,acceptable});
 }
 return {columns:S.length,count,withAtLeastNine,slopes:tested.length,passing:pass.length};
}

for(let a=0;a<2;a++){
 const R=nineCandidates(18,a);
 assert(R.passing===0&&R.count===[2520,2016][a],"R18 residue or coverage mismatch");
 console.log(JSON.stringify({a,...R}));
}
