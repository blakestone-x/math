// Exact stationary light-traffic coefficient checker, no dependencies.
// Run with Node.js; no floating-point probability arithmetic.
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
const q=(n,d=1)=>{n=BigInt(n);d=BigInt(d);if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]};
const add=(a,b)=>q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>q(-a[0],a[1]),mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]);
const fmt=a=>a.join("/");
function build(n,d,L,ros){
const masks=Array.from({length:1<<n},(_,i)=>i).filter(i=>i.toString(2).replace(/0/g,"").length===d);
const key=(J,A)=>J.join(",")+"|"+A.join(",");
let levels=Array.from({length:L+1},()=>new Map());
const mk=(J,A)=>{let k=key(J,A);let o=levels[J.length].get(k);if(!o){o={J,A,k,arr:[],dep:[],b:A.filter(a=>a>=0).length};levels[J.length].set(k,o);pending.push(o)}return o;};
let pending=[];let empty=mk([],Array(n).fill(-1));for(let j=1;j<=L;j++){function jobs(J){if(J.length<j){for(let mask of masks)jobs([...J,mask]);return}let opts=Array.from({length:n},(_,h)=>{let X=J.map((mask,i)=>mask>>h&1?i:-1).filter(i=>i>=0);return X.length?(ros?X:X.slice(0,1)):[-1]});function active(A){if(A.length<n){for(let a of opts[A.length])active([...A,a]);return}mk(J,A)}active([])}jobs([])}for(let p=0;p<pending.length;p++){let s=pending[p],{J,A}=s;if(J.length<L)for(let mask of masks){let B=A.map((a,i)=>a<0&&(mask>>i&1)?J.length:a);s.arr.push([mk([...J,mask],B),1,masks.length]);}
for(let i=0;i<n;i++){let j=A[i];if(j<0)continue;let K=J.filter((_,l)=>l!==j),B=A.map(a=>a===j?-1:a>j?a-1:a);let ops=[{B,num:1,den:1}];for(let h=0;h<n;h++){if(B[h]>=0)continue;let poss=K.map((mask,l)=>mask>>h&1?l:-1).filter(l=>l>=0);if(!poss.length)continue;if(!ros)poss=poss.slice(0,1);ops=ops.flatMap(({B:C,num,den})=>poss.map(l=>{let D=[...C];D[h]=l;return{B:D,num,den:den*poss.length}}));}for(let o of ops)s.dep.push([mk(K,o.B),o.num,o.den]);}}
return {levels,pending,empty,masks};
}
function solve(n,d,L,ros){let {levels,pending,empty}=build(n,d,L,ros);
for(let s of pending){s.inA=[];s.inD=[];s.R=Array.from({length:L+1},()=>q(0));for(let [t,num,den] of s.arr){/* reverse later*/}}for(let s of pending){for(let [t,num,den] of s.arr)t.inA.push([s,q(num,den)]);for(let [t,num,den] of s.dep)t.inD.push([s,q(num,den)]);}
empty.R[0]=q(1);
for(let k=1;k<=L;k++)for(let j=k;j>=1;j--)for(let s of levels[j].values()){let z=neg(s.R[k-1]);for(let [t,p] of s.inA)z=add(z,mul(p,t.R[k-1]));for(let [t,p] of s.inD)z=add(z,mul(p,t.R[k]));s.R[k]=mul(z,q(1,s.b));}
return {levels,pending,empty};}
function summarize(ros){
 const L=4,{pending,levels}=solve(3,2,L,ros);
 const coeff=pred=>Array.from({length:L+1},(_,k)=>pending.reduce((z,s)=>add(z,mul(q(pred(s)),s.R[k])),q(0)));
 const Z=coeff(()=>1);
 const normalize=X=>{let P=[];for(let k=0;k<=L;k++){let z=X[k];for(let j=1;j<=k;j++)z=add(z,neg(mul(Z[j],P[k-j])));P.push(z)}return P.map(fmt)};
 return {states:levels.map(l=>l.size),Z:Z.map(fmt),N2relative:coeff(s=>Number(s.J.length===2)).map(fmt),
 H:Array.from({length:L+1},(_,r)=>normalize(coeff(s=>Number(s.J.filter(mask=>mask&1).length===r)))),
 M:normalize(coeff(s=>s.J.length))};
}
const F=summarize(false), R=summarize(true);
const eq=(x,y)=>{if(JSON.stringify(x)!==JSON.stringify(y))throw new Error(JSON.stringify({x,y}))};
eq(F.states,[1,3,9,27,81]);eq(R.states,[1,3,24,183,1272]);
eq(F.N2relative,["0/1","0/1","7/36","0/1","0/1"]);eq(R.N2relative,["0/1","0/1","7/36","0/1","1/26244"]);
eq(F.Z,["1/1","1/2","7/36","5/72","31/1296"]);eq(R.Z,["1/1","1/2","7/36","5/72","2515/104976"]);
eq(F.H[1],["0/1","1/3","-5/54","-1/243","-1/2187"]);eq(R.H[1],["0/1","1/3","-5/54","-1/243","-10/19683"]);
eq(F.H[2],["0/1","0/1","5/54","-19/972","-1/486"]);eq(R.H[2],["0/1","0/1","5/54","-19/972","-79/39366"]);
eq(F.M,["0/1","1/2","5/36","1/24","17/1296"]);eq(R.M,["0/1","1/2","5/36","1/24","1385/104976"]);
console.log(JSON.stringify({F,R},null,2));
