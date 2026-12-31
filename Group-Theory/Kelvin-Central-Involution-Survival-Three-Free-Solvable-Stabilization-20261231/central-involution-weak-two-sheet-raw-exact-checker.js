const assert=(v,m)=>{if(!v)throw Error(JSON.stringify(m))};
const mod=(a,m)=>(a%m+m)%m;
function index2(m,n,delta,z){let aN=m*n,N=2*aN;function dec(x){return [x%m,Math.floor(x/m)%n,Math.floor(x/aN)]}function enc(x){return mod(x[0],m)+m*mod(x[1],n)+aN*mod(x[2],2)}
const mul=(x,y)=>{let [a,b,i]=dec(x),[c,d,j]=dec(y);if(i)[c,d]=delta(c,d);return enc([a+c+i*j*z[0],b+d+i*j*z[1],i+j])};
const inv=x=>{let[a,b,i]=dec(x);if(i){[a,b]=delta(-a-z[0],-b-z[1]);return enc([a,b,1])}return enc([-a,-b,0])};
return{N,mul,inv,u:x=>{let[a,b]=dec(x);return enc([2*a,2*b,0])},q:aN}}
const D=(m,z)=>{let K=index2(m,1,(a,b)=>[-a,b],[z,0]);K.u=x=>[0,4,0,4,5,1,5,1][x];K.q=2;return K}
const Klist=[D(4,0),D(4,2)];for(let m of [5,7,11,13,25])for(let n of [1,5,7])for(let e of [1,-1])for(let f of [1,-1])Klist.push(index2(m,n,(a,b)=>[e*a,f*b],[e===1?1:0,f===1?1:0]));
for(let m of [5,7,11])Klist.push(index2(m,m,(a,b)=>[b,a],[2,2]));
let glist=[{N:4,mul:(x,y)=>x^y,inv:x=>x,h:1,f:x=>[0,2,3,1][x]}];
for(let {k,f} of [{"k":3,"f":[12,28,16,20,4,9,14,17,31,7,35,22,25,15,29,34,19,5,10,30,0,3,8,13,23,1,33,11,6,24,27,32,2,18,21,26]},{"k":9,"f":[52,39,42,45,85,88,91,11,4,62,12,5,18,13,24,27,65,68,44,37,40,43,46,51,0,94,97,9,101,104,107,56,22,25,67,70,73,76,79,82,48,86,89,3,6,100,103,106,55,58,61,64,30,33,34,53,2,96,99,17,16,15,57,1,26,29,50,74,38,41,36,84,71,90,93,7,10,102,14,31,59,23,63,66,32,35,75,78,81,49,87,92,95,98,8,19,105,54,20,60,28,21,69,72,77,80,83,47]}]){let m=6*k,N=2*m,mul=(x,y)=>((x%m+(x>=m?-1:1)*(y%m)+m)%m)+m*((x>=m)^(y>=m));glist.push({N,mul,inv:x=>x>=m?x:mod(-x,m),h:m/2,f:x=>f[x]})}
let out=0,cases=0,checks=0;
for(let K of Klist){let fibers=Array.from({length:K.N},()=>[]),P=new Set,Q=new Set;for(let k=0;k<K.N;k++){assert(K.mul(k,K.inv(k))===0,"inverse");fibers[K.u(k)].push(k);P.add(K.mul(k,K.u(k)));Q.add(K.mul(K.inv(k),K.u(k)));checks+=3}assert(P.size===K.N&&Q.size===K.N,"weak products");let s=Array(K.N).fill(-1),I=new Set;for(let k=0;k<K.N;k++)if(fibers[k].length){assert(fibers[k].length===2,"two fiber");I.add(k);fibers[k].forEach((x,j)=>s[x]=j)}let Iq=new Set([...I].map(x=>K.mul(x,K.q)));assert(I.size===K.N/2&&Iq.size===K.N/2&&[...I].every(x=>!Iq.has(x)),"partition");
for(let G of glist){let fi=Array(G.N);for(let x=0;x<G.N;x++)fi[G.f(x)]=x;let t=x=>fi[G.mul(G.h,G.f(x))],b=x=>Number(x>t(x)),seen=[new Set(),new Set(),new Set()];
for(let x=0;x<G.N;x++)for(let k=0;k<K.N;k++){let y=s[k]?G.mul(G.h,x):x,X=s[k]?G.mul(G.h,G.f(y)):G.f(y),Y=b(y)?K.mul(K.u(k),K.q):K.u(k);let vals=[[X,Y],[G.mul(x,X),K.mul(k,Y)],[G.mul(G.inv(x),X),K.mul(K.inv(k),Y)]];vals.forEach(([v,w],i)=>{let num=v*K.N+w;assert(!seen[i].has(num),[G.N,K.N,x,k,i]);seen[i].add(num);out++})}cases++}}
console.log({weakFactors:Klist.length,baseGroups:glist.length,cases,weakChecks:checks,outputChecks:out});