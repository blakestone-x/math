// Standalone exact BigInt diagnostic. Node.js.
const assert=(x,m)=>{if(!x)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
class R{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);assert(b!==0n,'den');if(b<0n){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g} add(x){return new R(this.a*x.b+x.a*this.b,this.b*x.b)} sub(x){return this.add(new R(-x.a,x.b))} mul(x){return new R(this.a*x.a,this.b*x.b)} div(x){return new R(this.a*x.b,this.b*x.a)} pow(n){let z=new R(1n);while(n-->0)z=z.mul(this);return z} eq(x){return this.a===x.a&&this.b===x.b}}
const I=x=>new R(x),zero=I(0),one=I(1);
const sum=a=>a.reduce((x,y)=>x.add(y),zero);
function helper(q,y,cs){let m=new Map;for(let c of cs)m.set(c,(m.get(c)||0)+1);return q.add(sum([...m.values()].map(j=>y.pow(j).sub(one))))}
function partitions(n){let a=[],p=[];function f(i,m){if(i===n){a.push(p.slice());return}for(let v=0;v<=m+1;v++){p[i]=v;f(i+1,Math.max(v,m))}}f(0,-1);return a}
function fall(q,s){let z=one;for(let j=1;j<s;j++)z=z.mul(q.sub(I(j)));return z}
function project(A,B,ys){let m=ys.length-1;if(A.eq(zero))return ys[1].div(B.pow(m));let z=A.div(B);
let mat=ys.map((v,t)=>[...Array.from({length:m+1},(_,e)=>z.pow(t*e)),v.div(B.pow(t*m))]);
for(let i=0;i<=m;i++){let j=i;while(j<=m&&mat[j][i].eq(zero))j++;assert(j<=m,'singular');[mat[i],mat[j]]=[mat[j],mat[i]];let c=mat[i][i];mat[i]=mat[i].map(x=>x.div(c));for(j=0;j<=m;j++)if(j!==i){let d=mat[j][i];mat[j]=mat[j].map((x,k)=>x.sub(d.mul(mat[i][k])))}}
return mat[0][m+1]}
let cnt=0;
for(let [q,y] of [[I(-2),I(2)],[new R(-5,2),I(2)],[I(0),I(-3)],[I(0),I(2)],[new R(7,8),new R(1,2)],[new R(2,3),new R(-2,3)],[I(-1),I(0)]]) {
  let A=helper(q,y,[0,0]),B=helper(q,y,[0,1]),r=3;
  // Verify equality cases, computed factors and exact interpolation.
  if(y.eq(zero)){cnt++;continue}
  if(B.eq(zero)){let aa=helper(q,y,[0,0,0]),bb=helper(q,y,[0,0,1]);assert(aa.eq(y.sub(one).mul(y.pow(2).add(y).sub(one))),'B0 equal');assert(bb.eq(y.mul(y.sub(one))),'B0 distinct');A=aa;B=bb}
  else if(A.eq(B.mul(I(-1)))){let aa=helper(q,y,[0,0,0]),bb=helper(q,y,[0,0,1]);assert(aa.eq(bb.mul(y.mul(I(2)).sub(one))),'opposite ratio');let ell=[1,2].find(j=>!B.add(y.pow(j)).sub(one).eq(zero));A=A.add(y.pow(ell)).sub(one);B=B.add(y.pow(ell)).sub(one)}
  let pairs=[[0,1],[0,2],[1,2]],m=pairs.length;
  let ps=partitions(r);let ys=Array.from({length:m+1},(_,t)=>sum(ps.map(a=>{
    let e=pairs.filter(([i,j])=>a[i]===a[j]).length;
    return fall(q,1+Math.max(...a)).mul(A.pow(t*e)).mul(B.pow(t*(m-e)))
  })));
  assert(project(A,B,ys).eq(fall(q,r)),'exact projection');cnt++;
}
console.log('PASS rational anchor cases',cnt);
// Exhaustively verify helper factors and telescope in representative fields.
let F=0;for(let p of [7n,11n,13n])for(let v=1n;v<p;v++)for(let q=0n;q<p;q++) {
  let mod=x=>(x%p+p)%p;
  for(let s of [1n,2n,3n]){
    let M=p+Array.from({length:Number(p)},(_,i)=>BigInt(i)).find(i=>mod(q+(p+i+s)*v)===0n);
    for(let t=0n;t<=s;t++)assert(mod(q+(M+s)*v+t*v*v)===mod(t*v*v),'constraint');
  }
  for(let b=1n;b<=p/2n;b++){let a=1n,c=1n;for(let l=2n;l<=b;l++){let M=p+Array.from({length:Number(p)},(_,i)=>BigInt(i)).find(i=>mod(q+(p+i+1n)*v-(l-1n)*v*v)===0n);
    a=mod(a*(q+(M+1n)*v));c=mod(c*(q+(M+1n)*v+v*v))}
    assert(mod(a*b-c)===0n&&c!==0n,'unary telescope');F++}
}
console.log('PASS finite field unary/constraint cases',F);

// Verify clique recurrence over several small integer q,v via direct selected-edge enumeration.
function merge(a,S){let b=a.slice();if(S.length){let z=new Set(S.map(i=>b[i])),c=Math.min(...z);b=b.map(x=>z.has(x)?c:x)}
  let m=new Map;return b.map(x=>{if(!m.has(x))m.set(x,m.size);return m.get(x)})}
