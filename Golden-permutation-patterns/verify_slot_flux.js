"use strict";
// Exact adjacent-move theorem by direct pattern sets; Node, no packages.
function std(w){const order=w.slice().sort((a,b)=>a-b);return w.map(x=>String.fromCharCode(65+order.indexOf(x))).join('');}
function subsets(p,cb){for(let m=0;m<2**p.length;m++){const w=p.filter((v,i)=>m&(1<<i));cb(std(w),m,w);}}
function patterns(p){let C=new Set();subsets(p,s=>C.add(s));return C;}
function ins(s,j){return s.slice(0,j)+String.fromCharCode(65+s.length)+s.slice(j);}
function profile(A,n){let h=new Array(n+1).fill(0);for(const s of A)h[s.length]++;return h;}
function test(p,g){const m=p.length,n=m+1;
 const q=[...p.slice(0,g),n,...p.slice(g)];
 const h=g===m?0:g+1,qp=[...p.slice(0,h),n,...p.slice(h)];
 const A=profile(patterns(q),n),B=profile(patterns(qp),n),d=B.map((v,k)=>v-A[k]),C=patterns(p),out=new Array(n+1).fill(0);
 if(g===m){
   for(const s of C){out[s.length+1]+=Number(!C.has(ins(s,0)))-Number(!C.has(ins(s,s.length)));}
 }else{
   for(const s of patterns(q.filter(v=>v!==p[g])))C.add(s);
   const I=new Map();
   subsets(p,(s,mask)=>{if(mask&(1<<g)){
     let i=0;for(let j=0;j<g;j++)if(mask&(1<<j))i++;
     I.set(s,(I.get(s)||0)|1<<i);
   }});
   for(const [s,bits] of I){for(let l=0;l<s.length;l++){
      if(!(bits&(1<<l))||(l>0&&(bits&(1<<(l-1)))))continue;
      let r=l;while(bits&(1<<(r+1)))r++;
      out[s.length+1]+=Number(!C.has(ins(s,r+1)))-Number(!C.has(ins(s,l)));
   }}
 }
 if(String(d)!==String(out))throw Error('mismatch '+p+' gap '+g+': '+d+' vs '+out);
}
let checked=0;
function perms(p,v){if(!v.length){for(let j=0;j<=p.length;j++){test(p,j);checked++;}return;}
for(const x of v)perms([...p,x],v.filter(y=>y!==x));}
for(let m=1;m<=6;m++)perms([],Array.from({length:m},(_,i)=>i+1));
console.log('literal per-length directed slot-edge checks',checked);
