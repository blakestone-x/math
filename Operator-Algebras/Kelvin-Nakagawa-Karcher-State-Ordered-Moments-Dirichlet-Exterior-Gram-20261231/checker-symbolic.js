
let N=4; // independent weight variables; unused weight is 1 - sum over labels in the word
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function rational(a,b=1n){if(a===0n)return [0n,1n];let g=gcd(a,b);if(b<0n)g=-g;return[a/g,b/g]}
const plus=(a,b)=>rational(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),times=(a,b)=>rational(a[0]*b[0],a[1]*b[1]);
const key=(a)=>a.join(','), zkey=key(Array(N).fill(0));
const c=(n,d=1)=>new Map([[zkey,rational(BigInt(n),BigInt(d))]]);
const zero=c(0), one=c(1);
function add(a,b){let v=new Map(a);for(let[k,r]of b){let t=plus(v.get(k)||[0n,1n],r);if(t[0])v.set(k,t);else v.delete(k)}return v}
function mul(a,b){let v=new Map();for(let[k,r]of a)for(let[l,s]of b){let x=key(k.split(',').map((n,i)=>+n+ +l.split(',')[i]));let t=plus(v.get(x)||[0n,1n],times(r,s));if(t[0])v.set(x,t);else v.delete(x)}return v}
const neg=a=>mul(c(-1),a),sub=(a,b)=>add(a,neg(b));
const p=Array.from({length:N},(_,i)=>new Map([[key(Array.from({length:N},(_,j)=>+(i===j))),[1n,1n]]]));
const pool=new Map([['',one]]);
function splits(w,k){let out=[];if(k===1)return[[w]];for(let t=1;t<=w.length-k+1;t++)for(let tail of splits(w.slice(t),k-1))out.push([w.slice(0,t),...tail]);return out}
function m(w){if(pool.has(w))return pool.get(w);let n=w.length,res=mul(p[+w[0]],m(w.slice(1)));let ids=[...new Set(w.split(''))].map(Number),rem=ids.reduce((a,i)=>sub(a,p[i]),one);
function D(i,w){return i===+w[0]?sub(m(w),m(w.slice(1))):m(w)}
for(let k=2;k<=n;k++){let s=zero;for(const blocks of splits(w,k)){let b=mul(rem,blocks.reduce((a,w)=>mul(a,D(-1,w)),one));for(let i of ids)b=add(b,mul(p[i],blocks.reduce((a,w)=>mul(a,D(i,w)),one)));s=add(s,b)}res=add(res,mul(c((-1)**k,k),s))}pool.set(w,res);return res}
function fmt(x){return [...x].sort((a,b)=>a[0].localeCompare(b[0])).map(([k,[n,d]])=>(n>=0n?'+':'-')+(n<0n?-n:n).toString()+(d===1n?'':'/'+d)+k.split(',').map((v,i)=>v==='0'?'':('pqrs'[i]+(v==='1'?'':'^'+v))).join('')).join('')||'0'}

function eq(a,b,label){let d=sub(a,b);if([...d.values()].some(x=>x[0]!==0n))throw Error(label+": "+fmt(d))}
function sym(w){let n=w.length,out=one;for(let i=0;i<N;i++){let k=[...w].filter(x=>+x===i).length;for(let j=0;j<k;j++)out=mul(out,add(p[i],c(j)))}for(let j=2;j<=n;j++)out=mul(out,c(1,j));return out}
function fourth(w){
 let ids=[...new Set(w.split(''))].map(Number),counts=ids.map(i=>[...w].filter(x=>+x===i).length);
 if(ids.length===1||ids.length===4||counts.includes(3))return sym(w);
 if(ids.length===2){let [a,b]=ids.map(i=>p[i]),ab=mul(a,b),base=mul(ab,ab),term;
   if(w[0]===w[1])term=add(base,mul(ab,add(one,add(a,b))));
   else if(w[0]===w[3])term=add(base,mul(c(2),ab));
   else term=add(base,mul(c(2),mul(ab,add(a,b))));
   return mul(c(1,24),term)}
 let i=ids[counts.indexOf(2)],pos=[...w].map((x,k)=>+x===i?k:-1).filter(k=>k>=0).join('');
 let vals=ids.map(i=>p[i]),prod=vals.reduce(mul,one),d=pos==='01'||pos==='23'?1:pos==='02'||pos==='13'?2:0;return mul(c(1,24),mul(prod,add(p[i],c(d))))
}
let counts=[0,0,0,0,0];
function test(w,n){if(w.length===n){eq(m(w),n===4?fourth(w):sym(w),"word "+w);counts[n]++;return}
 for(let j=0;j<N;j++)test(w+j,n)}
for(let n=1;n<=4;n++)test('',n);
let a=p[0],b=p[1],r=mul(mul(a,b),sub(sub(one,a),b));
eq(sub(m('0110'),m('1100')),mul(c(1,24),r),'cyclic discrepancy');
eq(sub(add(m('0110'),m('1001')),add(m('0101'),m('1010'))),mul(c(1,6),r),'commutator adjoint-square');
console.log(JSON.stringify({counts:counts.slice(1),words:counts.reduce((a,b)=>a+b,0),memo:pool.size,cyclicDiscrepancy:true,commutatorSquare:true,status:"PASS"}));
let edges=[];for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)edges.push([i,j]);
function comm(i,j,k,l){return sub(add(m(''+j+i+k+l),m(''+i+j+l+k)),add(m(''+j+i+l+k),m(''+i+j+k+l)))}
function oriented(e,T){let [i,j,k]=T;if(e[0]===i&&e[1]===j)return 1;if(e[0]===j&&e[1]===k)return 1;if(e[0]===i&&e[1]===k)return -1;return 0}
let tri=[];for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)for(let k=j+1;k<N;k++)tri.push([i,j,k]);
for(let e of edges)for(let f of edges){let expected=zero;for(let T of tri){let s=oriented(e,T)*oriented(f,T);if(s)expected=add(expected,mul(c(s,6),T.map(i=>p[i]).reduce(mul,one)))}// omitted labels correction for same edge: symbolic unassigned weights in d≥4
 if(e[0]===f[0]&&e[1]===f[1]){let rem=p.reduce(sub,one);expected=add(expected,mul(c(1,6),mul(mul(p[e[0]],p[e[1]]),rem)))}
 eq(comm(...e,...f),expected,"gram "+e+" "+f)}
console.log(JSON.stringify({edgePairs:edges.length**2,triangles:tri.length,status:"PASS"}));
