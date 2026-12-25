const assert=require('node:assert/strict');let cases=0,full=0,assignments=0;
function run(n,E){
 const copies=[], groups=[],ports=Array.from({length:n},()=>[]);
 const newCopy=(type)=>{let k=copies.length;copies.push(type);return {k,t:type?3*k:3*k+1,f:type?3*k+1:3*k,sp:3*k+2};};
 const H=[];
 for(let i=0;i<n;i++){
  let d=E.filter(e=>e.includes(i)).length, list=[];
  for(let j=0;j<d;j++){let c=newCopy(true);list.push(c);ports[i].push(c.sp);}
  for(let j=0;j<=d;j++)list.push(newCopy(false));
  for(let j=0;j<list.length;j++)H.push([list[j].f,list[(j+1)%list.length].t]);
  groups.push(list.map(c=>c.k));
 }
 for(const [i,j] of E)H.push([ports[i].pop(),ports[j].pop()]);
 let base=copies.length, used=new Set(H.flat());assert.equal(used.size,2*H.length);
 const add=Array.from({length:3*base},(_,i)=>i).filter(i=>!used.has(i));
 for(const e of add){let k=copies.length;copies.push(true);H.push([e,3*k],[3*k+1,3*k+2]);}
 assert.equal(new Set(H.flat()).size,3*copies.length);assert.equal(H.length*2,3*copies.length);
 const good=(bits,oldOnly)=>{let selected=(e)=>{let k=Math.floor(e/3),j=e%3;if(k>=base)return j!==1;let truth=bits[k],outer=truth===copies[k];return outer?j!==1:j===1};
 return H.every(([a,b])=>selected(a)||selected(b));};
 const count=bits=>bits.reduce((s,truth,k)=>s+(truth===copies[k]?2:1),2*add.length);
 let tau=n+1, opt=-1;
 for(let S=0;S<2**n;S++){
  let cover=E.every(([i,j])=>(S>>i&1)||(S>>j&1));
  let bits=Array(base);groups.forEach((g,i)=>g.forEach(k=>bits[k]=!!(S>>i&1)));
  assert.equal(good(bits),cover);
  if(cover){tau=Math.min(tau,S.toString(2).replaceAll('0','').length);opt=Math.max(opt,count(bits));}
  assignments++;
 }
 assert.equal(opt,6*E.length+2*n+2*add.length-tau);
 if(n<=3){let bopt=-1;for(let S=0;S<2**base;S++){let bits=Array.from({length:base},(_,k)=>!!(S>>k&1));if(good(bits))bopt=Math.max(bopt,count(bits));full++;}
 assert.equal(bopt,opt);}
 cases++;
}
for(let n=1;n<=5;n++){const edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);for(let m=0;m<2**edges.length;m++)run(n,edges.filter((_,i)=>(m>>i)&1));}
console.log({cases,full,assignments,status:'PASS'});