function calc(){
const n=7, w=[0],f=Array(n).fill(-1),l=Array(n).fill(-1);f[0]=0;
const adjacent=(i,j)=>(i+1)%7===j||(j+1)%7===i;
const require=(i,j)=>adjacent(i,j)&&!([0,1,2,3].includes((i+1)%7===j?i:j));
let words=0,bad=[];
function test(){words++;let all=Array.from({length:128},(_,m)=>w.filter((i,k)=>k===((m>>i&1)?l[i]:f[i])));for(let d=0;d<128;d++){let good=false;for(let m=0;m<128&&!good;m++){const a=all[m],p=[0,1,2,3,4,5,6],rt=i=>p[i]===i?i:rt(p[i]),b=m^d;for(let k=0;k<7;k++){const i=a[k],j=a[(k+1)%7];p[rt((i+1-(b>>i&1))%7)]=rt((j+(b>>j&1))%7);}good=p.every((_,i)=>rt(i)===rt(0));}if(!good)bad.push([[...w],d]);}}
function dfs(){let k=w.length;if(k===14){test();return;}for(let i=0;i<7;i++){if(l[i]>=0)continue;if(f[i]<0){f[i]=k;w.push(i);dfs();w.pop();f[i]=-1;continue}let ok=true;for(let j=0;j<7&&ok;j++)if(j!==i){let x=f[j]>f[i]&&f[j]<k, y=l[j]>f[i]&&l[j]<k;let z=x!==y;if((z&&!adjacent(i,j))||(!z&&require(i,j)))ok=false}if(ok){l[i]=k;w.push(i);dfs();w.pop();l[i]=-1;}}}
dfs();return {words,bad};
}

const {words,bad}=calc();
if(words!==9956||bad.length!==32)throw Error("residual count");
let repaired=0;
for(const [w,d] of bad){
 const gaps=[];
 for(let i=0;i<14;i++)for(let j=i+1;j<14;j++){
  let parity=0; for(let k=i;k<j;k++)parity^=1<<w[k];
  if(parity===0)gaps.push([i,j]);
 }
 if(gaps.length!==1)throw Error("gap count");
 const [i,j]=gaps[0];let ok=false;
 for(let m=0;m<128&&!ok;m++){
  let seen=0,arcs=[];
  for(let k=0;k<14;k++){
   if(k===i)arcs.push([7,8]);
   if(k===j)arcs.push([8,7]);
   const h=w[k], b=(seen>>h)&1;seen|=1<<h;
   if(b!==((m>>h)&1))continue;
   const f=((d>>h)&1)^b;arcs.push([(h+f)%7,(h+1-f)%7]);
  }
  const p=Array.from({length:9},(_,i)=>i),root=i=>p[i]===i?i:root(p[i]);
  for(let k=0;k<arcs.length;k++)p[root(arcs[k][1])]=root(arcs[(k+1)%arcs.length][0]);
  ok=p.every((_,i)=>root(i)===root(0));
 }
 if(!ok)throw Error("unrepaired "+JSON.stringify([w,d]));
 repaired++;
}
console.log({words,orientationAssignments:128*words,obstructions:bad.length,uniqueGaps:repaired,repaired});