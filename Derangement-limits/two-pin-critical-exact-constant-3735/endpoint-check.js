
let seed=35148712;
function rnd(n){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return (seed>>>8)%n;}
function word(ls,N){let a=ls.flatMap(i=>Array(N).fill(i));for(let j=a.length-1;j>0;j--){let k=rnd(j+1);[a[j],a[k]]=[a[k],a[j]];}return a;}
function setup(N){
  let C=Array.from({length:6},(_,j)=>word([j%2,j%2+2],N)),R=Array.from({length:4},(_,i)=>word([i%2,i%2+2,i%2+4],N));
  let xl=Array.from({length:6},()=>Array.from({length:4},()=>[])),yl=Array.from({length:6},()=>Array.from({length:4},()=>[]));
  let xs=[0],ys=[0],xn=0,yn=0,negX,negY,posX,posY;
  for(let j=0;j<6;j++){
    for(let i of C[j])xl[j][i].push(xn++);
    xs.push(xn);
    if(j===0){negX=xn;xn+=2;xs.push(xn);}
    if(j===2){posX=xn;xn++;xs.push(xn);}
  }
  for(let i=0;i<4;i++){
    for(let j of R[i])yl[j][i].push(yn++);
    ys.push(yn);
    if(i===0){negY=yn;yn+=2;ys.push(yn);}
    if(i===2){posY=yn;yn++;ys.push(yn);}
  }
  let p=Array(xn);
  p[negX]=negY+1;p[negX+1]=negY;p[posX]=posY;
  for(let j=0;j<6;j++)for(let i=0;i<4;i++)for(let k=0;k<xl[j][i].length;k++)p[xl[j][i][k]]=yl[j][i][k];
  return{p,C,R,xs,ys};
}
function legal(p,x,y){
  const labelsX=['A','N','B','A','P','B','A','B'],labelsY=['A','N','B','A','P','B'];
  let rAt=Array(p.length);
  for(let i=0;i<labelsY.length;i++)for(let v=y[i];v<y[i+1];v++)rAt[v]=i;
  for(let j=0;j<labelsX.length;j++){
    let last=Array(labelsY.length).fill(-1);
    for(let u=x[j];u<x[j+1];u++){
      let v=p[u], i=rAt[v];if(labelsX[j]!==labelsY[i])return false;
      if(last[i]>=0&&(labelsX[j]==='N'? last[i]<v:last[i]>v))return false;
      last[i]=v;
    }
  }
  return true;
}
function pred(z,h,m){
  let shift=Array(6).fill(0); if(m===0)return shift;
  let positive=m>0, i=h-(positive?0:1); let counts=Array(6).fill(0),lab;
  for(let s=0;s<Math.abs(m);s++){
    lab=positive?z.R[i][s]:z.R[i].at(-s-1);
    let c=positive?lab:lab+1;
    if(c!==h&&c!==h+2)return null; 
    let v=positive?z.C[lab][counts[c]]:z.C[lab].at(-counts[c]-1);
    if(v!==i)return null;
    counts[c]++;shift[c]+=positive?1:-1;
  }
  if(h===3&&(positive?lab:lab+1)!==3)return null;
  return shift;
}
function* moves(B){
 for(let a=-B;a<=B;a++)for(let b=-B;b<=B;b++)for(let c=-B;c<=B;c++)for(let d=-B;d<=B;d++)for(let e=-B;e<=B;e++)for(let f=-B;f<=B;f++)yield[a,b,c,d,e,f];
}
let checked=0, accepted=0;
for(let t=0;t<160;t++){
 let B=t<20?2:1,z=setup(12);
 if(!legal(z.p,z.xs,z.ys))throw Error('invalid base');
 for(let [h2,h3,v2,v3,v4,v5] of moves(B)){
  let x=z.xs.slice(),y=z.ys.slice(); x[3]+=v2; x[4]+=v3; x[5]+=v3;x[6]+=v4;x[7]+=v5;y[3]+=h2;y[4]+=h3;y[5]+=h3;
  let actual=legal(z.p,x,y),a=pred(z,2,h2),b=pred(z,3,h3);
  let expected=!!(a&&b&&a[2]===v2&&b[3]===v3&&a[4]===v4&&b[5]===v5);
  if(actual!==expected){console.log(JSON.stringify([t,[h2,h3,v2,v3,v4,v5],actual,expected,z]));throw Error('disagreement');}
  checked++;if(actual)accepted++;
 }
}
console.log({checked,accepted});
