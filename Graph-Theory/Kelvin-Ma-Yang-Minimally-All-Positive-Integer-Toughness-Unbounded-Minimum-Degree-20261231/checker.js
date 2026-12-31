/* Exhaust all deletion subsets of five small base-core/path mixed lifts;
 * check exact toughness and matching-edge necessity. Node.js, no packages. */

function run(m,t) {
 const n=3*m*t, edges=[], mandatory=[];
 const idx=(v,i)=>v*t+i;
 function add(a,b,req=false){edges.push([a,b]);if(req) mandatory.push([a,b]);}
 function join(a,b,full,req=false){for(let i=0;i<t;i++)for(let j=0;j<t;j++)if(full||i===j)add(idx(a,i),idx(b,j),req);}
 for(let v=0;v<3*m;v++)for(let i=0;i<t;i++)for(let j=i+1;j<t;j++)add(idx(v,i),idx(v,j));
 for(let v=0;v<m;v++)for(let w=v+1;w<m;w++)join(v,w,true);
 for(let v=0;v<m;v++){let p=m+2*v,q=p+1;join(p,q,true);join(v,p,true);join((v+1)%m,q,false,true);}
 const all=(1<<n)-1,adj=Array(n).fill(0);
 for(const [a,b] of edges){adj[a]|=1<<b;adj[b]|=1<<a;}
 function pc(x){let r=0;while(x){x&=x-1;r++;}return r;}
 function cc(mask){let rem=all^mask,c=0;while(rem){let p=rem&-rem;c++;rem^=p;while(p){let bit=p&-p;p^=bit;let i=31-Math.clz32(bit),newb=adj[i]&rem;rem^=newb;p|=newb;}}return c;}
 let num=0, tight=0;
 for(let mask=0;mask<=all;mask++){let c=cc(mask);if(c>1){num++;if(pc(mask)<t*c)throw Error("nontough "+m+" "+t+" "+mask);if(pc(mask)===t*c)tight++;}}
 for(const [a,b] of mandatory){adj[a]^=1<<b;adj[b]^=1<<a;let found=false;for(let mask=0;mask<=all;mask++){let c=cc(mask);if(c>1&&pc(mask)<t*c){found=true;break;}}if(!found)throw Error("not mandatory");adj[a]^=1<<b;adj[b]^=1<<a;}
 return {m,t,n,cuts:num,tight,mandatory:mandatory.length};
}
console.log(JSON.stringify([run(2,1),run(2,2),run(2,3),run(3,1),run(3,2)],null,2));

