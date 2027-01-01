// Exact finite diagnostic. No random choices.
const assert=(v,m)=>{if(!v)throw Error(m)},key=a=>a.join(), eq=(a,b)=>key(a)===key(b);
const mul=(a,b)=>b.map(x=>a[x]),id=n=>Array.from({length:n},(_,i)=>i);
const tr=(N,i,j)=>{let a=id(N);[a[i],a[j]]=[a[j],a[i]];return a};
const perm=n=>{if(!n)return [[]];let r=[];for(let a of perm(n-1))for(let i=0;i<n;i++)r.push([...a.slice(0,i),n-1,...a.slice(i)]);return r};
function marker(n,E){
 let N=n+3+3*E.length,I=id(N),X=i=>tr(N,0,i), C=mul(X(n+1),X(n+2)),L=[['1',I],['c',C]];
 let names=new Set(E.map(([i,j])=>'z'+i+','+j)),ex=new Set();let add=(a,b,c)=>ex.add([a,b,c].join('/'));
 for(let i=1;i<=n;i++){L.push(['x'+i,X(i)]);add('x'+i,'x'+i,'1')}
 for(let [k,[i,j]]of E.entries()){
 let z='z'+i+','+j,w='w'+i+','+j,u='u'+i+','+j,Z=mul(X(i),X(j)),a=n+3+3*k;
 let W=mul(mul(tr(N,n+1,i),tr(N,n+2,j)),mul(tr(N,a,a+1),tr(N,a+1,a+2))),U=mul(Z,W);
 L.push([z,Z],[w,W],[u,U]);add('x'+i,'x'+j,z);add('x'+i,z,'x'+j);add(z,'x'+j,'x'+i);add(z,w,u);add(w,'c',u);
 for(let l=j+1;l<=n;l++)if(names.has('z'+j+','+l)&&names.has('z'+i+','+l))add(z,'z'+j+','+l,'z'+i+','+l);
 }
 for(let [a]of L){add('1',a,a);add(a,'1',a)}
 let ix=new Map(L.map(([a,b])=>[key(b),a]));assert(ix.size===L.length,'distinct marker labels');
 let act=new Set();for(let [a,A]of L)for(let [b,B]of L){let c=ix.get(key(mul(A,B)));if(c)act.add([a,b,c].join('/'))}
 assert(act.size===ex.size&&[...act].every(k=>ex.has(k)),'exact table');
 return {rels:[...act].map(x=>x.split('/')),labels:L.map(x=>x[0]),pairs:L.length**2};
}
let pairs=0,graphs=0,sem=0;for(let n=1;n<=6;n++){let E=[];for(let i=1;i<=n;i++)for(let j=i+1;j<=n;j++)E.push([i,j]);pairs+=marker(n,E).pairs;graphs++}
let P=perm(3),I=id(3),c=[1,2,0],V=P.filter(a=>eq(mul(a,a),I));
function checkSemantic(n,E){
 let M=marker(n,E),C=0,counts=[0,0],a={1:I,c};
 function recur(i){
  if(i<=n){for(let x of V){a['x'+i]=x;recur(i+1)}return}
  let proper=true;for(let [u,v]of E)if(eq(a['x'+u],I)||eq(a['x'+v],I)||eq(a['x'+u],a['x'+v]))proper=false;
  if(proper)C++;
  function edges(k,fix){
   if(k===E.length){sem++;if(M.rels.every(([x,y,z])=>eq(mul(a[x],a[y]),a[z])))counts[fix]++;return}
   let [i,j]=E[k],s=i+','+j,z=mul(a['x'+i],a['x'+j]);a['z'+s]=z;
   for(let w of P){if(fix&&w[0]!==0)continue;let u=mul(z,w);if(!eq(u,mul(w,c)))continue;a['w'+s]=w;a['u'+s]=u;edges(k+1,fix)}
  }
  edges(0,0);edges(0,1)
 }
 recur(1);assert(counts[0]===3**E.length*C&&counts[1]===C,'count exact');
}
for(let E of [[[1,2]],[[1,2],[2,3]],[[1,2],[1,3],[2,3]],[[1,2],[2,3],[3,4],[1,4]],[[1,2],[1,3],[1,4],[2,3],[2,4],[3,4]]]){checkSemantic(Math.max(...E.flat()),E)}
let affine=0;let PP=perm(3),T=[];for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)T.push(tr(3,i,j));
for(let g of PP)for(let h of PP)for(let k of PP)for(let a of T)for(let b of T)for(let d of T){let sol=[];for(let x=0;x<8;x++){let A=x&1?mul(g,a):g,B=x&2?mul(h,b):h,D=x&4?mul(k,d):k;if(eq(mul(A,B),D))sol.push(x)}if(sol.length){let w=sol[0],v=new Set(sol.map(x=>x^w));for(let x of v)for(let y of v)assert(v.has(x^y),'affine local equation')}affine++}
console.log('PASS marker graphs='+graphs+' ordered pairs='+pairs+' semantic tuples='+sem+' affine tests='+affine);
