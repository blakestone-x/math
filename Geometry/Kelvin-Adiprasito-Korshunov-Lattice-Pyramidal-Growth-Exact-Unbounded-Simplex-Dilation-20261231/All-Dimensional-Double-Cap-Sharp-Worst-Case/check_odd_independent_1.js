// Independent exact BigInt visible-facet enumeration for both odd-gap witnesses.
const add=(a,b)=>a.map((x,i)=>x+b[i]), sub=(a,b)=>a.map((x,i)=>x-b[i]), scale=(a,k)=>a.map(x=>x*k);
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0n), cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
function gcd(a,b){return b?gcd(b,a%b):a<0n?-a:a}
function assert(c,m){if(!c)throw Error(m)}
function facets(P){const F=new Map(); for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++)for(let l=j+1;l<P.length;l++){
 let n=cross(sub(P[j],P[i]),sub(P[l],P[i]));if(!n.some(x=>x))continue;let b=dot(n,P[i]),d=P.map(x=>dot(n,x)-b);if(d.every(x=>x===0n))continue;if(d.every(x=>x<=0n)){}else if(d.every(x=>x>=0n)){n=scale(n,-1n);b=-b}else continue;
 let g=[...n,b].reduce(gcd,0n);n=n.map(x=>x/g);b/=g;F.set([...n,b].join(","),[n,b]);
 }return [...F.values()]}
function sumSet(V,k){let S=new Set();function rec(a,left,v){if(a===V.length-1){S.add(add(v,scale(V[a],BigInt(left))).join(","));return}for(let d=0;d<=left;d++)rec(a+1,left-d,add(v,scale(V[a],BigInt(d))))}rec(0,k,[0n,0n,0n]);return S}
let out=[];
for (const [N,l,k,Q] of [
 [3,2,3,[[0,1,2],[3,-1,-2],[2,0,1],[4,-2,-5],[2,-1,-1],[0,0,3]]],
 [5,1,4,[[0,1,3],[2,-1,-3],[2,0,2],[1,-1,-4],[2,-2,-8],[1,-1,-2],[0,0,4]]]
]){
 let O=[0n,0n,0n],r=[1n,0n,0n],a=[0n,1n,0n],b=[BigInt(l),-1n,-BigInt(N)],p=[0n,0n,1n],K=[O,r,a,b],L=[...K,p],F0=facets(K),initial=F0.filter(([n,h])=>dot(n,p)>h);assert(initial.length===2,"initial");assert(dot(r,cross(a,p))===1n && dot(r,cross(b,p))===-1n,"unimodular caps");
 const S=sumSet(L,k),P=K.map(x=>scale(x,BigInt(k))),counts=[],ex=[];
 for(let v0 of Q){const v=v0.map(BigInt);assert(S.has(v.join(",")),"vertex sum");let F=facets(P),seen=F.map(([n,h])=>[...n,h,dot(n,v)-h]),pos=seen.filter(w=>w[4]>0n);assert(pos.length===1,"unique visible");counts.push(F.length);ex.push(String(pos[0][4]));P.push(v)}
 assert(P.some(v=>v.join(",")===scale(p,BigInt(k)).join(",")),"final");
 assert(facets(P).every(([n,h])=>L.every(v=>dot(n,scale(v,BigInt(k)))<=h)),"final");
 out.push({N,k,initial:initial.length,counts,positiveExcess:ex,pass:true})
}
console.log(JSON.stringify(out));
