function solveC4(){
 const w=[0,0,1,1,2,2,3,3];let diagrams=0,oriented=0;
 const cross=(p,q)=>(p[0]<q[0]&&q[0]<p[1])!==(p[0]<q[1]&&q[1]<p[1]);
 function test(){
  const p=Array.from({length:4},()=>[]);
  w.forEach((a,i)=>p[a].push(i));
  for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)if(cross(p[i],p[j])!==((j-i)%2===1))return;
  diagrams++;
  for(let d=0;d<16;d++){
   oriented++;let ok=false;
   for(let s=0;s<16&&!ok;s++){
    const arcs=p.map((pos,i)=>{const k=(s>>i)&1;const rev=((d>>i)&1)^k;return [pos[k],(i+rev)%4,(i+1-rev)%4];}).sort((a,b)=>a[0]-b[0]);
    const e=arcs.map((a,i)=>[a[2],arcs[(i+1)%4][1]]);
    let used=new Set([0]);for(let k=0;k<4;k++)for(const [u,v] of e)if(used.has(u)||used.has(v)){used.add(u);used.add(v);}
    if(used.size===4)ok=true;
   }
   if(!ok)throw Error(JSON.stringify({w,d}));
  }
 }
 function visit(i){if(i===8){test();return;}const seen=new Set();for(let j=i;j<8;j++){if(seen.has(w[j]))continue;seen.add(w[j]);[w[j],w[i]]=[w[i],w[j]];visit(i+1);[w[j],w[i]]=[w[i],w[j]];}}
 visit(0);if(diagrams!==16||oriented!==256)throw Error(JSON.stringify({diagrams,oriented}));return{diagrams,oriented};
}
console.log(solveC4());
