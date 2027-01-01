// Exact small-graph tests for the four rooted domination gadgets.
const assert=require("node:assert/strict");
function pc(x){let z=0;while(x){z++;x&=x-1}return z}
function g(n,edges){let A=Array(n).fill(0);for(let [i,j] of edges){A[i]|=1<<j;A[j]|=1<<i}return A}
function graphs(n){let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);return Array.from({length:2**E.length},(_,s)=>g(n,E.filter((_,k)=>s>>k&1)))}
function closed(A,S){let R=S;for(let i=0;i<A.length;i++)if(S>>i&1)R|=A[i];return R}
function state(A,x){let a=0,b=0,d=0,all=(1<<A.length)-1;for(let S=0;S<=all;S+=2){let w=x**pc(S),T=closed(A,S);if((T|1)===all){b+=w;if(!(T&1))d+=w}if((T|A[0]|1)===all)a+=w}return [a,b,d]}
const C4=g(5,[[0,1],[1,3],[1,4],[2,3],[2,4]]);
const TRI=g(6,[[0,2],[0,3],[1,2],[1,3],[1,4],[1,5],[2,3]]);
const PATH=g(3,[[0,1],[1,2]]);
const CLAW=g(4,[[0,1],[1,2],[1,3]]);
assert.deepEqual(state(C4,-1),[2,3,2]);assert.deepEqual(state(TRI,-2),[2,-2,-2]);
function attach(A,R,k){let n=A.length,m=R.length-1,B=A.concat(Array(n*m*k).fill(0));for(let i=0;i<n;i++)for(let j=0;j<k;j++){let I=[i,...Array.from({length:m},(_,l)=>n+(i*k+j)*m+l)];for(let a=0;a<R.length;a++)for(let b=a+1;b<R.length;b++)if(R[a]>>b&1){B[I[a]]|=1<<I[b];B[I[b]]|=1<<I[a]}}return B}
function dom(A,x){let z=0,all=(1<<A.length)-1;for(let S=0;S<=all;S++)if(closed(A,S)===all)z+=x**pc(S);return z}
let count=0;
for(let [R,x] of [[C4,-1],[TRI,-2],[PATH,2],[CLAW,2]]){
 for(let n=1;n<=3;n++)for(let G of graphs(n))for(let k=1;k<=(n==1?2:1);k++){
 let [a,b,d]=state(R,x),z=0,all=(1<<n)-1;
 for(let S=0;S<=all;S++){let sel=pc(S),und=n-pc(closed(G,S)),ext=n-sel-und;z+=x**sel*a**(k*sel)*b**(k*ext)*(b**k-d**k)**und}
 assert.equal(dom(attach(G,R,k),x),z);count++;
 }
}
console.log("integer rooted substitution checks",count);
// Exact Eisenstein integer arithmetic, omega^2=-omega-1, lambda=omega-1.
const O=[0,0],I=[1,0],L=[-1,1];
function add(a,b){return [a[0]+b[0],a[1]+b[1]]}
function sub(a,b){return [a[0]-b[0],a[1]-b[1]]}
function mul(a,b){return [a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]-a[1]*b[1]]}
function pow(a,n){let p=I;for(let i=0;i<n;i++)p=mul(p,a);return p}
function stateZ(A){let a=O,b=O,d=O,all=(1<<A.length)-1;for(let S=0;S<=all;S+=2){let w=pow(L,pc(S)),T=closed(A,S);if((T|1)===all){b=add(b,w);if(!(T&1))d=add(d,w)}if((T|A[0]|1)===all)a=add(a,w)}return [a,b,d]}
assert.deepEqual(stateZ(CLAW),[[2,-2],[2,-2],[0,-3]]);
let [a,b,d]=stateZ(CLAW),cub=0;
for(let n=1;n<=3;n++)for(let G of graphs(n))for(let k=1;k<=(n==1?2:1);k++){
 let z=O,actual=O,A=attach(G,CLAW,k),all=(1<<n)-1;
 for(let S=0;S<=all;S++){let sel=pc(S),und=n-pc(closed(G,S)),ext=n-sel-und;z=add(z,mul(pow(L,sel),mul(pow(a,k*sel),mul(pow(b,k*ext),pow(sub(pow(b,k),pow(d,k)),und)))))}
 for(let S=0;S<1<<A.length;S++)if(closed(A,S)===(1<<A.length)-1)actual=add(actual,pow(L,pc(S)));
 assert.deepEqual(z,actual);cub++;
}
console.log("cubic-root substitution checks",cub);
function comps(A,S){let k=0;while(S){let F=S&-S,T=F;while(F){let i=31-Math.clz32(F&-F);F&=F-1;let N=A[i]&S&~T;T|=N;F|=N}S&=~T;k++}return k}
let comp=0;
for(let n=0;n<=5;n++)for(let G of graphs(n))for(let x of [1,2,-1]){
 let lhs=0,rhs=0;for(let S=0;S<1<<n;S++){lhs+=x**pc(S)*(1+x)**(n-pc(closed(G,S)));rhs+=x**pc(S)*2**comps(G,S)}
 assert.equal(lhs,rhs);comp++;
}
console.log("subgraph-component substitution checks",comp);
console.log("PASS");

