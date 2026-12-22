// Replay the coefficient guards used by the linked triple and star proofs.
const cap=144, P=[[1n],[1n,1n]];
function add(a,b){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+(b[i]||0n));}
function z(a,k){return Array(k).fill(0n).concat(a);}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;}
function ge(a,b){return b.every((x,i)=>(a[i]||0n)>=x);}
for(let n=2;n<=cap;n++)P.push(add(P[n-1],z(P[n-2],1)));
const p=n=>n===-1?[1n]:P[n], c=n=>n<=2?[[2n],[1n],[1n,2n]][n]:add(p(n-1),z(p(n-3),1));
let triple=0,star=0;
for(let a=3;a<=45;a+=2)for(let b=3;b<=45;b+=2)for(let d=a;d<=45;d+=2){
 const A=a+b;
 if(d<A && !ge(mul(p(a-1),p(b-1)),z(c(A-d),(d-1)/2)))throw Error('triple absorption');
 if(!ge(add(mul(c(A),c(d)),z(mul(p(a-1),p(b-1)),(d+1)/2)),c(A+d)))throw Error('triple merger');
 triple++;
}
for(let a=3;a<=63;a+=2)for(let B=a;B<=cap-a;B++){
 if(!ge(add(mul(c(a),p(B-1)),z(p(B-2),(a+1)/2)),p(B+a-1)))throw Error('pinned star');
 if(!ge(add(mul(c(a),c(B)),z(p(B-1),(a+1)/2)),c(B+a)))throw Error('unpinned star');
 star++;
}
console.log({triple,star});
