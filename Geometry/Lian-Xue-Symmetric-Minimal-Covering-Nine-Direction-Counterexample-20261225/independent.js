/* Independent exact integer checker; all computed values within safe Number integer range. Run with node. */
console.log((()=>{

const D=20, T=[
[[0,0,0],[0,0,1],[0,1,-1],[1,0,0]],
[[0,0,0],[0,1,-2],[0,1,-1],[1,0,-1]],
[[0,0,0],[0,1,-1],[0,1,0],[1,0,0]],
[[0,0,0],[0,1,-1],[0,1,0],[1,1,-1]],
[[0,0,0],[0,1,-1],[1,0,-1],[1,1,-1]]],c=[[8,5,-1],[5,10,-20],[5,11,-5],[5,14,-7],[10,9,-14]],q=[1,-1,1,-1,1];
const o=[0,0,0],add=(a,b)=>a.map((x,i)=>x+b[i]),sub=(a,b)=>a.map((x,i)=>x-b[i]),neg=a=>a.map(x=>-x),mul=(a,k)=>a.map(x=>x*k),dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0),cross=(a,b)=>[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]],det3=(a,b,c)=>dot(a,cross(b,c)),det=t=>det3(sub(t[1],t[0]),sub(t[2],t[0]),sub(t[3],t[0]));
const cmp=(a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2],vk=a=>a.join(','),key=p=>p.map(vk).join(';'),uniq=a=>[...new Map(a.map(v=>[vk(v),v])).values()],assert=(x,m)=>{if(!x)throw Error(m)};
function comb(a,k){if(!k)return [[]];let r=[];for(let i=0;i+k<=a.length;i++)for(let b of comb(a.slice(i+1),k-1))r.push([a[i],...b]);return r;}
function perms(a){return !a.length?[[]]:a.flatMap((v,i)=>perms(a.filter((_,j)=>i!==j)).map(w=>[v,...w]));}
function osort(p){let inv=0;for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++)if(cmp(p[i],p[j])>0)inv++;return [p.slice().sort(cmp),(-1)**inv]}
function canon(p,k){let [z,s]=osort(p);if(uniq(z).length!==z.length)return [null,0];let shift=z[0].map(x=>Math.floor(x/k)*k);return [z.map(v=>sub(v,shift)),s]}
function normal(p){let z=p.slice().sort(cmp);return z.map(v=>sub(v,z[0]));}
const mapAdd=(M,id,v)=>M.set(id,(M.get(id)||0)+v);
function chain(terms,k){let M=new Map;
 for(let [p,a] of terms){let [z,s]=canon(p,k);if(z)mapAdd(M,key(z),a*s)}
 return [...M.entries()].filter(([_,a])=>a).map(([id,a])=>[id.split(';').map(v=>v.split(',').map(Number)),a]);}
