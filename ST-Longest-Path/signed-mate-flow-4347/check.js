function calc(){
const n=7, w=[0],f=Array(n).fill(-1),l=Array(n).fill(-1);f[0]=0;
const adjacent=(i,j)=>(i+1)%7===j||(j+1)%7===i;
const require=(i,j)=>adjacent(i,j)&&!([0,1,2,3].includes((i+1)%7===j?i:j));
let words=0,bad=[];
function test(){words++;let all=Array.from({length:128},(_,m)=>w.filter((i,k)=>k===((m>>i&1)?l[i]:f[i])));for(let d=0;d<128;d++){let good=false;for(let m=0;m<128&&!good;m++){const a=all[m],p=[0,1,2,3,4,5,6],rt=i=>p[i]===i?i:rt(p[i]),b=m^d;for(let k=0;k<7;k++){const i=a[k],j=a[(k+1)%7];p[rt((i+1-(b>>i&1))%7)]=rt((j+(b>>j&1))%7);}good=p.every((_,i)=>rt(i)===rt(0));}if(!good)bad.push([[...w],d]);}}
function dfs(){let k=w.length;if(k===14){test();return;}for(let i=0;i<7;i++){if(l[i]>=0)continue;if(f[i]<0){f[i]=k;w.push(i);dfs();w.pop();f[i]=-1;continue}let ok=true;for(let j=0;j<7&&ok;j++)if(j!==i){let x=f[j]>f[i]&&f[j]<k, y=l[j]>f[i]&&l[j]<k;let z=x!==y;if((z&&!adjacent(i,j))||(!z&&require(i,j)))ok=false}if(ok){l[i]=k;w.push(i);dfs();w.pop();l[i]=-1;}}}
dfs();return {words,bad};
}


const {words,bad}=calc(); if(words!==9956||bad.length!==32)throw Error("residual count");
let survivors=0,placements=0,repairs=0;
for(const [w,d] of bad){
 const mask=[0],arcs=[];let c=0,seen=0;
 for(let i=0;i<14;i++){
  const h=w[i],f=((d^seen)>>h)&1;seen|=1<<h;
  arcs.push([(h+f)%7,(h+1-f)%7]);c^=1<<h;mask.push(c);
 }
 const p=Array.from({length:14},(_,i)=>i),root=i=>p[i]===i?i:root(p[i]);
 for(let i=0;i<14;i++)for(let j=i+1;j<14;j++)
  if(((mask[i]^mask[j])&~96)===0)p[root(i)]=root(j);
 const need=Array(14).fill(0);
 for(let i=0;i<14;i++)need[root(i)]+=(arcs[(i+13)%14][1]===6?1:0)-(arcs[i][0]===6?1:0);
 const opts=[];
 for(let v=1;v<=4;v++){
  let o=[];
  for(let i=0;i<14;i++)for(let j=i+1;j<14;j++)
   if((mask[i]^mask[j])===((1<<(v-1))|(1<<v)))o.push([i,j],[j,i]);
  opts.push(o);
 }
 const chosen=[];let n=0;
 function rec(k){
  if(k===4){
   if(!need.every(x=>x===0))return;
   n++;placements++;
   const [a,b]=chosen[0],[u,v]=chosen[3];
   if([a,b].filter(x=>x===u||x===v).length>1)throw Error('multiple common gaps');
   for(let order=0;order<2;order++){
    const list=[];
    for(let i=0;i<14;i++){
     const ns=[];
     if(i===a)ns.push([7,1,7]);if(i===b)ns.push([1,7,7]);
     if(i===u)ns.push([7,4,8]);if(i===v)ns.push([4,7,8]);
     if(order)ns.reverse();
     list.push(...ns);
     if([1,2,3].includes(w[i]))list.push([...arcs[i],w[i]]);
    }
    let good=false;
    for(let m=0;m<32&&!good;m++){
     let s=0,seq=[];
     for(let [x,y,h] of list){
      const j=[1,2,3,7,8].indexOf(h),bit=(s>>j)&1;s|=1<<j;
      if(bit===(m>>j&1))seq.push([x,y]);
     }
     const p2=Array.from({length:8},(_,i)=>i),rt=i=>p2[i]===i?i:rt(p2[i]);
     for(let t=0;t<seq.length;t++)p2[rt(seq[t][1])]=rt(seq[(t+1)%seq.length][0]);
     good=[1,2,3,4,7].every(x=>rt(x)===rt(1));
    }
    if(!good)throw Error("five-cycle repair "+JSON.stringify({w,d,chosen,order}));
    repairs++;
   }
   return;
  }
  for(let [i,j] of opts[k]){
   need[root(i)]--;need[root(j)]++;chosen.push([i,j]);
   rec(k+1);chosen.pop();need[root(i)]++;need[root(j)]--;
  }
 }
 rec(0);
 if(n){if(n!==1)throw Error("nonunique placement");survivors++;}
}
if(survivors!==8||placements!==8||repairs!==16)throw Error("counts");
console.log({words,residuals:bad.length,survivors,placements,repairs});