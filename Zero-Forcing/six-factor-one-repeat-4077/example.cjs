function makeGraph(n,seed){
 let x=seed>>>0;function next(){x^=x<<13;x^=x>>>17;x^=x<<5;return x>>>0;}
 const H=Array.from({length:n},()=>new Set());
 for(let f=0;f<6;f++)while(true){
  const a=Array.from({length:n},(_,i)=>i);
  for(let i=n-1;i>0;i--){const j=next()%(i+1),v=a[i];a[i]=a[j];a[j]=v;}
  if(a.some((v,i)=>!(i&1)&&H[v].has(a[i+1])))continue;
  for(let i=0;i<n;i+=2){H[a[i]].add(a[i+1]);H[a[i+1]].add(a[i]);}
  break;
 }return H;
}
function validate(H){
 let old=0,neo=0, triangles=0, observedSquareVertices=0, mult3=0;
 for(let v=0;v<H.length;v++){
  const N=[...H[v]], J=N.map(u=>[...H[u]].filter(z=>H[v].has(z)));
  let hard=J.some(a=>a.length>2), doubled=0, multi=false, square=false;
  if(J.some(a=>a.length))triangles++;
  for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
   const a=N[i],b=N[j],common=[...H[a]].filter(z=>z!==v&&H[b].has(z));
   if(common.length>=1)square=true;
   if(common.length>=2)doubled++;
   if(common.length>=3||common.filter(z=>H[v].has(z)).length>=2)hard=true;
  }
  const F=new Map();for(const u of N)for(const z of H[u])if(z!==v&&!H[v].has(z))F.set(z,(F.get(z)||0)+1);
  multi=[...F.values()].some(t=>t>2);if(multi)mult3++;
  if(hard||multi||doubled)old++;
  if(hard||doubled>1)neo++;
  if(square)observedSquareVertices++;
 }
 const seen=new Set([0]), task=[0]; for(let i=0;i<task.length;i++)for(const v of H[task[i]])if(!seen.has(v)){seen.add(v);task.push(v);}
 return {old,neo,triangles,observedSquareVertices,mult3,connected:seen.size===H.length};
}
const H=makeGraph(600,91);if(H.some((a,v)=>a.size!==6||a.has(v)||[...a].some(u=>!H[u].has(v)))) throw Error("Not simple and 6-regular");
const out=validate(H);if(out.old<=15||out.neo!==0||!out.connected||out.triangles===0||out.observedSquareVertices<=3)throw Error(JSON.stringify(out));
console.log(JSON.stringify(out));