function boundary(terms,k){let t=[];for(let [p,a] of terms)for(let j=0;j<p.length;j++)t.push([p.filter((_,i)=>i!==j),a*(-1)**j]);return chain(t,k)}
let V=uniq(T.flatMap((t,i)=>t.flatMap(v=>{let x=sub(mul(v,D),c[i]);return [x,neg(x)]})));assert(V.length===40,'V40');assert(T.every(t=>Math.abs(det(t))===1),'unimodular');
let terms=T.flatMap((t,i)=>[[t,q[i],c[i]],[t.map(neg).reverse(),-q[i],neg(c[i])]]);
let z=chain(terms.map(([p,a])=>[p,a]),1);assert(boundary(z,1).length===0,'z boundary');let d=z.reduce((s,[p,a])=>s+a*det(p),0);assert(d===-6,'z d');
const FMap=new Map;
for(let [t,a,b] of terms)for(let k=1;k<=4;k++)for(let f of comb(t,k)){let z=f.slice().sort(cmp),id=key(normal(f));if(!FMap.has(id))FMap.set(id,sub(b,mul(z[0],D)))}
function image(f){let z=f.slice().sort(cmp);return add(FMap.get(key(normal(f))),mul(z[0],D))}
let iterms=[],nchecks=0,signs=perms([0,1,2,3]).map(p=>[p,(-1)**p.reduce((s,v,i)=>s+p.slice(i+1).filter(w=>w<v).length,0)]),Vset=new Set(V.map(vk));
for(let [t,a] of terms)for(let [p,s] of signs){let verts=p.map((_,i)=>image(p.slice(0,i+1).map(j=>t[j])));for(let u of verts){assert(Vset.has(vk(sub(u,mul(t[p[0]],D)))),'image vertex containment');nchecks++}iterms.push([verts,a*s])}
let iz=chain(iterms,D),di=iz.reduce((s,[p,a])=>s+a*det(p),0);assert(iz.length===64,'image classes');assert(di===-48000,'image d');assert(boundary(iz,D).length===0,'image boundary');
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b){[a,b]=[b,a%b]}return a;}
let rows=new Map;for(let [a,b,c] of comb(V,3)){let n=cross(sub(b,a),sub(c,a));if(!n.some(Boolean))continue;let h=dot(n,a),r=V.map(v=>dot(n,v)-h);if(r.every(x=>x>=0)){n=neg(n);h=-h}else if(!r.every(x=>x<=0))continue;
 let R=[...n,h],g=R.reduce(gcd,0);R=R.map(x=>x/g);rows.set(vk(R),R)}
let RR=[...rows.values()];assert(RR.length===40,'support rows');let bounds=o.map((_,i)=>Math.floor(Math.max(...V.map(v=>Math.abs(v[i])))*2/D));let points=[];
for(let i=-bounds[0];i<=bounds[0];i++)for(let j=-bounds[1];j<=bounds[1];j++)for(let k=-bounds[2];k<=bounds[2];k++){let v=[i,j,k];if(RR.every(r=>dot(r.slice(0,3),mul(v,D/2))<=r[3]))points.push(v)}
let S=uniq(T.flatMap(t=>comb(t,2).flatMap(([a,b])=>[sub(a,b),sub(b,a)]))),Sset=new Set(S.map(vk));assert(points.length===19,'points');assert(points.every(v=>!cmp(v,o)||Sset.has(vk(v))),'all points realized');assert(S.length===18,'S18');
let fams=new Map;
for(let B of comb(S,3)){if(Math.abs(det3(...B))!==1)continue;let ts=perms(B).map(([a,b,c])=>[o,a,add(a,b),add(add(a,b),c)]);if(!ts.every(t=>comb(t,2).every(([a,b])=>Sset.has(vk(sub(a,b))))))continue;
 let F=ts.map(t=>key(normal(t))).sort();assert(new Set(F).size===6,'family6');fams.set(F.join('|'),F)}
assert(fams.size===3,'3 families');
let U=[[[0,0,0],[0,0,1],[1,-1,1],[1,0,0]],[[0,0,0],[0,0,1],[0,1,0],[1,0,0]]],Ukeys=U.map(t=>key(normal(t)));
assert([...fams.values()].every(F=>Ukeys.some(k=>F.includes(k))),'all families excluded');
let certs=[
 [[[-341,-185,-215,4155],49379],[[2,11,10,139],2021605],[[13,20,-5,380],721833],[[41,-331,-72,3925],83200]],
 [[[-179,-335,-305,3645],163],[[-17,155,40,1805],396],[[0,-1,5,110],6775],[[1,0,0,15],35909]]];
let vals=certs.map((C,i)=>{let N=[0,0,0],H=0,rs=[];for(let [r,w] of C){let n=r.slice(0,3),h=r[3];assert(w>0,'w positive');assert(V.every(v=>dot(n,v)<=h),'valid row');let rhs=h-D*Math.max(...U[i].map(v=>dot(n,v)));N=add(N,mul(n,w));H+=rhs*w;rs.push(rhs)}assert(N.every(x=>x===0),'Farkas zero');assert(H<0,'Farkas negative');return [rs,H]});
return {V:V.length,z: z.length,d,iterms:iterms.length,image:iz.length,di,nchecks,rows:RR.length,bounds,points:points.length,families:fams.size,vals};

})());
