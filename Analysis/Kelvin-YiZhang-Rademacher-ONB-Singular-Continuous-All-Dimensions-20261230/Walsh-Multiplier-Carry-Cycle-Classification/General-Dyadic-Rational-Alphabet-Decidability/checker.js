"use strict";
function ck(x){if(!x)throw Error("mismatch")}
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a}
function R(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const Z=R(0),O=R(1);
function add(a,b){return R(a[0]*b[1]+b[0]*a[1],a[1]*b[1])}function neg(a){return[-a[0],a[1]]}function sub(a,b){return add(a,neg(b))}function mul(a,b){return R(a[0]*b[0],a[1]*b[1])}function div(a,b){ck(b[0]!==0n);return R(a[0]*b[1],a[1]*b[0])}function lt(a,b){return a[0]*b[1]<b[0]*a[1]}function eq(a,b){return a[0]===b[0]&&a[1]===b[1]}function zero(a){return a[0]===0n}function dot(a,b){return a.reduce((s,x,i)=>add(s,mul(x,b[i])),Z)}
function vm(x,T){return T[0].map((_,j)=>dot(x,T.map(r=>r[j])))}function mv(T,x){return T.map(r=>dot(r,x))}
function gauss(rows,n){let A=rows.map(r=>r.slice()),rank=0,piv=[];for(let j=0;j<n;j++){let i=A.findIndex((r,i)=>i>=rank&&!zero(r[j]));if(i<0)continue;[A[i],A[rank]]=[A[rank],A[i]];let v=A[rank][j];A[rank]=A[rank].map(x=>div(x,v));for(let k=0;k<A.length;k++)if(k!==rank&&!zero(A[k][j])){let a=A[k][j];A[k]=A[k].map((x,h)=>sub(x,mul(a,A[rank][h])))}piv.push(j);rank++;}return{A,rank,piv}}
function basis(D,p){let inner=(a,b)=>dot(p,a.map((x,j)=>mul(x,b[j]))),v=[D.map(()=>O)];for(let j=0;j<D.length-1;j++){let a=D.map((_,i)=>i===j?O:Z);for(let u of v){let t=div(inner(a,u),inner(u,u));a=a.map((x,k)=>sub(x,mul(t,u[k])))}v.push(a)}return{v,inner}}
function chi(m,z,d){let x=0;for(let i=0;i<m;i++)x^=((z>>i)&1)&((d>>(m-1-i))&1);return x?-1:1}
function parity(f){let n=0;while(f){n^=f&1;f>>=1}return n}
let count={fixtures:0,orthonormal:0,complete:0,pairStates:0,lpCandidates:0,spanWords:0,tailChecks:0,coreComparisons:0};
function solve(B,D,nums,A,t){
 let m=Math.log2(B),p=nums.map(x=>R(x,nums.reduce((s,x)=>s+x,0))),{v:psi,inner}=basis(D,p),L=D.length;
 let chars=Array.from({length:B},(_,z)=>D.map(d=>R(chi(m,z,d))));
 let ov=chars.map(u=>chars.map(v=>!zero(inner(u,v)))),sq=chars.map(u=>psi.map(v=>{let h=inner(u,v);return div(mul(h,h),inner(v,v))}));
 let C=[0],ids=new Map([[0,0]]);for(let i=0;i<C.length;i++)for(let a of A){let z=Math.floor((C[i]+t*a)/B);if(!ids.has(z)){ids.set(z,C.length);C.push(z)}}let n=C.length;
 let next=(i,a)=>ids.get(Math.floor((C[i]+t*a)/B)),digit=(i,a)=>(C[i]+t*a)%B;
 function drain(i,j){while(i||j){if(!ov[digit(i,0)][digit(j,0)])return false;i=next(i,0);j=next(j,0)}return true}
 let Q=[[0,0,0]],seen=new Set(["0,0,0"]);for(let q=0;q<Q.length;q++){let [i,j,f]=Q[q];if(f&&drain(i,j)){count.pairStates+=q+1;return [false,false]}
 for(let a of A)for(let b of A)if(ov[digit(i,a)][digit(j,b)]){let z=[next(i,a),next(j,b),f||(a!==b?1:0)],s=z.join(",");if(!seen.has(s)){seen.add(s);Q.push(z)}}}count.pairStates+=Q.length;count.orthonormal++;
 let T=Array.from({length:L},()=>Array.from({length:n},()=>Array(n).fill(Z)));for(let b=0;b<L;b++)for(let i=0;i<n;i++)for(let a of A){let j=next(i,a);T[b][i][j]=add(T[b][i][j],sq[digit(i,a)][b])}
 let v=C.map((_,i)=>{let x=O;while(i){x=mul(x,sq[digit(i,0)][0]);i=next(i,0)}return x});let E=T[0].map((row,i)=>[...row.map((x,j)=>sub(x,i===j?O:Z)),Z]);
 let best=null,bs=null;for(let mask=0;mask<2**n;mask++){let rows=E.slice();for(let i=0;i<n;i++)if(mask>>i&1)rows.push([...Array.from({length:n},(_,j)=>i===j?O:Z),v[i]]);let g=gauss(rows,n);count.lpCandidates++;if(g.rank!==n||g.A.some(r=>r.slice(0,n).every(zero)&&!zero(r[n])))continue;let x=g.A.slice(0,n).map(r=>r[n]);if(x.some((x,i)=>lt(x,v[i])))continue;let s=x.reduce(add,Z);if(bs===null||lt(s,bs)){best=x;bs=s}}
 ck(best!==null);let q=v;for(let j=0;j<12;j++){let q2=mv(T[0],q);ck(q.every((x,i)=>!lt(q2[i],x)&&!lt(best[i],q2[i])));q=q2;count.tailChecks+=n;}
 let e=C.map((_,i)=>i===0?O:Z),span=[[...e,O]],complete=true;for(let i=0;i<span.length;i++){let u=span[i],s=dot(u.slice(0,n),best);count.spanWords++;ck(!lt(O,s));if(!eq(s,O))complete=false;for(let b=0;b<L;b++){let z=[...vm(u.slice(0,n),T[b]),O];if(gauss([...span,z],n+1).rank>span.length)span.push(z)}}if(complete)count.complete++;return[true,complete];
}
function core(B,t){if(!(t&1))return false;let C=Math.floor((t-1)/(B-1));for(let i=1;i<=C;i++){let seen=new Set(),c=i;while(c&&!seen.has(c)){seen.add(c);c=Math.floor((c+t*(c%2))/B)}if(c)return false}return true}
for(let B of [2,4,8])for(let t=1;t<=9;t++){let [o,g]=solve(B,[0,B/2],[1,1],[0,1],t);ck(g===core(B,t));if(t&1)ck(o);count.coreComparisons++;count.fixtures++}
for(let B of [4,8])for(let D of [[0,1],[0,B/2],[0,1,B/2],[0,1,B/2,B/2+1],[...Array(B).keys()]])for(let A of [[0],[0,1],[0,B/2],[0,1,B/2],[...Array(B).keys()]])for(let weights of [D.map(()=>1),D.map((_,i)=>i+1)])for(let t=1;t<=5;t++){let [o,g]=solve(B,D,weights,A,t);if(A.length===1)ck(o&&!g);if(t===1&&A.length===B&&D.length===B&&weights.every(x=>x===1))ck(o&&g);if(t>1&&A.length===B&&D.length===B&&weights.every(x=>x===1))ck(o&&!g);count.fixtures++}
console.log(JSON.stringify(count));
