// Exact checks of every scalar state and equality on randomly generated canonical cotrees.
// Standalone ES2022. Entries of the normalized diagonal and root shift are multiples of 1/2.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function frac(a,b=1n){if(b===0n)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
function add([a,b],[c,d]){return frac(a*d+b*c,b*d)}
function mul([a,b],[c,d]){return frac(a*c,b*d)}
function div([a,b],[c,d]){return frac(a*d,b*c)}
function eq([a,b],[c,d]){return a===c&&b===d}
const zero=[0n,1n],one=[1n,1n];
function rank(rows){let A=rows.map(r=>r.slice()),k=0;for(let j=0;j<A[0].length&&k<A.length;j++){
  let p=k;while(p<A.length&&A[p][j]===0n)p++;if(p===A.length)continue;
  [A[p],A[k]]=[A[k],A[p]];for(let i=k+1;i<A.length;i++)if(A[i][j]){
    let x=A[k][j],y=A[i][j],row=A[i].map((v,l)=>l<j?0n:v*x-A[k][l]*y),g=row.reduce(gcd,0n); A[i]=g?row.map(v=>v/g):row;
  }k++;
}return k}
let seed=88173;function rd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function tree(n,a){if(n===1)return{};let k=2+rd(Math.min(5,n)-1),ns=Array(k).fill(1);for(let i=k;i<n;i++)ns[rd(k)]++;return{a,ch:ns.map(m=>tree(m,1-a))}}
function size(v){return v.ch?v.ch.reduce((n,x)=>n+size(x),0):1}
function width(v){return v.ch?Math.max(1,v.ch.filter(x=>x.ch).reduce((s,x)=>s+width(x),0)):1}
function adj(v){if(!v.ch)return [[0n]];let blocks=v.ch.map(adj),n=blocks.reduce((s,x)=>s+x.length,0),A=Array.from({length:n},()=>Array(n).fill(BigInt(v.a)));let k=0;for(let B of blocks){for(let i=0;i<B.length;i++)for(let j=0;j<B.length;j++)A[k+i][k+j]=B[i][j];k+=B.length}return A}
function exact(v,d,t){
  const A=adj(v),n=d.length,M=A.map((row,i)=>row.map((a,j)=>2n*a+t+(i===j?d[i]:0n)));
  let r=rank(M),p=rank([...M,Array(n).fill(1n)])-r;
  let m=n-r;if(p===1)return {m,p,s:null};
  // Compare response by the exact rank of one scalar border. A rank increase cannot recover a numeric response;
  // instead the caller verifies candidate s by the determinant-free rank test for M y=e, e^T y=s.
  return {m,p,M};
}
function scalar(v,d,t){
  if(!v.ch){let z=d[0]+t;return z===0n?{m:1,p:1,s:null}:{m:0,p:0,s:frac(2n,z)}}
  let off=0,ch=v.ch.map(u=>{let n=size(u),d0=d.slice(off,off+n);off+=n;return scalar(u,d0,-2n*BigInt(v.a))});
  let m=ch.reduce((s,x)=>s+x.m,0),p=ch.some(x=>x.p===1),tau=frac(t+2n*BigInt(v.a),2n);
  if(p){return tau[0]===0n?{m,p:1,s:null}:{m:m-1,p:0,s:div(one,tau)}}
  let s=ch.reduce((s,x)=>add(s,x.s),zero),q=add(one,mul(tau,s));
  return q[0]===0n?{m:m+1,p:1,s:null}:{m,p:0,s:div(s,q)}
}
function label(v,d,t){
  if(!v.ch)throw Error("internal only");
  let off=0,L=zero,cs=[];
  for(let u of v.ch){let n=size(u),d0=d.slice(off,off+n);off+=n;if(u.ch)cs.push(label(u,d0,-2n*BigInt(v.a)));else L=add(L,frac(2n,d0[0]-2n*BigInt(v.a)))}
  let tau=frac(t+2n*BigInt(v.a),2n);
  if(tau[0]===0n)return {l:cs.length&&cs.every(x=>x.l==="E")?"E":"O"};
  if(cs.length&&cs.every(x=>x.l==="E"))return {l:"B",s:div(one,tau)};
  if(cs.length===1&&cs[0].l==="B")L=add(L,cs[0].s);else if(cs.length)return {l:"O"};
  let q=add(one,mul(tau,L));return q[0]===0n?{l:"E"}:{l:"B",s:div(L,q)}
}
let tests=0,eqs=0,active=0,res=0;const vals=[-8n,-6n,-4n,-3n,-2n,-1n,1n,3n,4n,5n,6n,8n,10n];
for(let n=2;n<=17;n++)for(let it=0;it<240;it++){
  const v=tree(n,rd(2)),d=Array.from({length:n},()=>vals[rd(vals.length)]),t=BigInt(rd(11)-5);
  let x=scalar(v,d,t),y=exact(v,d,t),w=width(v),z=label(v,d,t);
  if(x.m!==y.m||x.p!==y.p||x.m>w||(z.l==="E")!==(x.m===w))throw Error("nullity/equality failure");
  if(!x.p){ // augment M y=e with sum constraint e^T y=s; M is doubled, so RHS 2e.
    let [a,b]=x.s,M=[...y.M,Array(n).fill(b)],R=[...y.M.map(row=>[...row,2n]),[...Array(n).fill(b),a]];
    if(rank(M)!==rank(R))throw Error("response failure");
  }
  if(t+2n*BigInt(v.a)!==0n&&(((z.l==="B")!==(x.m===w-1&&x.p===0))||(z.l==="B"&&!eq(x.s,z.s))))throw Error("B state failure");
  if(x.m===w)eqs++;if(x.p)active++;tests++;
  // exercise all resonant leaf states separately; no nonresonant width bound imposed.
  d[rd(n)]=rd(2)?0n:2n;x=scalar(v,d,t);y=exact(v,d,t);if(x.m!==y.m||x.p!==y.p)throw Error("resonance failure");res++;
}
console.log("PASS",tests,"nonresonant,",eqs,"equalities,",active,"active states,",res,"resonant multiplicity/flag cases");

let sharp=0;
for(let a=2;a<=5;a++)for(let k=2;k<=6;k++){
  let X={a:1,ch:[...Array.from({length:a-1},()=>({})),{a:0,ch:Array.from({length:2*a},()=>({}))}]};
  let G={a:1,ch:[...Array.from({length:2*(a-1)},()=>({})),{a:0,ch:Array(k).fill(X)}]};
  let n=size(G),d=Array(n).fill(2n*BigInt(a)),x=scalar(G,d,-4n),y=exact(G,d,-4n),w=width(G),z=label(G,d,-4n);
  if(x.m!==k||y.m!==k||w!==k||x.p!==1||z.l!=="E")throw Error("distance family failure");sharp++;
}
console.log("PASS",sharp,"distance equality families");
