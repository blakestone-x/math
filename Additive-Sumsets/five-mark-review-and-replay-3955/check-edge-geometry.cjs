"use strict";
const A=[[6,4,1,4,-4,-6,2,4,-4],[0,5,5,8,2,-2,-2,-4,4]].map(x=>x.map(BigInt));
const T=[[[-1,1,2,2,2,0,0,0,0],[4,-2,-8,-4,0,0,-2,2,0],[-3,0,7,2,0,-2,2,0,2]],[[-2,-1,1,0,2,2,0,0,0],[3,5,0,-2,-6,0,-2,2,0],[-3,-3,-2,2,6,0,2,0,2]]].map(x=>x.map(y=>y.map(BigInt)));
const M=[[0,0,1],[0,1,0],[1,-1,0],[1,-1,1],[1,0,0],[1,0,1]].map(x=>x.map(BigInt));
const free=[[4,7,8],[5,7,8]], mu=[4n,4n,3n,3n,4n,3n], S=[1n,-1n], e=[0n,1n,1n];
const abs=x=>x<0n?-x:x, gcd=(a,b)=>b?gcd(b,a%b):abs(a);
const vec=(a,b,f)=>a.map((x,i)=>f(x,b[i])), dot=(a,b)=>vec(a,b,(x,y)=>x*y).reduce((s,x)=>s+x,0n);
const cross=(a,b)=>a.map((_,i)=>a[(i+1)%3]*b[(i+2)%3]-a[(i+2)%3]*b[(i+1)%3]);
const rows=(a,n=3)=>Array.from({length:a.length/n},(_,i)=>a.slice(i*n,(i+1)*n));
const cols=a=>[0,1,2].map(i=>rows(a).map(r=>r[i]));
const mul=(a,b)=>rows(a).map(r=>dot(r,b));
const D=a=>dot(rows(a)[0],cross(rows(a)[1],rows(a)[2]));
const eq=(a,b)=>String(a)===String(b);
const check=(a,b,label)=>{if(!eq(a,b))throw Error(label+": "+a+" vs "+b);};
const det=A=>{if(A.length===0)return 1n;return A[0].reduce((s,x,i)=>s+(i%2?-1n:1n)*x*det(A.slice(1).map(r=>r.filter((_,j)=>j!==i))),0n);};
const forms=[];
for(const x of S)for(const y of S)for(const z of S)forms.push([[4n*x,2n*y,4n*z],[0n,0n,0n]]);
for(const x of S)for(const y of S)forms.push([[4n*x,2n*y,0n],[0n,y,0n]]);
for(const y of S)for(const z of S)forms.push([[0n,4n*y,4n*z],[0n,-y,0n]]);
for(const y of S)forms.push([[0n,4n*y,0n],[0n,0n,0n]]);
const contacts=(a,m)=>forms.filter(([f])=>dot(f,mul(a,m))===40n);
const gram=[[320,40,40,-280],[40,880,-720,40],[40,-720,880,40],[-280,40,40,320]];
const wantRay=[[[9,1,-1],[3,-3,-7],[13,7,3],[-1,1,-1]],[[-8,-1,1],[-6,-7,-3],[-6,3,7],[2,-1,1]]];
const expectPairs=[[[46,30],[46,40],[48,40],[48,30]],[[46,30],[46,40]]];
const lattices=[];
for(let j=0;j<2;j++){
 const a=A[j], orient=j?-1n:1n;
 check(orient*D(a),280,j+" determinant");
 const active=M.map(m=>{const f=contacts(a,m);check(f.length,1,"one contact facet");return f[0];});
 const F=active.map(([f],i)=>f.flatMap(x=>M[i].map(y=>x*y)));
 const pivot=det(F.map(r=>r.filter((_,i)=>!free[j].includes(i))));check(abs(pivot),4096,"pivot");
 const dv=active.map(([,f],i)=>dot(f,mul(a,M[i])));
 check(-dot(mu,dv),[48,44][j],"shape derivative in t"); 
 const x0=Array(9).fill(0n), u=i=>x0.map((_,k)=>i===k?1n:0n), sum=(x,y,s)=>x.map((v,i)=>v+s*y[i]);
 for(let i=0;i<9;i++)check(orient*(D(sum(a,u(i),1n))-D(sum(a,u(i),-1n)))/2n,dot(mu,F.map(r=>r[i])),"cofactor");
 const H=T[j].map(p=>T[j].map(q=>orient*S.reduce((s,i)=>s+S.reduce((v,k)=>v+i*k*D(sum(sum(a,p,i),q,k)),0n),0n)/16n));
 check(det(H),1920,"H determinant");
 check(H,[[[12,-30,18],[-30,88,-42],[18,-42,40]],[[12,-18,18],[-18,40,-24],[18,-24,40]]][j],"H entries");
 const L=contacts(a,e).filter(([f])=>f[2]!==0n).map(([f])=>T[j].map(t=>dot(f,mul(t,e))));
 check(L.length,4,"four angular walls");
 const rays=[];
 for(let i=0;i<4;i++)for(let k=i+1;k<4;k++){const v=cross(L[i],L[k]), d=v.reduce(gcd,0n);if(!d)continue;for(const sign of S){const w=v.map(x=>sign*x/d);if(L.every(l=>dot(l,w)<=0n)&&!rays.some(x=>eq(x,w)))rays.push(w);}}
 check(rays.length,4,"four distinct extreme rays");
 const canonical=wantRay[j].map(x=>x.map(BigInt));
 if(!canonical.every(v=>rays.some(w=>eq(v,w))))throw Error("ray mismatch");
 check(canonical.map(v=>canonical.map(w=>dot(v,H.map(r=>dot(r,w))))),gram,"Gram entries");
 const cycle=[0,1,3,2];
 const adjacent=(u,v)=>L.filter(l=>dot(l,u)===0n&&dot(l,v)===0n).length;
 for(let i=0;i<4;i++)check(adjacent(canonical[cycle[i]],canonical[cycle[(i+1)%4]]),1,"adjacency cycle");
 check(adjacent(canonical[0],canonical[3]),0,"inner diagonal");
 const pairs=[];
 for(const sy of S)for(const sz of S){
  const a1=a.map((x,i)=>x*[1n,sy,sz][Math.floor(i/3)]);
  const same=(p,q)=>cols(q).every(c=>rows(p).every((_,i)=>D(p.map((x,k)=>k%3===i?c[Math.floor(k/3)]:x))%D(p)===0n));
  if(lattices.some(x=>same(x,a1)))continue;
  lattices.push(a1);
  let u=0n,v=0n;
  for(let k=0;k<6;k++){const [x,y,z]=mul(a1,M[k]),p=2n*x+y;if(!p||!z)throw Error("zero loss sign");if(p*z<0n){u+=mu[k]*abs(p);v+=2n*mu[k]*abs(z);}}
  check(u%2n,0,"integral P");check(v%2n,0,"integral Z");pairs.push([u/2n,v/2n]);
 }
 const sorted=p=>p.map(x=>x.join()).sort(); check(sorted(pairs),sorted(expectPairs[j]),"reflected loss pairs in units 1/250");
 console.log("class "+(j+1)+": pivot "+pivot+", H determinant "+det(H)+", loss pairs "+pairs+", cone "+canonical);
}
check(lattices.length,6,"six critical charts");
const tri=[0,1,3].map(i=>[0,1,3].map(k=>BigInt(gram[i][k])));
console.log("Triangle Gram determinant: "+det(tri)+". Both charts passed.");