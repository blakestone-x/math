"use strict";
function assert(x,m){if(!x)throw Error(m)}
function d(s){return "1".repeat(s.length)+"0"+s}
function unary(s,p){let q=p;while(q<s.length&&s[q]==="1")q++;if(q===s.length||s[q]!=="0")throw Error("unary");return [q-p,q+1]}
function pd(s,p){let [n,q]=unary(s,p);if(q+n>s.length)throw Error("truncated");return [s.slice(q,q+n),q+n]}
function base(T){let s=T.length/2;return "1".repeat(s)+"0"+T.map(([j,w])=>"1".repeat(j)+"0"+d(w)).join("")}
function pb(c){let [s,q]=unary(c,0);if(!s)throw Error("no state");let T=[];for(let i=0;i<2*s;i++){let [j,r]=unary(c,q);if(j<1||j>s)throw Error("dest");let [w,t]=pd(c,r);T.push([j,w]);q=t}if(q!==c.length)throw Error("trailing");return T}
function run(T,p){let j=1,w="";for(let x of p){const a=T[(j-1)*2+Number(x)];j=a[0];w+=a[1]}return w}
function special(m,c,p){let T=[[1,run(pb(c),p)],[1,d(c)+p]];for(let j=2;j<=m;j++)T.push([j,""],[j,""]);return T}
function identify(m,T){if(T.length!==2*m)return null;try{let [c,q]=pd(T[1][1],0),p=T[1][1].slice(q);if(pb(c).length===2*m)return null;if(base(special(m,c,p))===base(T))return [c,p]}catch{}return null}
function enc(m,T){const c=base(T);if(T.length!==2*m)return "000"+d(c);const z=identify(m,T);return z?"1"+d(z[0])+z[1]:"01"+c}
function dec(m,s){if(s.startsWith("000")){let [c,q]=pd(s,3),T=pb(c);if(q!==s.length||T.length===2*m)throw Error("wrong row");return T}if(s.startsWith("1")){let [c,q]=pd(s,1);if(pb(c).length===2*m)throw Error("wrong special");return special(m,c,s.slice(q))}if(s.startsWith("01")){let T=pb(s.slice(2));if(T.length!==2*m||identify(m,T))throw Error("wrong general");return T}throw Error("prefix")}
let machines=[];for(let s of [1,2]){let T=[];function rec(){if(T.length===2*s){machines.push(T.map(x=>x.slice()));return}for(let j=1;j<=s;j++)for(let w of ["","0","1"]){T.push([j,w]);rec();T.pop()}}rec()}
let seed=54321;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}for(let s of [3,4,5])for(let r=0;r<100;r++)machines.push(Array.from({length:2*s},()=>[1+rnd(s),["","0","1","01","10","11"][rnd(6)]]));
let inputs=[""];for(let n=1;n<=4;n++)for(let i=0;i<1<<n;i++)inputs.push(i.toString(2).padStart(n,"0"));
let rounds=0,comp=0;for(let m=1;m<=4;m++){let seenCode=new Map,seenSpec=new Map;for(let T of machines){const c=base(T),q=enc(m,T);assert(base(dec(m,q))===c,"roundtrip");if(seenCode.has(q))assert(seenCode.get(q)===c,"code collision");seenCode.set(q,c);rounds++;
 if(T.length!==2*m)for(let p of inputs){const U=special(m,c,p),b=enc(m,U);assert(b==="1"+d(c)+p,"special code");assert(base(dec(m,b))===base(U),"special roundtrip");assert(run(U,"0")===run(T,p),"output");assert(b.length+1===q.length+p.length-1,"strict one bit");let z=base(U);if(seenSpec.has(z))assert(seenSpec.get(z)===b,"bad identifier");seenSpec.set(z,b);comp++;}
}}
console.log(JSON.stringify({status:"PASS",baseTableRoundtrips:rounds,compiledDescriptionChecks:comp,targets:[1,2,3,4]},null,2));