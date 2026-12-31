
"use strict";
function ok(a,s){if(!a)throw Error(s)}
function prime(n){if(n<2)return false;for(let q=2;q*q<=n;q++)if(n%q===0)return false;return true}
function setup(B,L){let p=Math.max(L,2)+1;while(!prime(p))p++;let M=2*p,C=2*B+1,R=C+B+1,al=i=>2*R*i,I=[...Array.from({length:Math.max(0,L-2)},(_,i)=>i+3),p,2*p];return {B,L,p,M,C,R,al,I}}
function meet(x,y,u,v){return x<=v&&u<=y}
function tags(al,C,m){return Array.from({length:m},(_,i)=>al(i)+(i===m-1?0:C))}
function check(B,L){let {p,M,C,R,al,I}=setup(B,L),groups=Array.from({length:M},(_,i)=>[al(i),al(i)+C+B]),ac=0,bc=0,mc=0;
for(let s=0;s<=al(M-1);s++){ok(groups.filter(([lo,hi])=>meet(s,s+C+B,lo,hi)).length<=1,"A interval");ac++}
let global=2+I.reduce((s,m)=>s+m-1,0);ok(global>=3*p&&global>M,"global length");
for(let m of I){let bands=tags(al,C,m).map(t=>[t,t+B]);for(let mm of I){for(let h=0;h<mm;h++){let ts=Array.from({length:mm},(_,i)=>al(i)+((i+h)%mm?C:0)),hit=m%mm===0&&bands.every(([lo,hi])=>ts.some(s=>meet(s,s+B,lo,hi)));ok(hit===(m===mm&&h===1),"main offset isolation");mc++}
for(let s=1;s<C;s++)for(let par=0;par<2;par++){let period=mm*(mm%2?2:1),ts=Array.from({length:period},(_,i)=>al(i%mm)+((i+par)%2?s:C-s)),hit=m%period===0&&bands.every(([lo,hi])=>ts.some(x=>meet(x,x+B,lo,hi)));ok(!hit,"B secondary parity");bc++}}}
return [ac,bc,mc]}
function canon(a){let r=a;for(let i=1;i<a.length;i++){let s=a.slice(i).concat(a.slice(0,i));if(s.join(",")<r.join(","))r=s}return r.join(",")}
function primitive(a){for(let d=1;d<=a.length;d++)if(a.length%d===0&&a.every((x,i)=>x===a[i%d]))return canon(a.slice(0,d));throw Error("primitive")}
function testInvert(B,L){let {p,I,al,C}=setup(B,L),W=[];for(let n=1;n<=L;n++){W.push(Array(n).fill(B));if(n>1)W.push(Array.from({length:n},(_,i)=>(i*3+n)%(B+1)));W.push(Array.from({length:n},(_,i)=>(i+n)%(B+1)));W.push(Array.from({length:n},(_,i)=>i%2&&B?1:0))}
let Cts=new Map(),evals=0;for(let m of I){let mtags=tags(al,C,m),D=new Map();for(let a of W){let n=a.length;if(m%n)continue;for(let s=0;s<n;s++){let exp=Array.from({length:m},(_,i)=>mtags[i]+a[(i+s)%n]).sort((a,b)=>a-b),dec=[];for(let i=0;i<m;i++){let t=mtags[i],hits=exp.filter(e=>e>=t&&e<=t+B);ok(hits.length===1,"decode");dec.push(hits[0]-t)}let g=primitive(dec);D.set(g,(D.get(g)||0)+1);evals++}}Cts.set(m,D)}
Cts.set(1,Cts.get(p));if(L>=2)Cts.set(2,Cts.get(2*p));
let N=new Map(),G=new Set(W.map(primitive));for(let g of G)for(let n=1;n<=L;n++){let t=Cts.get(n).get(g)||0;for(let d=1;d<n;d++)if(n%d===0)t-=d*(N.get(g+"|"+d)||0);ok(t>=0&&t%n===0,"inversion");N.set(g+"|"+n,t/n);ok(t/n===W.filter(a=>a.length===n&&primitive(a)===g).length,"multiplicity")}
return evals}
let counts=[0,0,0,0],runs=0;for(let B of [0,1,2,3,5])for(let L=1;L<=12;L++){let x=check(B,L);for(let i=0;i<3;i++)counts[i]+=x[i];counts[3]+=testInvert(B,L);runs++}
console.log(JSON.stringify({runs,counts,labels:["AsecondaryIntervalTests","BsecondaryParityCycleTests","mainOffsetPairBandTests","decodedProductPolynomials"],pass:true}));

