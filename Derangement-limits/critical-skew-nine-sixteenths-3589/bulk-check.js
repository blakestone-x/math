function checkWord(w){
  const n=w.length/2, p=Array(n+1).fill(0), val=new Set(), ds=new Set(),
    vall=new Set(), outsideCuts=Array(n).fill(false); let up=0,down=0;
  for(let j=0;j<2*n;j++){
    if(w[j]==='U')up++; else down++;
    if(up<down)throw Error('not Dyck');
    if(w[j]==='D' && w[j+1]==='U'){
      vall.add(j+1); p[down]=up+1; val.add(up+1);ds.add(down);
      for(let k=down;k<=up;k++)outsideCuts[k]=true;
    }
  }
  if(up!==down)throw Error('not balanced');
  let j=1;for(let i=1;i<=n;i++)if(!ds.has(i)){
    while(val.has(j))j++;
    p[i]=j++;
  }
  let max=0, low=Array(2*n+1).fill(false), high=Array(2*n+1).fill(false), eq=Array(2*n+1).fill(false);
  let hprev=0,lprev=0;
  for(let i=1;i<=n;i++) {
    max=Math.max(max,p[i]);
    if ((max>i) !== Boolean(outsideCuts[i]))throw Error('sum cut coverage');
    const c=i+p[i]-1;
    if(p[i]>i){
      if(!ds.has(i)||!vall.has(c)||c<=hprev)throw Error('upper');
      hprev=c;high[c]=true;
    } else {
      if(ds.has(i)||c<=lprev)throw Error('lower');
      lprev=c;low[c]=true;eq[c]=(p[i]===i);
    }
  }
  for(let k=1;k<2*n;k++)if(vall.has(k)!==high[k])throw Error('valley exact');
  for(let i=1;i<=n;i++){
    const j=n+1-i,y=n+1-p[i],c=i+p[i]-1;
    if((y>j)!==(low[c]&&!eq[c] && p[i]<i))throw Error('reflection upper');
    if(j+y-1!==2*n-c)throw Error('reflection center');
  }
  return {low,high,cuts:outsideCuts.map(v=>+v).join('')};
}
const cat=[1,1,2,5,14,42,132,429,1430,4862,16796,58786];
let paths=0;
for(let n=1;n<=11;n++) {
  let ct=0, si=0;
  function walk(w,u,d){if(u+d===2*n){const o=checkWord(w);ct++;si+=!o.cuts.slice(1).includes('0');return;}
    if(u<n)walk(w+'U',u+1,d);if(d<u)walk(w+'D',u,d+1);
  }
  walk('',0,0);
  if(ct!==cat[n]||si!==cat[n-1])throw Error('enumeration');
  paths+=ct;
}
let groups=0, words=0,pairs=0;
const all=[];
for(let j=0;j<256;j++){
  let w=j.toString(2).padStart(8,'0').replaceAll('1','U').replaceAll('0','D');
  if(w.split('U').length===5)all.push(w);
}
for(let h=19;h<=35;h++){
 for(let a=0;a<16;a++)for(let b=0;b<16;b++){
  const bit=(j)=>j.toString(2).padStart(4,'0').replaceAll('1','U').replaceAll('0','D');
  const l='U'.repeat(h)+bit(a)+'DUDU', r='UDUD'+bit(b);
  const c=l.length+1;
  const inc=[...l,...r].reduce((v,x)=>v+(x==='U'?1:-1),0);
  const m=new Map();
  for(const w of all){
   const z=l.slice(-1)+w+r[0];
   const tr=[...z.slice(1)].filter((x,i)=>x!==z[i]).length;
   const o=checkWord(l+w+r+'D'.repeat(inc));
   const data=[o.low[c],o.cuts,[]];
   if(!m.has(tr))m.set(tr,data);
   const g=m.get(tr);
   if(g[0]!==o.low[c]||g[1]!==o.cuts)throw Error('fiber invariance');
   if(o.high[c]!==w.startsWith('DU'))throw Error('fiber hit');
   g[2].push(w.slice(0,2));words++;
  }
  for(const [tr,[_,__,ws]] of m){
   groups++;
   const R1=Math.floor(tr/2)+1,R2=Math.ceil(tr/2), M1=4+(l.slice(-1)==='U')+(r[0]==='U'),M2=10-M1; // ends here both U
   const bin=(n,k)=>{if(k<0||n<k)return 0;let z=1;for(let j=1;j<=k;j++)z=z*(n+1-j)/j;return z};
   const t1=(q)=>bin(M1-q,R1-1),t2=(q)=>bin(M2-q,R2-1);
   const want=[t1(3)*t2(1),(t1(2)-t1(3))*t2(1),(t1(1)-t1(2))*t2(2),(t1(1)-t1(2))*(t2(1)-t2(2))];
   ['UU','UD','DD','DU'].forEach((v,i)=>{if(ws.filter(w=>w===v).length!==want[i])throw Error('run count');pairs++});
  }
 }
}
text({paths,groups,words,pairs});
