// Independent exact replay; node
const assert=require('assert'), B=a=>a.map(BigInt), add=(a,b)=>a.map((x,i)=>x+b[i]), sub=(a,b)=>a.map((x,i)=>x-b[i]),mul=(k,a)=>a.map(x=>k*x),dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0n),cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],abs=x=>x<0n?-x:x,gcd=(a,b)=>{a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a};
function facets(P){let F=new Map;for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++)for(let k=j+1;k<P.length;k++){
let n=cross(sub(P[j],P[i]),sub(P[k],P[i]));if(n.every(x=>!x))continue;let b=dot(n,P[i]),d=P.map(x=>dot(n,x)-b);if(d.every(x=>!x))continue;if(d.every(x=>x>=0n)){n=mul(-1n,n);b=-b;}else if(!d.every(x=>x<=0n))continue;let g=n.reduce(gcd,0n);n=n.map(x=>x/g);b/=g;F.set([...n,b].join(','),{n,b});}return [...F.values()];}
function members(V,k){let S=new Set;function rec(j,left,p){if(j===V.length-1){S.add(add(p,mul(BigInt(left),V[j])).join(','));return;}for(let a=0;a<=left;a++)rec(j+1,left-a,add(p,mul(BigInt(a),V[j])));}rec(0,k,[0n,0n,0n]);return S;}
function check(N,l,k,apices,counts){
let O=B([0,0,0]),r=B([1,0,0]),a=B([0,1,0]),b=B([l,-1,-N]),p=B([0,0,1]),K=[O,r,a,b],L=[...K,p],F=facets(K);
assert.equal(F.length,4);assert.equal(F.filter(f=>dot(f.n,p)>f.b).length,2);assert.equal(abs(dot(r,cross(a,p))),1n);assert.equal(abs(dot(r,cross(b,p))),1n);assert.equal(abs(dot(r,cross(a,b))),BigInt(N));
let set=members(L,k),cur=K.map(x=>mul(BigInt(k),x)),out=[];
for(let i=0;i<apices.length;i++){let x=B(apices[i]);assert(set.has(x.join(',')));let f=facets(cur),ex=f.map(y=>dot(y.n,x)-y.b);assert.equal(f.length,counts[i]);assert.equal(ex.filter(t=>t>0n).length,1);out.push({facets:f.length,positive:ex.filter(t=>t>0n).map(String),point:String(x)});cur.push(x);}
assert(cur.some(x=>String(x)===String(mul(BigInt(k),p))));return {N,l,k,initialVolume:N,capVolumes:[1,1],membershipSums:set.size,steps:out};}
console.log(JSON.stringify([check(3,2,3,[[0,1,2],[3,-1,-2],[2,0,1],[4,-2,-5],[2,-1,-1],[0,0,3]],[4,6,7,8,8,7]),check(5,1,4,[[0,1,3],[2,-1,-3],[2,0,2],[1,-1,-4],[2,-2,-8],[1,-1,-2],[0,0,4]],[4,6,7,8,9,8,7])],null,2));
