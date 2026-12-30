function run(){
const chk=(x,m)=>{if(!x)throw Error(m)};
const pop=x=>{let n=0;while(x){x&=x-1;n++}return n};
function linrank(xs){let p=[];for(let x of xs){while(x){let i=31-Math.clz32(x);if(p[i])x^=p[i];else{p[i]=x;break}}}return p.filter(Boolean).length}
function list(mask,N){let r=[];for(let i=0;i<N;i++)if(mask>>i&1)r.push(i);return r}
function mask(xs){return xs.reduce((a,x)=>a|(1<<x),0)}
function fac(n){let x=1;while(n)x*=n--;return x}
function degree(f){return 31-Math.clz32(f)}
function mod(a,f){while(a&&degree(a)>=degree(f))a^=f<<(degree(a)-degree(f));return a}
function mul(a,b,f){let r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1}return mod(r,f)}
function power(a,n,f){let r=1;while(n){if(n&1)r=mul(r,a,f);a=mul(a,a,f);n>>=1}return r}
const fs=[3,7,11,13,19,25,31];
function identity(k){return Array.from({length:1<<k},(_,x)=>x)}
function matrix(k,cols){return identity(k).map(x=>cols.reduce((y,c,i)=>y^((x>>i&1)?c:0),0))}
function gf(k,f,p){return identity(k).map(x=>mul(x,power(2,p,f),f))}
const fixtures=[[1,'I',identity(1)],[2,'I',identity(2)],[2,'C3',matrix(2,[2,3])],[3,'I',identity(3)],[3,'C3+1',matrix(3,[2,3,4])],[3,'C7',gf(3,11,1)],[4,'I',identity(4)],[4,'C3+1+1',matrix(4,[2,3,4,8])],[4,'C3+C3',matrix(4,[2,3,8,12])],[4,'C5',gf(4,19,3)],[4,'C7+1',matrix(4,[2,4,3,8])],[4,'C15',gf(4,19,1)]];
let comparisons=0,totals=[];
for(const [k,name,g] of fixtures){
const N=1<<k;let m=1,h=g.slice();while(h.some((x,i)=>x!==i)){h=h.map(x=>g[x]);m++;chk(m<100,'order')}
const divisors=Array.from({length:m},(_,i)=>i+1).filter(d=>m%d===0);
const aa=fs.map(f=>{let ct=0;for(let x=0;x<N;x++){let z=0,y=x;for(let j=0;j<=degree(f);j++,y=g[y])if(f>>j&1)z^=y;if(!z)ct++}return Math.log2(ct)/degree(f)});
chk(aa.every(Number.isInteger)&&aa.reduce((a,x,i)=>a+x*degree(fs[i]),0)===k,'types');
function types(s){let out=[];function rec(j,left,ns){if(j===divisors.length){if(!left)out.push(ns);return}let d=divisors[j];for(let n=0;n*d<=left;n++)rec(j+1,left-n*d,[...ns,n])}rec(0,s,[]);return out}
function mult(ns){return fs.map(f=>ns.reduce((a,n,i)=>a+(power(2,divisors[i],f)===1?n:0),0))}
function cent(ns){return ns.reduce((a,n,i)=>a*divisors[i]**n*fac(n),1)}
function inj(bs){let a=1;for(let j=0;j<fs.length;j++){if(bs[j]>aa[j])return 0;for(let i=0;i<bs[j];i++)a*=2**(degree(fs[j])*aa[j])-2**(degree(fs[j])*i)}return a}
function plus(a,b){return a.map((x,i)=>x+b[i])}
const triv=[1,0,0,0,0,0,0];
const inds=[];for(let z=0;z<1<<N;z++){if(z&1||pop(z)>k)continue;let xs=list(z,N);if(linrank(xs)===xs.length)inds.push(xs)}
const stable=inds.filter(xs=>mask(xs.map(x=>g[x]))===mask(xs));
function canon(xs){return Math.min(...xs.map(a=>mask(xs.map(x=>x^a))))}
const classes={};for(const xs of inds){if(xs.length<2)continue;let key=canon([0,...xs]);classes[key]=list(key,N).filter(x=>x!==0)}
let sumL=0,sumB=0,sumC=0;
for(let s=0;s<=k;s++){
let a=types(s).reduce((r,z)=>r+inj(mult(z))/cent(z),0),b=stable.filter(xs=>xs.length===s).length;
chk(a===b,'L '+name+' '+s+' '+a+' '+b);comparisons++;sumL+=(-1)**(k-s)*a;
if(s<k){a=types(s).reduce((r,z)=>r+inj(plus(mult(z),triv))/cent(z),0);b=0;for(let x=1;x<N;x++)if(g[x]===x)for(const ys of stable)if(ys.length===s&&linrank([x,...ys])===s+1)b++;chk(a===b,'B '+name+' '+s);comparisons++;sumB+=(-1)**(k-1-s)*a}
}
for(let t=3;t<=k+1;t++)for(let s=0;s<=k+1-t;s++){
let a=0,b=0;
for(const z of types(t))for(const w of types(s)){let bs=plus(mult(z),mult(w));bs[0]--;a+=inj(bs)/(cent(z)*cent(w))}
for(const [key,xs] of Object.entries(classes))if(xs.length===t-1&&canon([0,...xs.map(x=>g[x])])===Number(key))for(const ys of stable)if(ys.length===s&&linrank([...xs,...ys])===t-1+s)b++;
chk(a===b,'C '+name+' '+t+' '+s+' '+a+' '+b);comparisons++;sumC+=(-1)**(k+1-t-s)*a;
}
totals.push({k,name,m,aa,sumL,sumB,sumC});
}
console.log(JSON.stringify({comparisons,totals}));
}
run();
