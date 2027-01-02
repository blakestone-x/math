// Exact denominator-free central-parameter diagnostic over nonreduced/mixed-characteristic rings.
// Uses modular integer coefficients, direct PBW insertion, and triangular inverse.
let seed=20270102;function rnd(n){seed=(1664525*seed+1013904223)>>>0;return seed%n}
let q=9,m=3,B;
function mod(a){return (a%q+q)%q}
function inv(a){for(let j=1;j<q;j++)if(mod(j*a)===1)return j;throw Error("not unit")}
function add(P,e,c){let key=e.join(','),v=mod((P.get(key)||0)+c);if(v)P.set(key,v);else P.delete(key)}
function addPoly(P,Q,c=1){for(let[key,v]of Q)add(P,key.split(',').map(Number),c*v);return P}
function mon(e,c=1){let P=new Map();add(P,e,c);return P}
function partial(P,i){let R=new Map();for(let[key,c]of P){let e=key.split(',').map(Number);if(e[i]){let a=e[i]--;add(R,e,c*a)}}return R}
function D(P,i){let R=new Map();for(let j=0;j<m;j++)addPoly(R,partial(P,j),B[i][j]);return R}
function xmul(P,i){let R=new Map();for(let[key,c]of P){let e=key.split(',').map(Number);e[i]++;add(R,e,c)}return R}
function L(P,i,sgn=1){return addPoly(xmul(P,i),D(P,i),sgn*inv(2))}
function mul(P,Q){let R=new Map();for(let[key,c]of P)for(let[k,d]of Q){let a=key.split(',').map(Number),b=k.split(',').map(Number);add(R,a.map((v,i)=>v+b[i]),c*d)}return R}
let unit=()=>mon(Array(m).fill(0));
function imageMon(e){let P=unit();for(let i=m-1;i>=0;i--)for(let j=0;j<e[i];j++)P=L(P,i);return P}
function Psi(P){let R=new Map();for(let[k,c]of P)addPoly(R,imageMon(k.split(',').map(Number)),c);return R}
function inversePsi(P){let rem=new Map(P),out=new Map();while(rem.size){let best=null,deg=-1;
 for(let k of rem.keys()){let d=k.split(',').map(Number).reduce((a,b)=>a+b,0);if(d>deg){deg=d;best=k}}
 let e=best.split(',').map(Number),a=rem.get(best);add(out,e,a);addPoly(rem,imageMon(e),-a)
 }return out}
function pbwInsert(P,i,right=false){let R=new Map();
 for(let[key,c]of P){let e=key.split(',').map(Number),w=[];for(let j=0;j<m;j++)for(let h=0;h<e[j];h++)w.push(j);
  let word=right?[...w,i]:[i,...w],pos=right?word.length-1:0;
  while(right?(pos>0&&word[pos-1]>word[pos]):(pos+1<word.length&&word[pos]>word[pos+1])){
   let j=right?pos-1:pos, f=Array(m).fill(0),s=word.slice();s.splice(j,2);s.forEach(k=>f[k]++);
   add(R,f,c*B[word[j]][word[j+1]]);[word[j],word[j+1]]=[word[j+1],word[j]];pos+=right?-1:1
  }
  let f=Array(m).fill(0);word.forEach(k=>f[k]++);add(R,f,c);
 }return R}
function pbwProduct(A,C){let R=new Map();for(let[k,c]of A){let e=k.split(',').map(Number),P=C;for(let i=m-1;i>=0;i--)for(let j=0;j<e[i];j++)P=pbwInsert(P,i);addPoly(R,P,c)}return R}
function equal(A,C){if(A.size!==C.size)return false;for(let[k,v]of A)if(C.get(k)!==v)return false;return true}
function assert(x,msg){if(!x)throw Error(msg)}
let fixtures=0,checks=0,annihilatorCenters=0,terms=0;
for(q of [9,15,25]){
 let d=q===25?5:3;
 for(let trial=0;trial<30;trial++){
  B=Array.from({length:m},()=>Array(m).fill(0));
  for(let i=0;i<m;i++)for(let j=0;j<i;j++){B[i][j]=d*rnd(q/d);B[j][i]=mod(-B[i][j])}
  // Make at least one entry nonzero.
  B[1][0]=d;B[0][1]=q-d;
  let f=new Map(),g=new Map();
  for(let h=0;h<3;h++){add(f,Array.from({length:m},()=>rnd(5)),1+rnd(q-1));add(g,Array.from({length:m},()=>rnd(4)),(q/d)*(1+rnd(d-1)))}
  if(!g.size)g=mon([1,1,1],q/d);assert(g.size>0,'nonzero torsion invariant');annihilatorCenters++;
  let psi=Psi(f);
  assert(equal(inversePsi(psi),f),'triangular inverse');checks++;
  for(let i=0;i<m;i++){
   assert(equal(Psi(pbwInsert(f,i)),L(psi,i)),'left');checks++;
   assert(equal(Psi(pbwInsert(f,i,true)),L(psi,i,-1)),'right');checks++;
   assert(!D(g,i).size,'annihilator central');checks++;
  }
  let b=inversePsi(g);
  for(let i=0;i<m;i++){assert(equal(pbwInsert(b,i),pbwInsert(b,i,true)),'actual center');checks++}
  assert(equal(Psi(pbwProduct(f,b)),mul(psi,g)),'central multiplier');checks++;
  fixtures++;terms+=f.size+g.size+psi.size+b.size;
 }
}
console.log(JSON.stringify({fixtures,checks,annihilatorCenters,terms,status:'PASS'}));
