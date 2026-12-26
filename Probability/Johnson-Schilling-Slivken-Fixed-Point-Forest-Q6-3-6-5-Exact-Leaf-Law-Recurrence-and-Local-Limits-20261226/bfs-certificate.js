const n=20,r=5,p=[18,20,17,19,...Array.from({length:16},(_,i)=>16-i)];
const actual=Array(r+1).fill(0),abstract=Array(r+1).fill(0);
if(new Set(p).size!==n || p.length!==n ||
   p.some((v,i)=>i<r&&Math.abs(v-(i+1))<r)) throw Error("hypothesis");
function aDesc(word,d,skip=null){
  actual[d]++;if(d===r)return;
  for(let i=1;i<n;i++)if(word[i]===i+1&&i+1!==skip){
    const w=word.slice(),x=w.splice(i,1)[0];w.unshift(x);
    aDesc(w,d+1);
  }
}
let w=p.slice();
for(let d=0;d<=r;d++){
  const skip=d===0?null:p[d-1];
  aDesc(w,d,skip);
  if(d<r){const x=w.shift();w.splice(x-1,0,x)}
}
function bDesc(atoms,d,skip=null){
  abstract[d]++;if(d===r)return;
  for(const {x,k} of atoms)if(k===0&&x!==skip){
    const next=atoms.filter(v=>v.x!==x).map(v=>({x:v.x,k:v.k-(v.x<x)}));
    bDesc(next,d+1);
  }
}
let atoms=p.map((v,i)=>({x:i+1,k:v-(i+1)})).filter(v=>Math.abs(v.k)<=r-1);
for(let d=0;d<=r;d++){
  const skip=d===0?null:p[d-1];
  bDesc(atoms,d,skip);
  if(d<r){
    const x=p[d];
    atoms=atoms.filter(v=>v.x!==x).map(v=>({x:v.x,k:v.k+(v.x<x)}));
    atoms.push({x,k:0});
  }
}
if(actual.join()!=="1,1,2,2,4,4" || abstract.join()!=="1,1,2,2,4,5")
  throw Error("shells");
console.log({actual,abstract});
