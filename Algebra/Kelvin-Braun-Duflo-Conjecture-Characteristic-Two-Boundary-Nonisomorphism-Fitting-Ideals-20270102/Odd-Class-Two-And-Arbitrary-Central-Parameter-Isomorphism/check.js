// Exact finite diagnostic for odd-characteristic class-two PBW correction.
// Specialized alternating matrices over finite fields only; not a proof.
let seed=20270102;function rnd(n){seed=(1664525*seed+1013904223)>>>0;return seed%n}
let p=3,m=4,B;
function mod(a){return (a%p+p)%p}
function inv(a){for(let j=1;j<p;j++)if(mod(j*a)===1)return j;throw Error('not unit')}
function add(P,e,c){let key=e.join(','),v=mod((P.get(key)||0)+c);if(v)P.set(key,v);else P.delete(key)}
function addPoly(P,Q,c=1){for(let [key,v]of Q)add(P,key.split(',').map(Number),c*v);return P}
function mon(e,c=1){let P=new Map();add(P,e,c);return P}
function partial(P,i){let R=new Map();for(let[key,c]of P){let e=key.split(',').map(Number);if(e[i]){let a=e[i]--;add(R,e,c*a)}}return R}
function scale(P,k){let R=new Map();return addPoly(R,P,k)}
function mul(P,Q){let R=new Map();for(let[key,c]of P)for(let[k,d]of Q){let a=key.split(',').map(Number),b=k.split(',').map(Number);add(R,a.map((v,i)=>v+b[i]),c*d)}return R}
function linear(c){let P=new Map();c.forEach((a,i)=>{let e=Array(m).fill(0);e[i]=1;add(P,e,a)});return P}
function expFactor(P,i,j,a){let R=new Map(P),term=P;for(let h=1;h<p;h++){term=scale(partial(partial(term,i),j),mod(a*inv(h)));addPoly(R,term);if(!term.size)break}return R}
function T(P,sgn=1,reverse=false){let pairs=[];for(let i=0;i<m;i++)for(let j=0;j<i;j++)pairs.push([i,j]);if(reverse)pairs.reverse();for(let[i,j]of pairs)P=expFactor(P,i,j,sgn*B[i][j]*inv(2));return P}
// Direct word-bubbling normal ordering: independent of the correction operator.
function pbwLeft(P,c){
 let R=new Map();
 for(let[key,d]of P){
  let e=key.split(',').map(Number),w=[];
  for(let i=0;i<m;i++)for(let h=0;h<e[i];h++)w.push(i);
  for(let i=0;i<m;i++)if(c[i]){
   let word=[i,...w],a=d*c[i],pos=0;
   while(pos+1<word.length&&word[pos]>word[pos+1]){
    let j=word[pos+1],q=word.slice();q.splice(pos,2);
    let f=Array(m).fill(0);q.forEach(k=>f[k]++);add(R,f,a*B[i][j]);
    [word[pos],word[pos+1]]=[word[pos+1],word[pos]];pos++;
   }
   let f=Array(m).fill(0);word.forEach(k=>f[k]++);add(R,f,a)
  }
 }
 return R
}
function dot(a,b){return mod(a.reduce((s,v,i)=>s+v*b[i],0))}
function D(P,i){let R=new Map();for(let j=0;j<m;j++)addPoly(R,partial(P,j),B[i][j]);return R}
function equal(A,C){if(A.size!==C.size)return false;for(let[k,v]of A)if(C.get(k)!==v)return false;return true}
function assert(x,msg){if(!x)throw Error(msg)}
let checks=0,fixtures=0,highDegree=0,terms=0;
for(p of [3,5,7]){
 for(let trial=0;trial<70;trial++){
  // rank at most two, radical computed by solving both independent linear equations.
  let u=[1,0,rnd(p),rnd(p)],v=[0,1,rnd(p),rnd(p)];
  B=u.map((a,i)=>u.map((b,j)=>mod(a*v[j]-v[i]*b)));
  let c=[mod(-u[2]),mod(-v[2]),1,0],d=[mod(-u[3]),mod(-v[3]),0,1];
  assert(!dot(c,u)&&!dot(c,v)&&!dot(d,u)&&!dot(d,v),'radical');
  let f=new Map();
  for(let h=0;h<3;h++){let e=Array.from({length:m},()=>rnd(2*p+2));if(e.reduce((a,b)=>a+b,0)>=p)highDegree++;add(f,e,1+rnd(p-1))}
  let q=T(f);
  assert(equal(T(q,-1),f),'inverse');checks++;
  assert(equal(T(f,1,true),q),'factor order');checks++;
  for(let i=0;i<m;i++){assert(equal(T(D(f,i)),D(q,i)),'commutator');checks++}
  for(let l of [c,d]){
   assert(equal(T(mul(linear(l),f)),pbwLeft(q,l)),'radical intertwiner');checks++;
  }
  let pw=Array.from({length:m},()=>p*rnd(3));
  assert(equal(T(mul(mon(pw),f)),mul(mon(pw),q)),'power center linearity');checks++;
  // Products of radical linears in degrees reaching/exceeding p.
  let sf=mon(pw),uf=mon(pw);
  for(let j=0;j<p+1;j++){
   let l=j%2?c:d;
   sf=mul(linear(l),sf);uf=pbwLeft(uf,l);
  }
  assert(equal(T(sf),uf),'invariant monomial product');checks++;
  fixtures++;terms+=f.size+q.size+sf.size+uf.size;
 }
}
console.log(JSON.stringify({fixtures,checks,highDegree,terms,status:'PASS'}));
