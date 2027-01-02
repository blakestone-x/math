// Node.js exact rational/quadratic diagnostic for serial wire transfer.
const assert=(b,m)=>{if(!b)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
class R{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);assert(b!==0n,'denom');if(b<0n){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g}add(x){return new R(this.a*x.b+x.a*this.b,this.b*x.b)}sub(x){return this.add(new R(-x.a,x.b))}mul(x){return new R(this.a*x.a,this.b*x.b)}div(x){return new R(this.a*x.b,this.b*x.a)}eq(x){return this.a===x.a&&this.b===x.b}pow(n){let r=new R(1);while(n-->0)r=r.mul(this);return r}}
const I=x=>new R(x),Z=I(0),O=I(1),sum=xs=>xs.reduce((a,b)=>a.add(b),Z);
function rootsTest(E){ // E=1 Eisenstein basis u^2=-1-u; E=0 Gaussian u²=-1
 class K{constructor(a,b=Z){this.a=a;this.b=b}add(x){return new K(this.a.add(x.a),this.b.add(x.b))}sub(x){return new K(this.a.sub(x.a),this.b.sub(x.b))}mul(x){let c=this.b.mul(x.b);return new K(this.a.mul(x.a).sub(c),this.a.mul(x.b).add(this.b.mul(x.a)).sub(c.mul(I(E))))}conj(){return new K(this.a.sub(this.b.mul(I(E))),Z.sub(this.b))}div(x){let w=x.conj(),d=x.mul(w).a;assert(!d.eq(Z),'K den');let z=this.mul(w);return new K(z.a.div(d),z.b.div(d))}eq(x){return this.a.eq(x.a)&&this.b.eq(x.b)}pow(n){let z=new K(O);while(n-->0)z=z.mul(this);return z}key(){return [this.a.a,this.a.b,this.b.a,this.b.b].join(',')}}
 const zero=new K(Z),one=new K(O),u=new K(Z,O),roots=E?[...Array.from({length:3},(_,i)=>u.pow(i)),...Array.from({length:3},(_,i)=>u.pow(i).mul(new K(I(-1))))]:Array.from({length:4},(_,i)=>u.pow(i));
 const bad=x=>x.eq(zero)||roots.some(y=>x.eq(y)),pos=x=>x.b.eq(Z)&&x.a.b===1n&&x.a.a>0n;
 let cases=0;for(let x of [zero,...roots])for(let y of [zero,...roots]){
   if(x.eq(one)||y.eq(one))continue;let q=x.sub(one).mul(y.sub(one));if(q.eq(zero)||pos(q))continue;
   let Q=[[x,y]],seen=new Set,found=false;
   for(let depth=0;depth<6&&!found;depth++){let next=[];for(let [a,b] of Q){let key=a.key()+';'+b.key();if(seen.has(key))continue;seen.add(key);
    if(!bad(a)){found=true;break}
    for(let i=2;i<=8;i++){let c=a.pow(i),d=b.pow(i);if(!c.eq(one))next.push([c,one.add(q.div(c.sub(one)))]);if(!d.eq(one))next.push([one.add(q.div(d.sub(one))),d])}
   }Q=next}
   assert(found,'exceptional fixed root pair escapes');cases++;
 }
 return cases
}
console.log('PASS exact Gaussian/Eisenstein exceptional root pairs',rootsTest(0),rootsTest(1));
function partitions(n){let a=[];function f(i,m,p){if(i===n){a.push(p.slice());return}for(let j=0;j<=m+1;j++){p[i]=j;f(i+1,Math.max(m,j),p)}}f(0,-1,[]);return a}
function fallq(q,s){let r=O;for(let j=1;j<s;j++)r=r.mul(q.sub(I(j)));return r}
function split(n,E){let last=Array(n).fill(-1),F=[],W=[],labels=[];for(let [a,b] of E){let i=labels.length;labels.push(a,b);F.push([i,i+1]);for(let [v,w] of [[a,i],[b,i+1]]){if(last[v]>=0)W.push([last[v],w]);last[v]=w}}
 return [labels,F,W]}
function kernel(q,v,b){if(q.eq(Z)){let B=I(b).mul(v.pow(b-1));return [B.add(v.pow(b)),B]}
 let x=O.add(q.div(v)),m=x.pow(b);return [v.pow(b).mul(m.add(q).sub(O)).div(q),v.pow(b).mul(m.sub(O)).div(q)]}
function solve(mat){let n=mat.length;for(let i=0;i<n;i++){let j=i;while(j<n&&mat[j][i].eq(Z))j++;assert(j<n,'Vandermonde');[mat[i],mat[j]]=[mat[j],mat[i]];let c=mat[i][i];mat[i]=mat[i].map(x=>x.div(c));for(j=0;j<n;j++)if(j!==i){let d=mat[j][i];mat[j]=mat[j].map((x,k)=>x.sub(d.mul(mat[i][k])))}}return mat.map(r=>r[n])}
let trials=0;for(let [n,E,X] of [[3,[[0,1],[1,2],[0,2]],[0,1,2]],[5,[[0,1],[0,2],[0,3],[0,4]],[0]],[4,[[0,1],[1,2],[2,3]],[1,2]]]) {
 let [labels,F,W]=split(n,E),h=W.length,parts=partitions(labels.length);
 for(let [q,y] of [[I(0),I(2)],[I(-2),I(2)],[new R(3,2),I(-2)],[I(0),new R(1,2)]]){
   let v=y.sub(O),C=Array.from({length:h+1},()=>Z);
   for(let p of parts){let j=W.filter(([a,b])=>p[a]===p[b]).length,k=F.filter(([a,b])=>p[a]===p[b]).length;C[j]=C[j].add(fallq(q,1+Math.max(...p)).mul(y.pow(k)))}
   let mat=[];let valid=true;
   for(let b=1;b<=h+1;b++){let [A,B]=kernel(q,v,b);if(B.eq(Z)){valid=false;break}let r=A.div(B);if(mat.some(row=>row[1].eq(r))){valid=false;break}let row=Array.from({length:h+1},(_,j)=>r.pow(j));mat.push([...row,sum(row.map((a,j)=>a.mul(C[j])))])}
   if(!valid)continue;
   let got=solve(mat)[h],want=sum(partitions(n).map(p=>fallq(q,1+Math.max(...p)).mul(y.pow(E.filter(([a,b])=>p[a]===p[b]).length))));
   assert(got.eq(want),'equality projection');trials++;
 }
 // Test printed serial ordering at lengths 1,10,50.
 for(let b of [1,10,50]){let graph=F.slice(),next=labels.length,inc=new Map;
  for(let [u,v] of W){let a=[],last=u;for(let j=1;j<b;j++){let z=next++;a.push(z);graph.push([last,z]);last=z}graph.push([last,v]);inc.set(v,a)}
  let order=[];for(let e=0;e<E.length;e++){let i=2*e;order.push(...(inc.get(i)||[]),...(inc.get(i+1)||[]),i,i+1)}
  let rank=Array(next);order.forEach((v,i)=>rank[v]=i);let width=0;
  for(let i=0;i<next;i++)width=Math.max(width,graph.filter(([a,b])=>(rank[a]<=i)!==(rank[b]<=i)).length);
  assert(width<=X.length+3,'serial cutwidth independent length')
 }
}
console.log('PASS exact all-wire projection and q0',trials,'plus 9 concrete width checks');
