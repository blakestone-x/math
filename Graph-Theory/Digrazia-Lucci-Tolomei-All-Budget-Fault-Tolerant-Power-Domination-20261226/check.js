console.log((()=>{

function pc(x){let c=0;while(x){x&=x-1;c++}return c}
function fortN(g){let n=g.length, out=[];for(let f=1;f<1<<n;f++){let ok=true,ne=f;for(let i=0;i<n;i++)if(!(f>>i&1)){let x=pc(g[i]&f);if(x===1){ok=false;break}if(x>0)ne|=1<<i}if(ok)out.push([f,ne])}return out}
function fromEdges(n,e){let g=Array(n).fill(0);for(let [i,j] of e){g[i]|=1<<j;g[j]|=1<<i}return g}
function spider(t,h,thick){let n=2*t+h.length,e=[];for(let i=0;i<t;i++)for(let j=0;j<t;j++)if(thick?i!==j:i===j)e.push([i,t+j]);for(let i=0;i<t;i++){for(let j=i+1;j<t;j++)e.push([t+i,t+j]);for(let j=0;j<h.length;j++)e.push([t+i,2*t+j])}for(let i=0;i<h.length;i++)for(let j=i+1;j<h.length;j++)if(h[i]>>j&1)e.push([2*t+i,2*t+j]);return fromEdges(n,e)}
function exact(g){let f=fortN(g),res=Array(g.length+2).fill(Infinity);res[0]=0;for(let s=0;s<1<<g.length;s++){let q=Math.min(...f.map(([_,ne])=>pc(s&ne)));for(let r=1;r<=q;r++)res[r]=Math.min(res[r],pc(s))}return res}
function subgraph(g,I){let vs=[];for(let i=0;i<g.length;i++)if(I>>i&1)vs.push(i);return vs.map(i=>vs.reduce((x,j,k)=>x|((g[i]>>j&1)<<k),0))}
function data(g){let r=0,mask=0;for(let i=0;i<g.length;i++)if(g[i]===0)r++;else mask|=1<<i;let H=subgraph(g,mask),a=H.length?exact(H):[0];return {r,h:H.length,a}}
function iso(q,r){if(q<=0||r<=1)return 0;if(q===1)return r-1;if(q===2)return r;return Infinity}
function gamma(d,q){return q<=0||!d.h?0:d.a[q]??Infinity}
function values(cap,bound,extras=[]){return [...new Set([...Array(Math.min(cap,bound)+1).keys(),...extras.filter(x=>x>=0&&x<=cap)])]}
function spiderSolve(t,h,thick,q){if(t===2)thick=false;let d=data(h),r=d.r,best=Infinity;for(let c=0;c<=Math.min(q,t);c++){let g=gamma(d,q-c);if(!isFinite(g))continue;for(let s of values(t,q+1,thick?[t-3,t-2,t-1,t]:[t-1,t]))for(let i of values(r,q,[r-1,r])){if(i<iso(q-c,r))continue;let x=g;if(!h.length){if(thick){if(c+Math.max(0,s-t+3)<q||c+s-(s>0?1:0)<q)continue}else if(c+Math.max(0,s-t+2)<q)continue;}else if(thick){if(c+Math.max(0,s-t+3)<q)continue;if(r&&c+Math.max(0,s-t+2)+(i===r?1:0)<q)continue;x=Math.max(x,q-c-i-s+(s>0?1:0));}else{if(r&&c+s+(i===r?1:0)<q)continue;x=Math.max(x,q-c-i-(s===t?1:0));}if(x<=d.h)best=Math.min(best,c+s+i+x)}}return best}
function join(g,h){let n=g.length,m=h.length;return [...g.map(x=>x|(((1<<m)-1)<<n)),...h.map(x=>(x<<n)|((1<<n)-1))]}
function joinSolve(g,h,q){let A=data(g),B=data(h);let gq=(d,x)=>gamma(d,x)+iso(x,d.r);let best=Infinity;for(let a=0;a<=Math.min(g.length,q);a++){let b=Math.max(0,q-a,gq(B,q-a));if(b>h.length)continue; // can increase b to satisfy gq(A,q-b)≤a
 for(let bb=b;bb<=Math.min(q,h.length);bb++)if(a>=gq(A,q-bb))best=Math.min(best,a+bb)
 if(b>q && a>=gq(A,0))best=Math.min(best,a+b)
}for(let b=0;b<=Math.min(h.length,q);b++){let a=Math.max(q,gq(A,q-b));if(a<=g.length&&b>=gq(B,q-a))best=Math.min(best,a+b)}return best}
let graphs=[];for(let n=0;n<=4;n++){let e=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)e.push([i,j]);for(let s=0;s<1<<e.length;s++)graphs.push(fromEdges(n,e.filter((_,i)=>s>>i&1)))}
let tests=0;for(let h of graphs)for(let t=2;t<=4;t++)if(h.length+2*t<=10)for(let thick of [false,true]){let g=spider(t,h,thick),ex=exact(g);for(let q=1;q<=g.length+1;q++){let v=spiderSolve(t,h,thick,q);if(v!==ex[q])return {fail:'spider',h,t,thick,q,expected:ex[q],v};tests++}}
let jt=0;for(let g of graphs)for(let h of graphs)if(g.length&&h.length&&g.length+h.length<=7){let ex=exact(join(g,h));for(let q=1;q<ex.length;q++){let v=joinSolve(g,h,q);if(v!==ex[q])return {fail:'join',g,h,q,expected:ex[q],v};jt++}}
return {tests,jt,graphs:graphs.length}

})());
