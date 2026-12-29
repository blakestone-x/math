let n=4,d=3,T=[];
for(let k=0;k<d;k++)for(let a=0;a<n;a++)for(let b=0;b<n;b++)if(a!==b){
 let ia=a>0&&a<n-1,ib=b>0&&b<n-1,C=k===0&&Math.max(Math.min(a,b),1)<=Math.min(Math.max(a,b),n-2);
 T.push({ia,ib,C,x:k+Number(!ia),y:k+Number(!ib),D:n-1-Math.abs(a-b)})
}
let S=new Map();
for(let i=0;i<T.length;i++){let t=T[i];S.set([i,Number(t.C),Number(t.x===d||t.y===d)].join(),t.D)}
for(let r=1;r<=23;r++){
 if(r>1){let R=new Map();for(let [key,def] of S){
  let [i,c,h]=key.split(',').map(Number),p=T[i];
  for(let j=0;j<T.length;j++){let q=T[j];if(p.y!==q.x||p.C&&!q.ia||q.C&&!p.ib)continue;
   let z=[j,Math.min(4,c+Number(q.C)),Number(h||q.y===d)].join(),v=def+q.D;
   if(!R.has(z)||R.get(z)>v)R.set(z,v)
  }
 }S=R}
 let m=Infinity;for(let [key,v] of S){let [i,c,h]=key.split(',').map(Number);if(c===4&&h)m=Math.min(m,v)}
 console.log(r,m,S.size);
}

