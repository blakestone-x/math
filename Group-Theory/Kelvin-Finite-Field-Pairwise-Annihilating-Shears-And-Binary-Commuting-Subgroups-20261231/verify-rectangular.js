const assert=(x,m)=>{if(!x)throw Error(JSON.stringify(m))};
function setup(p,d){let N=p**d,dig=Array.from({length:N},(_,x)=>Array.from({length:d},(_,j)=>Math.floor(x/p**j)%p)),enc=a=>a.reduce((s,x,j)=>s+((x%p+p)%p)*p**j,0),add=Array.from({length:N},(_,x)=>Array.from({length:N},(_,y)=>enc(dig[x].map((a,j)=>a+dig[y][j])))),sub=Array.from({length:N},(_,x)=>Array.from({length:N},(_,y)=>enc(dig[x].map((a,j)=>a-dig[y][j]))));return{p,d,N,dig,enc,add,sub}}
function allperms(N,visit){let a=Array.from({length:N},(_,i)=>i);function rec(j){if(j===N){visit(a);return}for(let k=j;k<N;k++){[a[j],a[k]]=[a[k],a[j]];rec(j+1);[a[j],a[k]]=[a[k],a[j]]}}rec(0)}
function shears(D,u,k){let {p,d,N,dig,enc}=D,A=[];for(let c=0;c<p**(u*(d-k));c++){let T=Array.from({length:u},(_,i)=>Array.from({length:d-k},(_,j)=>Math.floor(c/p**(i*(d-k)+j))%p));A.push(Array.from({length:N},(_,x)=>enc(Array.from({length:d},(_,i)=>i<u?T[i].reduce((s,a,j)=>s+a*dig[x][k+j],0):0))))}return A}
function perm(a){return new Set(a).size===a.length}
let scans=0,checks=0,rows=[];
for(let [p,d]of [[2,0],[2,1],[2,2],[2,3],[3,0],[3,1],[3,2]]){let D=setup(p,d),{N,add,sub}=D,flags=[];for(let k=0;k<=d;k++)for(let u=0;u<=k;u++)flags.push({u,k,A:shears(D,u,k),cnt:0});let SCM=0;
allperms(N,f=>{scans++;let psi=f.map((v,x)=>add[v][x]);if(!perm(psi)||!perm(f.map((v,x)=>sub[v][x])))return;SCM++;for(let R of flags){let direct=R.A.every(T=>perm(psi.map((v,x)=>add[v][T[x]])));let map=new Map,struct=true;for(let x=0;x<N;x++){let a=Math.floor(psi[x]/p**R.u),b=Math.floor(x/p**R.k);if(map.has(a)&&map.get(a)!==b)struct=false;map.set(a,b)}assert(direct===struct,[p,d,R.u,R.k]);if(direct)R.cnt++;checks++}});
for(let R of flags){let expected=d===0||d>=2&&!(R.u===R.k&&(R.u===1||d-R.k===1));assert(Boolean(R.cnt)===expected,[p,d,R.u,R.k,R.cnt]);rows.push({p,d,u:R.u,k:R.k,c:R.cnt})}
}
let D=setup(2,2),N=D.N,S=[];allperms(N,f=>{if(perm(f.map((v,x)=>v^x)))S.push(f.slice())});let big=setup(2,4),A=shears(big,2,2),full=0,output=0;
for(let fq of S)for(let f0 of S)for(let f1 of S)for(let f2 of S)for(let f3 of S){let fs=[f0,f1,f2,f3],f=Array.from({length:16},(_,x)=>fs[x>>2][x&3]+4*fq[x>>2]),psi=f.map((v,x)=>v^x);assert(perm(f)&&perm(psi),"SCM");for(let T of A){assert(perm(psi.map((v,x)=>v^T[x])),"shear");output+=16}full++}
assert(full===S.length**5,"count");console.log({scans,checks,rows,fullShearCount:full,fullShearOutputChecks:output});