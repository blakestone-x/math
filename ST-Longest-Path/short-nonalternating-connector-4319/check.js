// Exhaustive genuine-slot proof for specified expanded connector cycles.
function run(n, defect) {
 const req=(i,j)=>allow(i,j)&&!defect.includes((i+1)%n===j?i:j);
 const allow=(i,j)=>(i+1)%n===j||(j+1)%n===i;
 let words=0,cases=0,checks=0;
 const w=[0], f=Array(n).fill(-1),l=Array(n).fill(-1);f[0]=0;
 function test(){
  const orders=[];
  for(let m=0;m<1<<n;m++) orders.push(w.map((i,k)=>k===(m>>i&1?l[i]:f[i])?i:-1).filter(i=>i>=0));
  for(let d=0;d<1<<n;d++){
   cases++;
   let ok=false;
   for(let m=0;m<1<<n&&!ok;m++){
    checks++;
    const c=orders[m], p=Array.from({length:n},(_,i)=>i),root=i=>p[i]===i?i:root(p[i]);
    const dir=i=>(m^d)>>i&1;
    for(let k=0;k<n;k++){
     const i=c[k],j=c[(k+1)%n];
     p[root((i+1-dir(i))%n)]=root((j+dir(j))%n);
    }
    ok=p.every((_,i)=>root(i)===root(0));
   }
   if(!ok)throw Error(JSON.stringify({n,defect,w,d}));
  }
 }
 function dfs(){
  const k=w.length;
  if(k===2*n){words++;test();return;}
  for(let i=0;i<n;i++){
   if(l[i]>=0)continue;
   if(f[i]<0){f[i]=k;w.push(i);dfs();w.pop();f[i]=-1;continue;}
   let ok=true;
   for(let j=0;j<n&&ok;j++)if(j!==i){
    const inside=x=>x>f[i]&&x<k;
    const c=inside(f[j])!==inside(l[j]);
    if((c&&!allow(i,j))||(!c&&req(i,j)))ok=false;
   }
   if(ok){l[i]=k;w.push(i);dfs();w.pop();l[i]=-1;}
  }
 }
 dfs();
 return {n,defect,words,cases,checks};
}
for(const [n,d] of [[5,[0,1]],[8,[0,1]],[8,[0,4]]]) console.log(run(n,d));

// Larger-pattern obstruction, including choices of both cuts of a label.
{
 const order=[0,1,2,1,2,3,4,3,5,4,6,5,0,6], d=20,n=7;
 const seen=new Set(), edges=order.map(i=>{const rev=(d>>i&1)^Number(seen.has(i));seen.add(i);return [(i+rev)%n,(i+1-rev)%n];});
 const slots=Array.from({length:n},(_,i)=>order.flatMap((v,k)=>v===i?[k]:[]));
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
  const [lo,hi]=slots[i], [a,b]=slots[j];
  const cross=(lo<a&&a<hi)!==(lo<b&&b<hi);
  const optional=i<4&&j===i+1;
  const neighbor=j===i+1||(i===0&&j===n-1);
  if((cross&&!neighbor)||(!cross&&neighbor&&!optional))throw Error("barrier crossing");
 }
 let regular=0,connected=0;
 for(let m=1;m<1<<edges.length;m++){
  const chosen=edges.filter((_,k)=>m>>k&1),deg=Array(n).fill(0),p=deg.map((_,i)=>i),root=i=>p[i]===i?i:root(p[i]);
  for(let k=0;k<chosen.length;k++){const a=chosen[k][1],b=chosen[(k+1)%chosen.length][0];deg[a]++;deg[b]++;p[root(a)]=root(b);}
  if(!deg.every(x=>x===0||x===2))continue;
  regular++; if(new Set(deg.flatMap((x,i)=>x?[root(i)]:[])).size===1)connected++;
 }
 if(regular!==156||connected!==0)throw Error("barrier failure");
 console.log({barrierRegular:regular,barrierConnected:connected});
}