
function popc(v){let a=0;for(;v;v&=v-1)a++;return a;}
function cart(q, f, a=[],i=0){if(i===q.length){f(a);return}for(const x of q[i]){a.push(x);cart(q,f,a,i+1);a.pop()}}
function parts(k,d,f,a=[]){if(k===1){f([...a,d]);return}for(let n=0;n<=d;n++){a.push(n);parts(k-1,d-n,f,a);a.pop()}}
// Check a constructed witness on the literal loopless cubic kernel skeleton.
function audit(N,P,w,s,mask,need,q,dropped){
 const selected=new Set(), edges=[];
 const add=(u,v,isMatch)=>{
   edges.push([u,v]);
   if(isMatch){
     if(selected.has(u)||selected.has(v))throw Error("not a matching");
     selected.add(u);selected.add(v);
   }
 };
 const d=Array.from({length:32},(_,i)=>!!(mask>>i&1));
 for(let j=0;j<P.length;j++){
   const [u,v]=P[j], len=w[j], k=s[j];
   const l=i=>N+2*(k+i),r=i=>l(i)+1;
   if(!len){add(u,v,q[u]===j&&q[v]===j);continue;}
   if(!d[k])add(u,l(0),q[u]===j);
   if(!d[k+len-1])add(r(len-1),v,q[v]===j);
   for(let i=0;i<len;i++){
     if(!d[k+i])add(l(i),r(i),false);
     if(i+1<len&&!d[k+i]&&!d[k+i+1])add(r(i),l(i+1),i!==0||!dropped.includes(j));
   }
 }
 if(selected.size<2*need)throw Error("not enough safe edges");
 const p=Array.from({length:N+2*w.reduce((a,b)=>a+b,0)},(_,i)=>i);
 function rt(i){while(p[i]!==i)i=p[i];return i}
 for (const [u,v] of edges) if(selected.has(u)&&selected.has(v)){
   const a=rt(u),b=rt(v);if(a===b)throw Error("literal induced cycle");p[a]=b;
 }
}
function main(c,N,P){
 const D=c-1-N/2, opt=[];
 cart(Array.from({length:N},(_,u)=>[-1,...P.map(([v,w],j)=>v===u||w===u?j:-2).filter(x=>x>=0)]),q=>{
  let u=0;for(let i=0;i<N;i++)if(q[i]>=0)u|=1<<i;
  opt.push([q.slice(),u,popc(u)])
 });
 opt.sort((a,b)=>b[2]-a[2]);
 const all=Array.from({length:1<<D},(_,m)=>[m,popc(m)]).filter(([,k])=>k<6).sort((a,b)=>a[1]-b[1]);
 let cnt=0, checks=0, audits=0, failed=0, example=null;
 parts(P.length,D,w=>{
  for(let i=1;i<P.length;i++)if(P[i][0]===P[i-1][0]&&P[i][1]===P[i-1][1]&&(w[i]<w[i-1]||w[i]+w[i-1]===0))return;
  cnt++;
  if(cnt%1049!==1)return;
  let z=0,s=[];for (const x of w){s.push(z);z+=x;}
  for(const [mask,e] of all.filter((v,i)=>i%37===0)){
    const need=6-e;
    let base=0,term=new Int8Array(w.length),full=new Int8Array(w.length);
    for(let i=0;i<w.length;i++)if(w[i]){
      let d=w[i],x=(mask>>s[i])&((1<<d)-1);
      base+=popc(~(x|(x>>1))&((1<<(d-1))-1));
      term[i]=(x&1)|(((x>>(d-1))&1)<<1);
      full[i]=+(x===0);
    }
    checks++;
    const audited=true;
    if(base>=need){if(audited){audit(N,P,w,s,mask,need,Array(N).fill(-1),[]);audits++;}continue;}
    let pass=false;
    for(const [q,used,nused] of opt){
      if(base+nused<need)break;
      let h=base,valid=true;
      const par=Array.from({length:N},(_,i)=>i);
      const rt=x=>{while(par[x]!==x)x=par[x];return x;};
      const join=(x,y)=>{x=rt(x);y=rt(y);if(x===y)return false;par[x]=y;return true;};
      const optional=[];
      for(let i=0;i<w.length;i++){
        const [u,v]=P[i],l=+(q[u]===i),r=+(q[v]===i);
        if(w[i]===0){
          if(l!==r||((used>>u&1)&&(used>>v&1)&&!join(u,v))){valid=false;break}
          h+=l;
        } else {
          if((l&&(term[i]&1))||(r&&(term[i]&2))){valid=false;break}
          h+=l+r;
          if(l&&r&&full[i]){
            if(w[i]===1){if(!join(u,v)){valid=false;break}}
            else optional.push([u,v,i]);
          }
        }
      }
      if(!valid||h<need)continue;
      const dropped=[];
      for(const [u,v,i] of optional)if(!join(u,v)){h--;dropped.push(i);}
      if(h>=need){if(audited){audit(N,P,w,s,mask,need,q,dropped);audits++;}pass=true;break}
    }
    if(!pass){failed++;if(!example)example={w,mask};return;}
  }
 });
 return {c,N,P,cnt,checks,audits,failed,example};
}

const seeds=[
  ["K3,3",[[0,3],[0,4],[0,5],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5]]],
  ["prism",[[0,1],[0,2],[0,3],[1,2],[1,4],[2,5],[3,4],[3,5],[4,5]]],
  ["one double",[[0,2],[0,3],[0,4],[1,2],[1,3],[1,5],[2,3],[4,5],[4,5]]],
  ["two doubles",[[0,1],[0,2],[0,4],[1,3],[1,5],[2,3],[2,3],[4,5],[4,5]]],
  ["three doubles",[[0,1],[0,1],[0,5],[1,2],[2,3],[2,3],[3,4],[4,5],[4,5]]],
];
for(const c of [14,15])for(const [seed,P] of seeds){
 let o=main(c,6,P);
 console.log(JSON.stringify({seed,...o}));
 if(o.failed)throw Error("sample failure");
}
