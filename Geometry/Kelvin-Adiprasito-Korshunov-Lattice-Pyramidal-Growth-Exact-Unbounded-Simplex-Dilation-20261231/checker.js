// Exact lattice pyramidal growth checks; integer determinant and facet signs.
function assert(x,s){if(!x)throw Error(s)}
const add=(a,b)=>a.map((x,i)=>x+b[i]),mul=(a,k)=>a.map(x=>x*k),sub=(a,b)=>a.map((x,i)=>x-b[i]);
const cross=(a,b,c)=>(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);
function hull(P){let q=[...new Map(P.map(p=>[p.join(','),p])).values()].sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:a[1]<b[1]?-1:a[1]>b[1]?1:0),lo=[],up=[];for(let p of q){while(lo.length>1&&cross(lo.at(-2),lo.at(-1),p)<=0n)lo.pop();lo.push(p)}for(let p of q.slice().reverse()){while(up.length>1&&cross(up.at(-2),up.at(-1),p)<=0n)up.pop();up.push(p)}return lo.slice(0,-1).concat(up.slice(0,-1))}
function visible(P,p){return P.filter((a,i)=>cross(a,P[(i+1)%P.length],p)<0n).length}
function det(A){if(!A.length)return 1n;if(A.length===1)return A[0][0];return A[0].reduce((s,x,j)=>s+(j%2?-1n:1n)*x*det(A.slice(1).map(r=>r.filter((_,i)=>i!==j))),0n)}
let families=0,lowerPoints=0,upperAttachments=0,liftedFacets=0;
for(let N=2n;N<=120n;N+=2n){let O=[0n,0n],a=[N-1n,1n],b=[1n,-1n],p=[-1n,0n];assert(cross(O,a,b)===-N&&cross(p,a,b)===-N-2n,'area difference');assert(cross(O,a,p)===1n&&cross(O,b,p)===-1n,'unimodular');
let k=N/2n;for(let i=1n;i<=k;i++)for(let j=0n;i+j<=k;j++){assert(N*i-2n*j>0n,'outside non-ray positive');lowerPoints+=2}
k++;let U=add(a,mul(p,k-1n)),V=add(b,mul(p,k-1n));assert(add(U,V).every(x=>x===0n),'opposites');
let P=hull([O,mul(a,k),mul(b,k)]),Q=hull([mul(a,k),mul(b,k),mul(p,k)]);
for(let z of [U,V,mul(p,k)]){
assert(visible(P,z)===1,'exactly one visible base edge');upperAttachments++;
// In dimensions 3..6, test every join facet with base edge plus all outside vertices, and the others with a base triple and all but one outside vertex.
for(let d=3;d<=6;d++){
const lift=x=>x.concat(Array(d-2).fill(0n)),B=P.map(lift),A=Array.from({length:d-2},(_,i)=>Array.from({length:d},(_,j)=>j===i+2?k:0n)),X=lift(z),all=B.concat(A),sum=all.reduce(add),count=BigInt(all.length);
let facets=B.map((v,i)=>[v,B[(i+1)%B.length],...A]);for(let i=0;i<A.length;i++)facets.push([...B.slice(0,3),...A.filter((_,j)=>j!==i)]);
let vcount=0;for(let F of facets){let f=(x,scale)=>det([...F.slice(1).map(v=>sub(v,F[0])),sub(x,mul(F[0],scale))]);let side=f(sum,count),sg=f(X,1n);assert(side!==0n,'facet nondegenerate');if(side*sg<0n)vcount++;liftedFacets++}assert(vcount===1,'exact lifted visibility')
}
P=hull(P.concat([z]))
}
assert(P.map(String).sort().join(';')===Q.map(String).sort().join(';'),'endpoint');families++
}
console.log({families,lowerPoints,upperAttachments,liftedFacets,pass:true});
