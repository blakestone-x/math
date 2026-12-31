const assert=(x,m)=>{if(!x)throw Error(JSON.stringify(m))};
function run(p,d){let N=p**d,M=p**(d*d),mod=x=>(x%p+p)%p,dig=(x,s)=>Array.from({length:s},(_,j)=>Math.floor(x/p**j)%p),enc=a=>a.reduce((s,x,j)=>s+mod(x)*p**j,0),mat=Array.from({length:M},(_,x)=>dig(x,d*d)),D=Array.from({length:N},(_,x)=>dig(x,d)),app=(A,v)=>enc(Array.from({length:d},(_,i)=>A.slice(i*d,(i+1)*d).reduce((s,x,j)=>s+x*D[v][j],0))),mul=(A,B)=>enc(Array.from({length:d*d},(_,ij)=>{let i=Math.floor(ij/d),j=ij%d;return Array.from({length:d},(_,k)=>A[i*d+k]*B[k*d+j]).reduce((s,x)=>s+x,0)})),vadd=(x,y)=>enc(D[x].map((v,j)=>v+D[y][j])),vsub=(x,y)=>enc(D[x].map((v,j)=>v-D[y][j])),madd=(A,B,c)=>enc(mat[A].map((v,j)=>v+c*mat[B][j]));
let sq=mat.map((A,i)=>i).filter(i=>mul(mat[i],mat[i])===0),subs=new Map([["0",[0]]]),queue=[[0]];
for(let j=0;j<queue.length;j++){let W=queue[j],set=new Set(W);for(let A of sq)if(!set.has(A)&&W.every(B=>mul(mat[A],mat[B])===0&&mul(mat[B],mat[A])===0)){let Z=[];for(let B of W)for(let c=0;c<p;c++)Z.push(madd(B,A,c));Z.sort((a,b)=>a-b);let key=Z.join();if(!subs.has(key)){subs.set(key,Z);queue.push(Z)}}}
let scm=[],a=Array.from({length:N},(_,i)=>i);function perm(v){return new Set(v).size===N}function rec(k){if(k===N){if(perm(a.map((v,x)=>vadd(v,x)))&&perm(a.map((v,x)=>vsub(v,x))))scm.push(a.slice());return}for(let j=k;j<N;j++){[a[j],a[k]]=[a[k],a[j]];rec(k+1);[a[j],a[k]]=[a[k],a[j]]}}rec(0);
let yes=0,no=0,comparisons=0;
for(let T of queue){let U=new Set([0]),K=new Set(Array.from({length:N},(_,x)=>x));for(let A of T)for(let x=0;x<N;x++){let v=app(mat[A],x);if(v!==0)K.delete(x);if(!U.has(v)){let a=[...U];for(let u of a)for(let c=1;c<p;c++)U.add(vadd(u,enc(D[v].map(x=>c*x))))}}
let actual=false;let images=T.map(A=>Array.from({length:N},(_,x)=>app(mat[A],x)));
for(let f of scm){comparisons++;if(images.every(a=>perm(f.map((v,x)=>vadd(vadd(v,x),a[x]))))){actual=true;break}}
let expected=d===0||d>=2&&!(U.size===K.size&&(U.size===p||K.size===p**(d-1)));assert(actual===expected,[p,d,T,U.size,K.size]);if(actual)yes++;else no++}
return{p,d,squareZero:sq.length,families:queue.length,scm:scm.length,yes,no,comparisons}}
for(let [p,d]of [[2,1],[2,2],[2,3],[3,1],[3,2]])console.log(run(p,d));