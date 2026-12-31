"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
function gcd(a,b){while(b)[a,b]=[b,a%b];return Math.abs(a)}
function mod(a,m){return ((a%m)+m)%m}
function primes(N){let a=new Uint8Array(N+1);a.fill(1);a[0]=a[1]=0;for(let i=2;i*i<=N;i++)if(a[i])for(let j=i*i;j<=N;j+=i)a[j]=0;return [...a.keys()].filter(i=>a[i])}
function poly(roots){let c=[1n];for(let r of roots){let d=Array(c.length+1).fill(0n);for(let j=0;j<c.length;j++){d[j]-=c[j]*BigInt(r);d[j+1]+=c[j]}c=d}return c}
function make(roots,coeff,den,T,nonconstant,fn){const p=poly(roots),s=roots.length;return {roots,coeff,den,T,nonconstant,fn,p,s}}
const defs=[
 make([2],[1],2,1,[true],e=>2n**BigInt(e)/2n),
 make([2,3],[1,1],1,1,[true],e=>2n**BigInt(e)+3n**BigInt(e)),
 make([2,-2,1,-1],[1,1,1,-1],2,2,[true,false],e=>(2n**BigInt(e)+(-2n)**BigInt(e)+1n-(-1n)**BigInt(e))/2n),
 make([2,3,5],[1,-1,1],1,1,[true],e=>2n**BigInt(e)-3n**BigInt(e)+5n**BigInt(e)),
 make([-1,1],[1,1],2,2,[false,false],e=>(1n+(-1n)**BigInt(e))/2n)
];
// Finite deterministic recurrence state including branch. Start at e=1.
function cycle(f,R){
 const s=f.s,m=BigInt(R),M=x=>Number((x%m+m)%m);
 let state=Array.from({length:s},(_,j)=>M(f.fn(j+1))),e=1,seen=new Map(),vals=[];
 while(true){
   const key=e%f.T+":"+state.join(",");
   if(seen.has(key))return {vals,start:seen.get(key),period:e-seen.get(key)};
   seen.set(key,e);vals.push({e,value:state[0],nonconstant:f.nonconstant[e%f.T]});
   let v=0n;for(let j=0;j<s;j++)v-=f.p[j]*BigInt(state[j]);
   state.shift();state.push(M(v));e++;
   assert(e<200000,"finite test state cap")
 }
}
let stateCases=0,stateReplay=0,classes=[0,0,0],jointCases=0;
const mods=[1,2,3,5,6,7,10,11,13,14,15,21,30,35,42,70,105];
function get(c,e){return c.vals[(e<c.start?e:c.start+(e-c.start)%c.period)-1]}
function mark(c,e){return e>=c.start&&get(c,e).nonconstant}
for(const f of defs)for(const R of mods){const c=cycle(f,R);stateCases++;for(let e=1;e<c.start+3*c.period;e++){assert(get(c,e).value===Number((f.fn(e)%BigInt(R)+BigInt(R))%BigInt(R)),"cycle state");stateReplay++}}
for(const R of mods)for(let a=0;a<defs.length;a++)for(let b=0;b<defs.length;b++)for(const coef of [[1,1],[1,-1],[0,1],[-1,0]]){
 const cs=[cycle(defs[a],R),cycle(defs[b],R)];
 for(let y=0;y<R;y++){
 let finite=0,brute=0;
 for(const u of cs[0].vals)for(const v of cs[1].vals)if(gcd(mod(y-coef[0]*u.value-coef[1]*v.value,R),R)===1){
 const good=(coef[0]!==0&&u.e>=cs[0].start&&u.nonconstant)||(coef[1]!==0&&v.e>=cs[1].start&&v.nonconstant);
 finite=Math.max(finite,good?2:1)
 }
 for(let e=1;e<cs[0].start+2*cs[0].period&&brute<2;e++)for(let f=1;f<cs[1].start+2*cs[1].period&&brute<2;f++){
 const u=get(cs[0],e),v=get(cs[1],f);
 if(gcd(mod(y-coef[0]*u.value-coef[1]*v.value,R),R)===1)
 brute=Math.max(brute,(coef[0]!==0&&mark(cs[0],e)||coef[1]!==0&&mark(cs[1],f))?2:1);
 }
 assert(finite===brute,"finite trichotomy");classes[finite]++;jointCases++;
 }
}
// Explicit transient-only and constant-branch-only survivor, and no-survivor.
assert(cycle(defs[0],2).start===2,"transient example");
function one(f,R,y){const c=cycle(f,R);let t=0;for(const u of c.vals)if(gcd(mod(y-u.value,R),R)===1)t=Math.max(t,u.e>=c.start&&u.nonconstant?2:1);return t}
assert(one(defs[0],2,0)===1,"transient-only");
assert(one(defs[2],2,0)===1,"constant-branch-only");
assert(one(defs[2],2,1)===2,"durable");
assert(one(make([2],[1],1,1,[true],e=>2n**BigInt(e)),2,0)===0,"covered");
// General positive integer roots: exact determinant nonzero by generalized
// Vandermonde (strict total positivity), all s offsets in the short window.
// Use exact integer Bareiss determinant and classify irregular primes.
function det(A){A=A.map(r=>r.slice());let d=1n,sign=1n,n=A.length;for(let k=0;k<n-1;k++){let i=k;while(i<n&&A[i][k]===0n)i++;if(i===n)return 0n;if(i!==k){[A[k],A[i]]=[A[i],A[k]];sign=-sign}const z=A[k][k];for(let a=k+1;a<n;a++)for(let b=k+1;b<n;b++)A[a][b]=(A[a][b]*z-A[a][k]*A[k][b])/d;for(let a=k+1;a<n;a++)A[a][k]=0n;d=z}return sign*A[n-1][n-1]}
function combos(n,k,arr=[],out=[]){if(k===0){out.push(arr);return out}for(let i=arr.length?arr.at(-1)+1:1;i<=n-k+1;i++)combos(n,k-1,[...arr,i],out);return out}
const pr=primes(20000);
let determinantTests=0,irregular=0,regular=0,windows=0,fiberChecks=0;
for(const roots of [[2,3],[2,5],[3,5],[2,3,5],[2,3,7]]) {
 const s=roots.length,wmax=Math.floor(20000**(1/(s+2))),dets=[];
 for(const offs of combos(wmax,s)){
 const d=det([0,...offs].map(l=>[...roots.map(r=>BigInt(r)**BigInt(l)),1n]));
 assert(d!==0n,"positive-base generalized Vandermonde");dets.push({w:offs.at(-1),d});determinantTests++;
 }
 for(const q of pr){if(q===2||roots.includes(q))continue;
 let w=Math.floor(q**(1/(s+2)));
 let bad=dets.some(x=>x.w<=w&&x.d%BigInt(q)===0n);
 if(bad){irregular++;continue}regular++;
 for(let start of [1,2,7,13,37,79,151]){
 const counts=new Map();
 for(let e=start;e<=start+w;e++){
 let v=0n;for(let j=0;j<s;j++)v+=BigInt(j%2===0?j+1:-(j+1))*BigInt(roots[j])**BigInt(e);
 const x=Number((v%BigInt(q)+BigInt(q))%BigInt(q));counts.set(x,(counts.get(x)||0)+1);
 }
 for(const n of counts.values()){assert(n<=s,"regular window fiber");fiberChecks++}windows++;
 }
 }
}
console.log(JSON.stringify({stateCases,stateReplay,jointCases,classes,determinantTests,irregular,regular,windows,fiberChecks}));