function join(a,b){let z=a;for(let c of new Set(b))z=merge(z,b.map((x,i)=>x===c?i:-1).filter(i=>i>=0));return z}
function add(M,a,v){let k=a.join(',');M.set(k,(M.get(k)||0n)+v)}
function read(k){return k===''?[]:k.split(',').map(Number)}
const binom=(n,r)=>r<0||r>n?0n:r===0?1n:binom(n-1,r-1)+binom(n-1,r);
function dp(k,mods,inside,q,v){let n=Math.max(1,...mods.map(x=>x[0])),C=[0n],A=Array.from({length:n+1},(_,s)=>(1n+v)**BigInt(s*(s-1)/2));for(let s=1;s<=n;s++){let c=A[s];for(let t=1;t<s;t++)c-=binom(s-1,t-1)*C[t]*A[s-t];C.push(c)}
 let d=Array.from({length:k},(_,i)=>i),M=new Map([[d.join(','),1n]]);
 for(let [i,j] of inside){let T=new Map(M);for(let [a,b] of M)add(T,merge(read(a),[i,j]),v*b);M=T}
 for(let [n,J] of mods){let L=[new Map([[d.join(','),1n]])];for(let t=1;t<=n;t++){let T=new Map;for(let s=1;s<=t;s++)for(let mask=0;mask<2**J.length;mask++){let S=J.filter((x,i)=>mask>>i&1),w=binom(t-1,s-1)*C[s]*(S.length?((1n+v)**BigInt(s)-1n)**BigInt(S.length):q);for(let [a,b] of L[t-s])add(T,merge(read(a),S),w*b)}L.push(T)}
 let T=new Map;for(let [a,b] of M)for(let [c,e] of L[n])add(T,join(read(a),read(c)),b*e);M=T
 }
 let z=0n;for(let [a,b] of M)z+=b*q**BigInt(new Set(read(a)).size);return z}
function brute(k,mods,inside,q,v){let E=inside.slice(),n=k;for(let [s,J] of mods){for(let i=0;i<s;i++){for(let j=0;j<i;j++)E.push([n+j,n+i]);for(let j of J)E.push([j,n+i])}n+=s}
 let z=0n;for(let mask=0;mask<2**E.length;mask++){let a=Array.from({length:n},(_,i)=>i),b=0;for(let j=0;j<E.length;j++)if(mask>>j&1){a=merge(a,E[j]);b++}z+=q**BigInt(new Set(a).size)*v**BigInt(b)}return z}
let tests=0;for(let k=0;k<=3;k++){let poss=[];for(let i=0;i<k;i++)for(let j=0;j<i;j++)poss.push([j,i]);for(let mask=0;mask<2**poss.length;mask++){let inside=poss.filter((x,i)=>mask>>i&1);
 for(let j=0;j<2**k;j++)for(let l=0;l<2**k;l++){let J=Array.from({length:k},(_,i)=>i).filter(i=>j>>i&1),K=Array.from({length:k},(_,i)=>i).filter(i=>l>>i&1),mods=[[2,J],[1,K]];
  for(let [q,v] of [[2n,1n],[-2n,2n],[3n,-1n]]){assert(dp(k,mods,inside,q,v)===brute(k,mods,inside,q,v),'clique component recurrence');tests++}
 }}}
console.log('PASS exact twin-cover component evaluations',tests);

// Exact valuation product projection using arbitrary signed baseline weights, including extra-color partitions.
function val(a,p){assert(!a.eq(zero),'zero valuation');let v=0,x=a.a<0n?-a.a:a.a,y=a.b;while(x%p===0n){v++;x/=p}while(y%p===0n){v--;y/=p}return v}
function vp(q,y,s,H,records,p){let v=y.sub(one),M=10;while(true){let a=q.add(I(M+s).mul(v)),ws=Array.from({length:s+1},(_,j)=>a.add(I(j).mul(v.pow(2))));if(ws.every(w=>!w.eq(zero))&&val(ws[0],p)>0&&ws.slice(1).every(w=>val(w,p)===0)){let products=new Map;function gen(j,h,P){if(j===s){let z=P.mul(ws[j].pow(h));products.set(z.a+'/'+z.b,z);return}for(let i=0;i<=h;i++)gen(j+1,h-i,P.mul(ws[j].pow(i)))}gen(0,H,one);
 let ps=[...products.values()],D=ps.length,ys=Array.from({length:D},(_,b)=>sum(records.map(([indices,W])=>W.mul(indices.reduce((z,j)=>z.mul(ws[j].pow(b)),one)))));
 let mat=ys.map((z,b)=>[...ps.map(P=>P.pow(b)),z]);for(let i=0;i<D;i++){let j=i;while(j<D&&mat[j][i].eq(zero))j++;assert(j<D,'full interpolation rank');[mat[i],mat[j]]=[mat[j],mat[i]];let c=mat[i][i];mat[i]=mat[i].map(x=>x.div(c));for(j=0;j<D;j++)if(j!==i){let d=mat[j][i];mat[j]=mat[j].map((x,k)=>x.sub(d.mul(mat[i][k])))}}
 let got=sum(ps.map((P,i)=>val(P,p)===0?mat[i][D]:zero)),expected=sum(records.filter(([js,W])=>js.every(j=>j>0)).map(([js,W])=>W));assert(got.eq(expected),'valuation-separated exact projection');return}M++}}
let proj=0;for(let [q,y] of [[I(-2),I(2)],[new R(-5,2),I(2)],[I(0),I(-3)],[I(0),I(2)],[new R(7,8),new R(1,2)],[new R(2,3),new R(-2,3)],[I(-1),I(0)]])for(let s=1;s<=3;s++) {
 let H=2,records=[];for(let i=0;i<=s;i++)for(let j=0;j<=s;j++)records.push([[i,j],I((i+2)*(j+3)*(i%2?1:-1))]);vp(q,y,s,H,records,7n);proj++
}
console.log('PASS deterministic valuation product projections',proj);
