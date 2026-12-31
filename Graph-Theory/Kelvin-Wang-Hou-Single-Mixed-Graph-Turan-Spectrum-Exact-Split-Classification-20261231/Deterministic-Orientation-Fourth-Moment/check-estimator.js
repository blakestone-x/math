"use strict";
// Conditional fourth-moment and Bernoulli convolution certificate check.
// Run: node check-estimator.js. Small examples test exact identities only.
const assert=(x,m)=>{if(!x)throw Error(m)};
let states=0,completions=0,traceChecks=0,probChecks=0,branchChecks=0;
function pairList(n){const e=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)e.push([a,b]);return e}
function mat(n,es,vals){const m=Array.from({length:n},()=>Array(n).fill(0));es.forEach(([a,b],i)=>{m[a][b]=vals[i];m[b][a]=-vals[i]});return m}
function expectedTrace(n,es,vals){const m=mat(n,es,vals);let z=0n;
 for(let a=0;a<n;a++)for(let b=0;b<n;b++)for(let c=0;c<n;c++)for(let d=0;d<n;d++){
  let parity=new Set(),sign=1;for(const [i,j] of [[a,b],[b,c],[c,d],[d,a]]){let v=m[i][j];if(!v){sign=0;break}if(Math.abs(v)===2){const k=Math.min(i,j)*n+Math.max(i,j);if(parity.has(k))parity.delete(k);else parity.add(k)}sign*=Math.sign(v)}
  if(!parity.size)z+=BigInt(sign);
 }return z
}
function directTrace(m){let s=0n;for(let i=0;i<m.length;i++)for(let j=0;j<m.length;j++){let x=0;for(let k=0;k<m.length;k++)x+=m[i][k]*m[k][j];s+=BigInt(x*x)}return s}
function possible(v){return Math.abs(v)===2?[-1,1]:[v]}
function trials(m,u,w){const n=m.length,p=[];for(let v=0;v<n;v++){if(v===u||v===w)continue;let A=possible(m[v][u]),B=w===-1?[0]:possible(m[w][v]);let yes=0;for(const a of A)for(const b of B)if(a===1||b===1)yes++;p.push(4*yes/(A.length*B.length))}return p}
function convolution(p){let a=[1n];for(const v of p){const b=Array(a.length+1).fill(0n);for(let i=0;i<a.length;i++){b[i]+=a[i]*BigInt(4-v);b[i+1]+=a[i]*BigInt(v)}a=b}return a}
function check(n,es,vals){
 states++;const M=mat(n,es,vals),free=[];for(let i=0;i<vals.length;i++)if(vals[i]===2)free.push(i);
 const tests=[];for(let u=0;u<n;u++){tests.push([u,-1]);for(let w=0;w<n;w++)if(w!==u)tests.push([u,w])}
 const hist=tests.map(()=>Array(n+1).fill(0n));let total=0n,tc=0n;
 for(let mask=0;mask<2**free.length;mask++){
  completions++;total++;let a=vals.slice();free.forEach((k,i)=>a[k]=((mask>>i)&1)?1:-1);let m=mat(n,es,a);tc+=directTrace(m);
  tests.forEach(([u,w],i)=>{let k=0;for(let v=0;v<n;v++)if(v!==u&&v!==w&&(m[v][u]===1||(w!==-1&&m[w][v]===1)))k++;hist[i][k]++})
 }
 const tr=expectedTrace(n,es,vals);assert(tr*total===tc,"trace");traceChecks++;
 if(free.length){const a=vals.slice(),b=vals.slice();a[free[0]]=1;b[free[0]]=-1;assert(2n*tr===expectedTrace(n,es,a)+expectedTrace(n,es,b),"trace branch");branchChecks++}
 tests.forEach(([u,w],i)=>{const p=trials(M,u,w),c=convolution(p),den=4n**BigInt(p.length);for(let k=0;k<c.length;k++)assert(c[k]*total===hist[i][k]*den,"distribution");probChecks++;});
}
for(let n=1;n<=4;n++){const all=pairList(n);for(let g=0;g<2**all.length;g++){const es=all.filter((_,i)=>(g>>i)&1);
 for(let k=0;k<=es.length;k++)for(let p=0;p<2**k;p++)check(n,es,es.map((_,i)=>i<k?((p>>i)&1)?1:-1:2));}}
{const n=5,es=pairList(n);for(let k=0;k<=es.length;k++){const c=2**k;const masks=new Set([...Array(Math.min(4,c)).keys(),...Array.from({length:Math.min(4,c)},(_,i)=>c-1-i)]);for(const p of masks)check(n,es,es.map((_,i)=>i<k?((p>>i)&1)?1:-1:2));}}
console.log(JSON.stringify({states,completions,traceChecks,probChecks,branchChecks,status:"PASS"}));

