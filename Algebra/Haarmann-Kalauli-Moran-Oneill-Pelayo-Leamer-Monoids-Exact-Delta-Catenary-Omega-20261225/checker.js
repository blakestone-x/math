// Independent executable regression for the finite profile graph algorithm.
// Usage node file.js. All arithmetic exact integers for these small fixtures.
function exact(gens,s){
 const min=Math.min(...gens),G=[true]; let run=1,z=0;
 while(run<min){z++;G[z]=gens.some(a=>z>=a&&G[z-a]);run=G[z]?run+1:0;}
 const C=z-min+1; // first endpoint of a full consecutive min-generator block
 function height(x){let j=0;while(x+j*s<C){if(!G[x+j*s])return j-1;j++;}return Infinity}
 const x0=Array.from({length:C},(_,i)=>i+1).find(x=>height(x)>=1),xf=Array.from({length:C},(_,i)=>i+1).find(x=>height(x)===Infinity);
 function red(x){let q=1;for(let u=1;u<x;u++)if(height(u)>=1&&height(x-u)>=1)q=Math.max(q,height(u)+height(x-u));return q;}
 const hf=Math.max(2,red(xf)+1),X=Math.max(2*(C+x0),xf+2*C),H=hf+1;
 let cmax=3,nProfiles=0,nGraphs=0,witness=null;
 function solve(types,maxB,swap){
  for(let B=1;B<=maxB;B++){
   const ts=types.filter(t=>t[0]<=B),R=ts.length,P=[];
   function rec(i,b,k){if(i===R){if(!b)P.push(k.slice());return}for(let n=0;n<=Math.floor(b/ts[i][0]);n++){k.push(n);rec(i+1,b-n*ts[i][0],k);k.pop()}}rec(0,B,[]);
   if(!P.length)continue;nProfiles+=P.length;
   const base=k=>k.reduce((v,a,i)=>v+a*ts[i][1],0),ray=k=>k.some((v,i)=>v&&ts[i][2]);
   const infos=P.map(k=>({k,b:base(k),r:ray(k),l:k.reduce((a,b)=>a+b,0)})),n=infos.length,mx=Math.max(...infos.map(p=>p.b)),edges=[];
   for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
    const a=infos[i],b=infos[j],beg=Math.max(a.b,b.b);let at=Infinity,tail=Infinity;
    // Enumerate common subprofiles; carry booleans for ray support in each residual/common part.
    function sub(k,ar,br,cr,count){
     if(k===R){
      const both=ar&&br;
      const ok=both||(!ar&&!br?a.b===b.b:!ar?a.b>=b.b:b.b>=a.b);
      if(!ok)return;const d=Math.max(a.l,b.l)-count;
      at=Math.min(at,d);if(cr||both)tail=Math.min(tail,d);return;
     }
     for(let q=0;q<=Math.min(a.k[k],b.k[k]);q++)
      sub(k+1,ar||Boolean(ts[k][2]&&(a.k[k]>q)),br||Boolean(ts[k][2]&&(b.k[k]>q)),cr||Boolean(ts[k][2]&&q),count+q);
    }
    sub(0,false,false,false,0);if(at<Infinity)edges.push({i,j,beg,at,tail});
   }
   for(let t=0;t<=mx+1;t++){
    const vs=infos.map((p,i)=>p.b===t||(p.r&&p.b<=t)?i:-1).filter(i=>i>=0);if(vs.length<2)continue;nGraphs++;
    let pass=false;
    for(let N=cmax;N<=Math.max(cmax,B);N++){
     const uf=Array.from({length:n},(_,i)=>i),find=a=>{while(uf[a]!==a)a=uf[a];return a};
     for(const e of edges){const d=t===e.beg?e.at:t>e.beg?e.tail:Infinity;if(d<=N)uf[find(e.i)]=find(e.j);}
     if(vs.every(i=>find(i)===find(vs[0]))){if(N>cmax){cmax=N;witness=swap?[t,B]:[B,t]}pass=true;break;}
    }
    if(!pass)throw Error("direct-step bound violated");
   }
  }
 }
 let ts=[];for(let x=1;x<=X;x++){const h=height(x);if(h<1)continue;ts.push([x,1,false]);const z=Math.max(2,red(x)+1);
 if(h===Infinity&&Number.isFinite(z))ts.push([x,z,true]);else for(let j=z;j<=h&&Number.isFinite(j);j++)ts.push([x,j,false]);}
 solve(ts,X,false);
 ts=[];for(let x=1;x<C;x++)if(height(x)>=1)ts.push([1,x,false]);ts.push([1,C,true]);
 for(let h=2;h<=H;h++)for(let x=1;x<C+x0;x++)if(height(x)>=h&&h>red(x))ts.push([h,x,false]);solve(ts,H,true);
 return {gens,s,C,x0,xf,hf,X,H,cmax,nProfiles,nGraphs,witness};
}
const fixtures=[[[2,3],1,3],[[3,4],1,4],[[3,5],1,4],[[3,5],2,4],[[4,5],1,5]];
for(const [g,s,want] of fixtures){const got=exact(g,s);if(got.cmax!==want)throw Error(JSON.stringify({got,want}));console.log(JSON.stringify(got));}
