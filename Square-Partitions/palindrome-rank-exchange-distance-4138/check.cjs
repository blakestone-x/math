const assert=require("node:assert/strict");
function test(q){
 const p=(q-1)>>1,a=Array(q),blocks=[[0],...Array.from({length:p},(_,i)=>[i+1,q-i-1])];let good=0,ends=[0,0,0];
 function closure(){let signs=[];for(let t=0;t<q;t++){let i=(2*q-2*t)%q;signs.push(Math.sign(a[i]-a[(i+q-1)%q]));}return signs.filter((v,i)=>v!==signs[(i+1)%q]).length>=4;}
 function target(){for(let i=0;i<q;i++)if(i!==1&&Math.abs(a[i]-a[(q+2-i)%q])!==1)return false;return closure();}
 function swap(i){let x=a.indexOf(i),y=a.indexOf(i+1);[a[x],a[y]]=[a[y],a[x]];}
 function action(){if(!closure())return;good++;ends[0]+=+target();
  for(let i=0;i<q-1;i++){swap(i);ends[1]+=+target();
    for(let j=0;j<q-1;j++){swap(j);ends[2]+=+target();swap(j);}swap(i);
  }
 }
 function place(mask,k){if(k===q){action();return;}for(let i=0;i<blocks.length;i++)if(!(mask&(1<<i))){
  let b=blocks[i];a[b[0]]=k;
  if(b.length===1){place(mask|(1<<i),k+1);continue}
  a[b[1]]=k+1;place(mask|(1<<i),k+2);a[b[1]]=k;a[b[0]]=k+1;place(mask|(1<<i),k+2);
 }}
 place(0,0);return [good,...ends];
}
const result=[5,7,9,11].map(test);
assert.deepEqual(result,[[8,0,0,4],[112,0,0,0],[1408,0,0,0],[19136,0,0,0]]);
console.log(result);
