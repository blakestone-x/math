// Exact regression of joint deletion-flag identity at fixed integer z; proof is symbolic.
let z=1009n;
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function f(a,b=1n){if(!b)throw Error('zero');if(b<0n){a=-a;b=-b}let g=gcd(a,b);return [a/g,b/g]}
const Z=f(0n),O=f(1n),add=(a,b)=>f(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>f(a[0]*b[0],a[1]*b[1]),div=(a,b)=>f(a[0]*b[1],a[1]*b[0]);
const key=p=>p.map(([a,b])=>[...a,...b].join('/')).join(';');
function det(M){let X=M.map(r=>r.slice()),n=X.length,d=1n,sg=1n;if(!n)return 1n;for(let k=0;k<n-1;k++){let p=k;while(p<n&&!X[p][k])p++;if(p===n)return 0n;if(p!==k){[X[p],X[k]]=[X[k],X[p]];sg=-sg}let x=X[k][k];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let v=X[i][j]*x-X[i][k]*X[k][j];if(v%d)throw Error('nonexact');X[i][j]=v/d}for(let i=k+1;i<n;i++)X[i][k]=0n;d=x}return sg*X[n-1][n-1]}
function input(type){return Array.from({length:12},(_,i)=>Array.from({length:12},(_,j)=>type===0?Number(i!==j&&Math.floor(i/3)===Math.floor(j/3)):Number(Math.floor(i/4)===Math.floor(j/4)&&Math.abs(i-j)%2===1)))}
function shifted(A,mask){let idx=Array.from({length:12},(_,i)=>i).filter(i=>!(mask>>i&1));let M=idx.map(i=>idx.map(j=>(i===j?z:0n)+1n-BigInt(A[i][j]))),d=det(M),e=det(M.map(r=>r.map(v=>v+1n)));return [f(d),sub(f(e,d),O)]}
function check(k){let L=1<<k,r=k+1;const identity=Array.from({length:L},()=>[O,Z]);
function blank(){return Array.from({length:L},()=>new Map())}
function insert(B,m,p,c=1n){let k=key(p),v=B[m].get(k);if(v)v.c+=c;else B[m].set(k,{p,c})}
function unit(){let B=blank();insert(B,0,identity);return B}
function prod(B,C){let D=blank();for(let i=0;i<L;i++)for(let j=0;j<L;j++)if(!(i&j))for(let u of B[i].values())for(let v of C[j].values()){let p=u.p.map(([a,b],h)=>[mul(a,v.p[h][0]),add(b,v.p[h][1])]);insert(D,i|j,p,u.c*v.c)}return D}
let pop=x=>x?1+pop(x&(x-1)):0;
function block(type){let A=input(type),cache=new Map(),B=blank(),base=shifted(A,0);
function data(mask){if(!cache.has(mask)){let [D,w]=shifted(A,mask);cache.set(mask,[div(D,base[0]),sub(w,base[1])])}return cache.get(mask)}
for(let J=0;J<L;J++){let m=[],ids=Array.from({length:k},(_,i)=>i).filter(i=>J>>i&1);function rec(i,used){if(i===ids.length){let p=Array.from({length:L},(_,E)=>{let mask=0;ids.forEach((id,j)=>{if(E>>id&1)mask|=1<<m[j]});return data(mask)});insert(B,J,p);return}for(let v=0;v<12;v++)if(!(used>>v&1)){m[i]=v;rec(i+1,used|(1<<v))}}rec(0,0)}return B}
let A=block(0),B=block(1),C=[],rw=f(BigInt(12*r),z+10n),c0=div(rw,sub(O,rw));
for(let t=0;t<=r;t++){let X=unit();for(let i=0;i<r;i++)X=prod(X,i<t?A:B);let D=blank();for(let J=0;J<L;J++)for(let u of X[J].values()){let p=u.p.map(([a,b])=>{let w=add(rw,b),d=sub(O,w);return [mul(a,div(d,sub(O,rw))),sub(div(w,d),c0)]});insert(D,J,p,u.c)}C.push(D)}
let X=unit(),Y=unit(),coef=1;for(let t=0;t<=r;t++){for(let i=0;i<coef;i++){if(t%2)Y=prod(Y,C[t]);else X=prod(X,C[t])}coef=coef*(r-t)/(t+1)}
let states=0n;for(let J=0;J<L;J++){if(X[J].size!==Y[J].size)throw Error('different profile support');let sum=0n;for(let [key,u] of X[J]){if(Y[J].get(key)?.c!==u.c)throw Error('different profile count');sum+=u.c}let n=12*r*2**(r-1),want=1n;for(let i=0;i<pop(J);i++)want*=BigInt(n-i);if(sum!==want)throw Error('wrong injection total');states+=BigInt(X[J].size)}
console.log('PASS k',k,'order',12*r*2**(r-1),'joint evaluated flag states',String(states));
}
for(z of [1009n,1013n])for(let k=1;k<=4;k++)check(k);
