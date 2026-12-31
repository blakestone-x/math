
function pop(x){let n=0;for(;x;x&=x-1)n++;return n}
function comps(a,del){let rem=((1<<a.length)-1)^del,c=0;while(rem){let q=rem&-rem;rem^=q;c++;while(q){let b=q&-q;q^=b;let i=31-Math.clz32(b),nb=a[i]&rem;q|=nb;rem^=nb;}}return c}
function graph(n,es){let a=Array(n).fill(0);for(let[u,v]of es){a[u]|=1<<v;a[v]|=1<<u}return a}
let stat={F:0,toughF:0,A:0,lift:0,cuts:0,tight:0,mandatory:0,witness:0};
function run(lengths){
 let n=2+lengths.reduce((a,b)=>a+b),external=n-2,paths=[],ends=[],base=[[0,1]];
 let z=2;for(let len of lengths){let p=[];for(let j=0;j<len;j++)p.push(z++);paths.push(p);ends.push(p[0],p[len-1]);for(let j=1;j<len;j++)base.push([p[j-1],p[j]])}
 for(let code=0;code<3**external;code++){
  let es=base.slice(),cross=[],q=code;
  for(let v=2;v<n;v++){let mask=1+q%3;q=Math.floor(q/3);for(let u=0;u<2;u++)if(mask>>u&1){cross.push([u,v]);es.push([u,v]);}}
  stat.F++;let a=graph(n,es),ok=true;
  for(let d=0;d<(1<<n);d++){let c=comps(a,d);if(c>1&&pop(d)<c){ok=false;break}}
  if(!ok)continue;stat.toughF++;
  let witnesses=new Map();
  for(let[u,v]of cross){let a2=a.slice();a2[u]^=1<<v;a2[v]^=1<<u;for(let d=1;d<(1<<n);d++){if(comps(a2,d)===pop(d)+1){witnesses.set(u*n+v,d);break}}}
  for(let b0 of ends)if(a[0]>>b0&1)for(let b1 of ends)if(a[1]>>b1&1){
   stat.A++;
   let anchors=new Set([b0, n+b1]);let t=2;let e2=[],lift=(u,v,full)=>{for(let i=0;i<t;i++)for(let j=0;j<t;j++)if(full||i==j)e2.push([u*t+i,v*t+j]);};
   for(let v=0;v<n;v++)e2.push([2*v,2*v+1]);for(let[u,v]of base)lift(u,v,true);for(let[u,v]of cross)lift(u,v,anchors.has(u*n+v));
   let b=graph(n*t,e2);stat.lift++;
   for(let d=0;d<(1<<(n*t));d++){let c=comps(b,d);if(c>1){stat.cuts++;if(pop(d)<t*c)throw Error('cut');if(pop(d)==t*c)stat.tight++}}
   for(let[u,v]of cross){let key=u*n+v;if(anchors.has(key)||!witnesses.has(key))continue;for(let i=0;i<t;i++){
    stat.mandatory++;let d0=witnesses.get(key),d=0;for(let w=0;w<n;w++)if(d0>>w&1)d|=3<<(2*w);d|=1<<(2*u+(1-i));let b2=b.slice(),x=2*u+i,y=2*v+i;b2[x]^=1<<y;b2[y]^=1<<x;let c=comps(b2,d);if(c<2||pop(d)>=t*c)throw Error('witness');stat.witness++;
   }}
  }
 }
}
run([2,2]);run([2,3]);console.log(JSON.stringify(stat));
