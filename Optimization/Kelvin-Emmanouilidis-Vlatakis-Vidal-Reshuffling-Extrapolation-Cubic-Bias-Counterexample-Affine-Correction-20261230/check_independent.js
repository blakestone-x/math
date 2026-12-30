// Exact symbolic polynomial verification for the scalar examples.
// Integer coefficients in ascending degree; all permutation weights are equal.
const add=(p,q)=>Array.from({length:Math.max(p.length,q.length)},(_,i)=>(p[i]||0n)+(q[i]||0n));
function mul(p,q){let c=Array(p.length+q.length-1).fill(0n);for(let i=0;i<p.length;i++)for(let j=0;j<q.length;j++)c[i+j]+=p[i]*q[j];return c}
function fact(n){let a=1n;for(let j=2;j<=n;j++)a*=BigInt(j);return a}
function assert(x){if(!x)throw Error("FAIL")}
let orders=0,checks=0;
for(let h=1;h<=4;h++){
 // Enumerate all distinct labelled permutations (identical types retain labels).
 const n=2*h,A=[...Array(h).fill(1n),...Array(h).fill(2n)],B=[...Array(h).fill(1n),...Array(h).fill(-1n)];
 let intercept=[],product=[],count=0n;
 function go(mask,p,q){if(mask===(1<<n)-1){intercept=add(intercept,q);product=add(product,p);count++;return}
 for(let i=0;i<n;i++)if(!(mask&(1<<i))){const a=[1n,-A[i]],b=[0n,-B[i]];go(mask|(1<<i),mul(a,p),add(mul(a,q),b))}}
 go(0,[1n],[0n]);orders+=Number(count);const H=BigInt(h);
 assert(count===fact(n));assert(product[1]===-3n*H*count);
 assert(2n*product[2]===(9n*H*H-5n*H)*count);
 assert(intercept[1]===0n);assert(2n*intercept[2]===H*count);
 assert((intercept[3]||0n)===-(H*H-H)*count);checks+=6;
}
// SEG epoch multipliers and twice the expected intercept.
const p1=[1n,-1n,1n],p2=[1n,-2n,4n],q1=[0n,-1n,1n],q2=[0n,1n,-2n];
const P=mul(p1,p2),C=add(mul(p2,q1),mul(p1,q2)),I=add(add(q1,q2),C);
assert(P.join(",")==="1,-3,7,-6,4");assert(I.join(",")==="0,0,-1,-3,2");checks+=2;
console.log("PASS", {orders,checks});

