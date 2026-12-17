const groups=[[3],[4],[2,2],[5],[6],[7],[8],[2,4],[2,2,2],[9],[3,3],[10],[11]];
function run(ds){
 const n=ds.reduce((a,b)=>a*b,1), M=1<<n, full=M-1;const add=[],neg=[];
 for(let a=0;a<n;a++){add[a]=[];for(let b=0;b<n;b++){let u=a,v=b,c=0,k=1;for(const d of ds){c+=((u%d+v%d)%d)*k;u=(u/d)|0;v=(v/d)|0;k*=d;}add[a][b]=c;if(!c)neg[a]=b;}}
 const set=Array.from({length:M},(_,j)=>Array.from({length:n},(_,k)=>k).filter(k=>j&(1<<k)));
 const list=[0,0,0]; const tr=(a,b)=>{const r=Array(n).fill(0);for(const x of set[a])for(const y of set[b])r[add[x][y]]++;return r;};
 const H=x=>set[full].filter(h=>set[x].every(y=>x&(1<<add[h][y])));
 const neq=(p,msg)=>{if(p)throw Error(ds+" "+msg);};
 for(let a=1;a<M;a++)for(let b=a;b<M;b++){
  const A=set[a].length,B=set[b].length,tmax=Math.min(A,B);const r=tr(a,b);list[0]++;
  for(let t=1;t<=tmax;t++){
   const d=t*(A+B-t)-r.reduce((s,v)=>s+Math.min(t,v),0);if(d<=0)continue;list[1]++;
   let X=0,C=0;for(let x=0;x<n;x++) if(r[x]>=t)X|=1<<x;else C|=1<<neg[x];
   const hs=H(X),h=hs.length,m=((t-1)/h|0)*h,u=t-m;
   const ba=tr(b,C),aa=tr(a,C);
   let U=0,V=0;for(let i=0;i<n;i++){if(ba[neg[i]]<t)U|=1<<i;if(aa[neg[i]]<t)V|=1<<i;}
   const l=set[a&~U].length+set[b&~V].length, e=set[U&~a].length+set[V&~b].length;
   const ru=tr(U,V),F=set[U].length+set[V].length,nx=set[X].length;
   const msg=[a,b,t,d,h,m,u,l,e].join(",");
   neq(!X||r.includes(t)||l>=u||u>=h-e||d>(u-l)*(h-e-u),"bound "+msg);
   neq(!hs.every(k=>set[U].every(x=>U&(1<<add[x][k]))&&set[V].every(x=>V&(1<<add[x][k]))),"period "+msg);
   neq(nx!==F-2*m-h||ru.reduce((s,v,x)=>s+(X&(1<<x)?0:v),0)!==m*(m+h),"model "+msg);
   let low=0;for(let x=0;x<n;x++){neq(X&(1<<x)?ru[x]<m+h:ru[x]>m,"degree "+msg);if(r[x]>=u)low|=1<<x;}
   const rr=tr(a&U,b&V);neq(rr.some((v,x)=>Boolean(v)!==Boolean(low&(1<<x))||(v>0&&v<u)),"reduced "+msg);
   if(d===(u-l)*(h-e-u))list[2]++;
  }
 }
 return list;
}
const result=groups.map(ds=>[ds,run(ds)]);
if(JSON.stringify(result.map(row=>row[1]))!=="[[28,5,5],[120,30,30],[120,36,36],[496,129,129],[2016,663,663],[8128,2806,2806],[32640,13012,13012],[32640,13650,13650],[32640,14718,14718],[130816,56567,56567],[130816,57665,57665],[523776,248639,248439],[2096128,1068594,1068594]]") throw Error("replay totals did not match");
if(globalThis.console)console.log(JSON.stringify(result));
result;