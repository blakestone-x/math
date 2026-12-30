const compose=(a,b)=>b.map(x=>a[x]);
function perms(n){let out=[];function rec(a,left){if(!left.length){out.push(a);return;}for(let i=0;i<left.length;i++)rec([...a,left[i]],left.filter((_,j)=>j!==i))}rec([],Array.from({length:n},(_,i)=>i));return out;}
let reports=[];for(let n=2;n<=6;n++){
let pp=perms(n),map=new Map(pp.map((p,i)=>[p.join(","),i])),k=pp.length,id=pp[0],sign=p=>p.reduce((s,x,i)=>s+p.slice(i+1).filter(y=>y<x).length,0)%2;let sw=(i,j)=>{let p=id.slice();[p[i],p[j]]=[p[j],p[i]];return p};
let tau=sw(0,1),gens=[[tau,tau]],blockChecks=0;
function blockOut(seq,bits){let p=id,q=id;for(let i=0;i<seq.length;i++){if((bits>>i)&1)p=compose(seq[i],p);else q=compose(seq[i],q)}return [p,q]}
for(let i=2;i<n;i++){let sig=sw(1,i);for(let [a,b] of [[tau,sig],[sig,tau]]){let seq=[a,b,a,b,a,b],out=new Set();for(let bits=0;bits<64;bits++){out.add(blockOut(seq,bits).map(p=>p.join(",")).join(";"));blockChecks++};let g=compose(b,a);for(let pr of [[g,id],[id,g],[id,id]])if(!out.has(pr.map(p=>p.join(",")).join(";")))throw Error("block");gens.push([g,id],[id,g]);}}
let trans=gens.map(([a,b])=>[pp.map(p=>map.get(compose(a,p).join(","))),pp.map(p=>map.get(compose(b,p).join(",")))]);
let dist=new Int16Array(k*k);dist.fill(-1);dist[0]=0;let queue=new Int32Array(k*k),tail=1,max=0;
for(let j=0;j<tail;j++){let pos=queue[j],a=Math.floor(pos/k),b=pos%k;for(let [x,y] of trans){let t=x[a]*k+y[b];if(dist[t]===-1){dist[t]=dist[pos]+1;if(dist[t]>max)max=dist[t];queue[tail++]=t}}}
let signs=pp.map(sign),suffixChecks=0;for(let a=0;a<k;a++)for(let b=0;b<k;b++){
if((dist[a*k+b]>=0)!==(signs[a]===signs[b]))throw Error("reach");
let L=n%2===0?1:2,def=(signs[a]^signs[b])!==(L%2)?1:0;
let U=id,V=id;for(let s=0;s<L;s++){if(s===0&&def){}else U=compose(tau,U);}
let x=map.get(compose(U,pp[a]).join(",")),y=map.get(compose(V,pp[b]).join(","));
if(dist[x*k+y]<0)throw Error("suffix");suffixChecks++;
}
reports.push({n,k,reachable:tail,max,blockChecks,suffixChecks});}console.log(JSON.stringify(reports,null,2));
