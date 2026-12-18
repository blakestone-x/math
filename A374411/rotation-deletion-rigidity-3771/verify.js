// node verify.js.  Exact for this bounded range: all integer-square comparisons are below Number.MAX_SAFE_INTEGER.
const ok=(v,msg)=>{if(!v)throw Error(JSON.stringify(msg));};
function sgn(a,b){if(a===0)return Math.sign(b);if(b===0||Math.sign(a)===Math.sign(b))return Math.sign(a);ok(Number.isSafeInteger(a*a)&&Number.isSafeInteger(5*b*b),[a,b]);return Math.sign(a)*Math.sign(a*a-5*b*b);}
const add=(u,v)=>[u[0]+v[0],u[1]+v[1]], sub=(u,v)=>[u[0]-v[0],u[1]-v[1]], mul=(u,k)=>[u[0]*k,u[1]*k], cmp=(u,v)=>sgn(u[0]-v[0],u[1]-v[1]), one=[2,0];
// A pair represents (a+b√5)/2. α=(-1−√5)/2 mod 1 gives the specified A194832 order.
function frac(j){let a=-j,b=-j;while(sgn(a,b)<0)a+=2;while(sgn(a-2,b)>=0)a-=2;return [a,b];}
const f=Array.from({length:71},(_,j)=>frac(j)), row=n=>Array.from({length:n},(_,j)=>j+1).sort((i,j)=>cmp(f[i],f[j]));
function mesh(n){const c=row(n);let g=sub(add(one,f[c[0]]),f[c[n-1]]);for(let j=1;j<n;j++){let h=sub(f[c[j]],f[c[j-1]]);if(cmp(h,g)>0)g=h;}return g;}
function separation(k){let d=one;for(let j=1;j<=2*k;j++)for(const h of [f[j],sub(one,f[j])])if(cmp(d,h)>0)d=h;return d;}
const C=(n,k)=>{let x=1;for(let i=1;i<=k;i++)x=x*(n-i+1)/i;return x;};
function classes(n,k){const c=row(n), keys=new Set(), omit=Array(n+1).fill(false);let visited=0;
 function go(start,left){
  if(left===0){let i=0,r=Array(n+1).fill(0);for(let j=1;j<=n;j++)if(!omit[j])r[j]=++i;
   const retained=c.map(j=>r[j]).filter(Boolean), k0=retained.indexOf(1);keys.add(retained.slice(k0).concat(retained.slice(0,k0)).join(','));visited++;return;}
  for(let j=start;j<=n-left+1;j++){omit[j]=true;go(j+1,left-1);omit[j]=false;}
 }
 go(1,k);ok(visited===C(n,k),[n,k,visited]);return [keys.size,visited];
}
ok(row(5).join(',')==='3,1,4,2,5','OEIS argsort');
ok(cmp(mesh(5),separation(1))<=0,'mesh5 sanity');
ok(cmp(mesh(5),f[1])<0&&cmp(mesh(5),sub(one,f[1]))<0,'no bonds');
const report=[];
for(const [k,sharp,guard] of [[2,8,34],[3,13,55]]){
 ok(cmp(mul(mesh(guard),k+1),separation(k))<0,['perimeter guard',k,guard]);
 let visited=0;
 for(let n=sharp;n<guard;n++){const [z,v]=classes(n,k);ok(z===C(n-1,k),[n,k,z]);visited+=v;}
 const [[z1],[z2]]=[classes(sharp-1,k),classes(sharp,k)];
 ok(z1<C(sharp-2,k)&&z2===C(sharp-1,k),[k,z1,z2]);
 report.push({k,sharp,guard,checkedRows:guard-sharp,visited,lastFailureCircular:z1,lastFailureLinear:(sharp-1-k)*z1,exactMeshAtGuard:mesh(guard),exactSeparation:separation(k)});
}
console.log(JSON.stringify(report));
function patterns(a,k,canon=false){
 const out=new Set();function go(i,b){
  if(b.length===k){const q=canon?b.indexOf(Math.min(...b)):0,s=[...b].sort((x,y)=>x-y);
   out.add(b.slice(q).concat(b.slice(0,q)).map(x=>s.indexOf(x)+1).join(','));return;}
  for(let j=i;j<=a.length-(k-b.length);j++)go(j+1,[...b,a[j]]);
 }go(0,[]);return out;
}
const row11=row(11);
ok(row11.join(',')==='8,3,11,6,1,9,4,7,2,10,5','A194832 row 11');
const q=row11.indexOf(1),anchored=row11.slice(q+1).concat(row11.slice(0,q));
const circular=patterns(row11,8,true),recut=patterns(anchored,7),greedy=patterns([7,2,10,5,8,3,6,1,9,4],7);
ok(circular.size===114&&recut.size===114&&greedy.size===113,'strict reversal');
for(const key of circular)ok(recut.has(key.split(',').slice(1).map(x=>+x-1).join(',')),'exact recut class');
console.log('PASS: circular 114, greedy 113, exact recut 114');
