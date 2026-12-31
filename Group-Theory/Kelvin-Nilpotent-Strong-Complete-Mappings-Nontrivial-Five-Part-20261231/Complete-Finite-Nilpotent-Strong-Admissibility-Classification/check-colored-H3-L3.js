const maps=[[[0,2,4,6,3,1,7,5],[0,3,5,4,2,1,7,6],[4,0,5,3,2,7,1,6]],[[0,2,4,6,1,3,7,5],[1,0,6,5,3,2,4,7],[2,4,1,5,7,3,6,0]]];
const data=[
{kind:'H',cF:[0,1,1,2,0,2,2,1,0],cM:[2,1,0,1,0,2,0,2,1],c0:[1,2,1,2,1,0,0,0,2],map:[1,21,7,18,26,13,25,4,11,14,9,24,12,15,23,6,19,3,22,2,8,20,16,10,17,5,0]},
{kind:'L',cF:[1,2,0,1,2,0,1,2,0],cM:[0,1,1,2,2,0,1,0,2],c0:[2,0,0,0,1,1,0,2,0],map:[4,8,20,9,21,10,3,19,15,6,13,0,26,25,12,1,24,17,23,18,16,7,2,5,11,14,22]}];
const mod=(x,n)=>(x%n+n)%n,m=x=>mod(x,3),P=Array.from({length:27},(_,i)=>[i%3,Math.floor(i/3)%3,Math.floor(i/9)]),idx=([x,y,z])=>x+3*y+9*z;
for(const {kind,cF,cM,c0,map} of data){
 const pprod=([x,y,z],[X,Y,Z])=>[m(x+X),m(y+Y),m(z+Z+(kind==='L'?Math.floor((x+X)/3):0)+x*Y)];
 const pmul=(a,b)=>idx(pprod(P[a],P[b]));
 const pinv=P.map((p,i)=>P.findIndex((q,j)=>pmul(i,j)===0&&pmul(j,i)===0));
 if(pinv.includes(-1))throw Error('inverse');
 for(let p=0;p<27;p++)for(let q=0;q<27;q++)for(let r=0;r<27;r++)if(pmul(pmul(p,q),r)!==pmul(p,pmul(q,r)))throw Error('associativity');
 if(pmul(1,3)===pmul(3,1)||pmul(pmul(1,1),1)!==(kind==='H'?0:9))throw Error('wrong group');
 const w=map.map(y=>cF[y%9]),out=[map,map.map((y,p)=>pmul(p,y)),map.map((y,p)=>pmul(pinv[p],y))];
 if(out.some(a=>new Set(a).size!==27))throw Error('P not SCM');
 for(let p=0;p<27;p++){
   if(w[p]!==cM[out[2][p]%9]||Math.floor(out[1][p]/9)!==m(w[p]+c0[out[1][p]%9]))throw Error('bad color')
 }
 for(let typ=0;typ<2;typ++){
  let e=2*typ,H=maps[typ],mulE=(g,h)=>mod(g%4+(g>=4?-1:1)*(h%4)+e*(g>=4)*(h>=4),4)+4*((g>>2)^(h>>2)),invE=g=>Array.from({length:8},(_,x)=>x).find(x=>mulE(g,x)===0&&mulE(x,g)===0);
  let b=new Int8Array(8),delta=Array.from({length:3},()=>new Int8Array(8).fill(-1));
  for(let W=0;W<3;W++){let f=H[W],minus=f.map((h,g)=>mulE(invE(g),h));if(new Set(f).size!==8||new Set(minus).size!==8)throw Error('not orthom');for(let g=0;g<8;g++){let q=minus[g],z=mulE(g,f[g]),v=b[z]++;if(v>=3)throw Error('overpool');delta[W][q]=m(v-W)}}
  if(b.some(x=>x!==3))throw Error('underpool');
  const f=[],plus=[],minus=[];
  for(let p=0;p<27;p++)for(let g=0;g<8;g++){
    let W=w[p],h=H[W][g],q=mulE(invE(g),h),y=pmul(map[p],9*delta[W][q]);
    f.push(h+8*y);plus.push(mulE(g,h)+8*pmul(p,y));minus.push(q+8*pmul(pinv[p],y))
  }
  if([f,plus,minus].some(a=>new Set(a).size!==216))throw Error('E P not SCM');
  console.log({kind,typ,rows:216,checks:648});
 }
}
