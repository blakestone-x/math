// Exact Node/V8 BigInt trivariate Bernstein checker.
const text=console.log;

const add=(a,b)=>{let z=new Map(a);for(let [k,v] of b)z.set(k,(z.get(k)||0n)+v);return z},neg=a=>new Map([...a].map(([k,v])=>[k,-v])),mul=(a,b)=>{let c=new Map();for(let [k,v] of a)for(let [j,w] of b)c.set(k+j,(c.get(k+j)||0n)+v*w);return c},sc=(a,k)=>new Map([...a].map(([j,v])=>[j,v*k])),pow=(a,n)=>{let b=new Map([[0,1n]]);while(n--)b=mul(b,a);return b};
const mono=(z,r,l,c=1n)=>new Map([[z*10000+r*100+l,c]]),one=mono(0,0,0),z=mono(1,0,0),r=mono(0,1,0),l=mono(0,0,1),q=pow(z,4),p=add(one,neg(q)),C=add(add(one,q),add(pow(q,2),add(pow(q,3),pow(q,4)))),N=add(add(one,z),add(pow(z,2),pow(z,3))),D=add(N,pow(z,4)),R=mul(r,add(one,neg(r)));
const hs=add(add(pow(p,4),sc(mul(mul(pow(p,3),q),r),5n)),add(sc(mul(mul(pow(p,2),pow(q,2)),pow(r,2)),10n),add(sc(mul(mul(p,pow(q,3)),pow(r,3)),10n),add(sc(mul(pow(q,4),pow(r,4)),5n),neg(mul(C,pow(r,5)))))));
const Delta=add(pow(N,4),neg(mul(pow(D,4),hs)));
const A=add(pow(q,4),neg(mul(C,r))),B=add(add(mul(p,pow(q,3)),sc(mul(pow(q,4),r),2n)),neg(mul(C,pow(r,2)))),E=add(add(mul(pow(p,2),pow(q,2)),sc(mul(mul(p,pow(q,3)),r),3n)),add(sc(mul(pow(q,4),pow(r,2)),3n),neg(mul(C,pow(r,3)))));
const V2=mul(R,l); // l=w ∈[0,1], 2V=R w
const Kbase=add(add(sc(mul(C,E),336n),sc(mul(mul(C,A),V2),72n)),sc(mul(pow(C,2),add(R,neg(V2))),36n));
const Kgamma=add(add(sc(mul(pow(C,2),R),8n),sc(mul(mul(C,pow(q,3)),add(p,mul(q,r))),24n)),sc(pow(C,2),-3n));
const choose=(n,k)=>{let a=1n;for(let i=0;i<k;i++)a=a*BigInt(n-i)/BigInt(i+1);return a},fac=n=>{let a=1n;for(let i=2;i<=n;i++)a*=BigInt(i);return a};
const idx=(k)=>[Math.floor(k/10000),Math.floor(k%10000/100),k%100];
const arr=(n)=>Array.from({length:n[0]+1},()=>Array.from({length:n[1]+1},()=>Array(n[2]+1).fill(0n)));
function conv(poly){let n=[0,0,0];for(let [k,v] of poly)if(v){let I=idx(k);for(let j=0;j<3;j++)n[j]=Math.max(n[j],I[j])}let W=arr(n);for(let [k,v] of poly){if(!v)continue;let [i,j,h]=idx(k);for(let t=0;t<=i;t++)W[t][j][h]+=v*choose(i,t)*7n**BigInt(i-t)*5n**BigInt(t)*12n**BigInt(n[0]-i)}
let X=arr(n),Y=arr(n),B=arr(n);for(let i=0;i<=n[0];i++)for(let j=0;j<=n[1];j++)for(let k=0;k<=n[2];k++)for(let h=0;h<=i;h++)X[i][j][k]+=W[h][j][k]*choose(i,h)*(fac(n[0])/choose(n[0],h));for(let i=0;i<=n[0];i++)for(let j=0;j<=n[1];j++)for(let k=0;k<=n[2];k++)for(let h=0;h<=j;h++)Y[i][j][k]+=X[i][h][k]*choose(j,h)*(fac(n[1])/choose(n[1],h));for(let i=0;i<=n[0];i++)for(let j=0;j<=n[1];j++)for(let k=0;k<=n[2];k++)for(let h=0;h<=k;h++)B[i][j][k]+=Y[i][j][h]*choose(k,h)*(fac(n[2])/choose(n[2],h));return B}
function split(A,dim){let n=[A.length-1,A[0].length-1,A[0][0].length-1],L=arr(n),H=arr(n),dims=[0,1,2].filter(i=>i!==dim);for(let j=0;j<=n[dims[0]];j++)for(let k=0;k<=n[dims[1]];k++){let x=[0,0,0];x[dims[0]]=j;x[dims[1]]=k;let b=Array.from({length:n[dim]+1},(_,i)=>{x[dim]=i;return A[x[0]][x[1]][x[2]]});const put=(target,i,v)=>{x[dim]=i;target[x[0]][x[1]][x[2]]=v};let N=n[dim];put(L,0,b[0]<<BigInt(N));put(H,N,b[N]<<BigInt(N));for(let i=1;i<=N;i++){b=b.slice(0,-1).map((v,j)=>v+b[j+1]);put(L,i,b[0]<<BigInt(N-i));put(H,N-i,b[N-i]<<BigInt(N-i))}}return [L,H]}


function check(mode){let t=mode%2===0?add(one,neg(r)):neg(r);let K=add(Kbase,add(add(sc(mul(mul(C,B),t),192n),sc(mul(mul(pow(C,2),V2),t),-24n)),add(sc(mul(mul(C,A),pow(t,2)),48n),sc(pow(add(add(sc(B,3n),sc(mul(A,t),3n)),neg(mul(C,pow(t,2)))),2),16n))));if(mode>=2)K=add(K,Kgamma);
let P=add(sc(mul(C,Delta),96n),neg(mul(mul(pow(D,4),V2),K)));let X=conv(P),Y=conv(K),stats={mode,nodes:0,neg:0,pos:0,depth:0,fail:0};let stack=[[X,Y,0]];while(stack.length){let [a,b,d]=stack.pop();stats.nodes++;stats.depth=Math.max(stats.depth,d);if(b.every(x=>x.every(row=>row.every(v=>v<0n)))){stats.neg++;continue}if(a.every(x=>x.every(row=>row.every(v=>v>0n)))){stats.pos++;continue}if(d>=36){stats.fail++;break}let dim=d%3;let [l,h]=split(a,dim),[u,v]=split(b,dim);stack.push([l,u,d+1],[h,v,d+1]);}return stats}
text([check(0),check(1),check(2),check(3)]);