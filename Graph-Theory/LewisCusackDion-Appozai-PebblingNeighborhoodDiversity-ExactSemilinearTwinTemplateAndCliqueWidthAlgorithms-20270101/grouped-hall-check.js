// Exact finite randomized diagnostics of the grouped Hall and capped margin identities.
let seed=123456789;function rnd(m){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%m;}
let hchecks=0,gchecks=0,localchecks=0,affchecks=0;
for(let run=0;run<4000;run++){
 let q=1+rnd(4),n=0,vs=[],type=[],cl=[];
 for(let i=0;i<q;i++){let len=1+rnd(3);cl[i]=rnd(2);vs[i]=[];for(let k=0;k<len;k++){type[n]=i;vs[i].push(n++);}}
 let a=Array.from({length:q},()=>Array(q).fill(0));for(let i=0;i<q;i++)for(let j=i+1;j<q;j++)a[i][j]=a[j][i]=rnd(2);
 let adj=(v,w)=>v!==w&&(type[v]===type[w]?cl[type[v]]:a[type[v]][type[w]]);
 let f=Array.from({length:n},()=>rnd(6)),s=Array.from({length:n},()=>rnd(14)-6),b=f.map((x,i)=>Math.max(0,2*x-s[i]));
 let F=vs.map(arr=>arr.reduce((z,v)=>z+f[v],0)),R=vs.map(arr=>arr.reduce((z,v)=>z+b[v],0)),M=vs.map(arr=>Math.max(...arr.map(v=>f[v]+b[v])));
 let worst=-Infinity;
 for(let U=0;U<(1<<n);U++){
  let l=0,r=0;for(let v=0;v<n;v++){if(U>>v&1)l+=b[v];if(f[v]&&f.some((_,w)=>(U>>w&1)&&adj(v,w)))r+=f[v];}
  worst=Math.max(worst,l-r);hchecks++;
 }
 let group=-Infinity;
 for(let S=0;S<(1<<q);S++){
  let W=0,E=0,mandatory=0;for(let i=0;i<q;i++)if(S>>i&1){
   if(cl[i])W|=1<<i;for(let j=0;j<q;j++)if(a[i][j])W|=1<<j;
   if(cl[i]&&!a[i].some((x,j)=>x&&(S>>j&1))){E|=1<<i;if(vs[i].length===1)mandatory|=1<<i;}
  }
  for(let J=E;;J=(J-1)&E){if((J&mandatory)===mandatory){let l=0,r=0;for(let i=0;i<q;i++){if(S>>i&1)l+=(J>>i&1)?M[i]:R[i];if(W>>i&1)r+=F[i];}group=Math.max(group,l-r);gchecks++;}if(J===0)break;}
 }
 if(worst!==group)throw Error(JSON.stringify({q,n,a,cl,vs,f,s,worst,group}));
}
for(let run=0;run<4000;run++){
 let n=1+rnd(6),s=Array.from({length:n},()=>rnd(19)-9),M=Math.max(0,...s.map(x=>-x))+rnd(13),u=s.map(x=>Math.min(M,Math.floor((M+x)/3)));
 let L=s.reduce((a,x)=>a+Math.max(0,-x),0),U=u.reduce((a,x)=>a+x,0),P=u.reduce((a,x,i)=>a+Math.min(x,Math.floor(Math.max(0,s[i])/2)),0),Q=u.reduce((a,x,i)=>a+Math.min(x,Math.ceil(Math.max(0,s[i])/2)),0);
 let dp=[0];for(let i=0;i<n;i++){let v=Array(dp.length+u[i]).fill(Infinity);for(let j=0;j<dp.length;j++)for(let z=0;z<=u[i];z++)v[j+z]=Math.min(v[j+z],dp[j]+Math.max(0,2*z-s[i]));dp=v;}
 for(let F=0;F<=U;F++){let val=L+Math.max(0,F-P)+Math.max(0,F-Q);localchecks++;if(val!==dp[F])throw Error(JSON.stringify({s,M,u,F,val,dp:dp[F]}));}
 // test aggregate affine lower-envelope, using breakpoints without floating error:
 // all slopes in {0,1,3}; breakpoints have denominator 1,2,3, scale by 6.
 for(let r=0;r<3;r++)for(let which=0;which<3;which++){
  let lists=s.map(x=>{let lines=[[3,r],[1,Math.floor((r+x)/3)]];if(which===1)lines.push([0,Math.floor(Math.max(0,x)/2)]);if(which===2)lines.push([0,Math.ceil(Math.max(0,x)/2)]);return lines;});
  let br=[];for(let lines of lists)for(let i=0;i<lines.length;i++)for(let j=i+1;j<lines.length;j++)if(lines[i][0]!==lines[j][0])br.push(6*(lines[j][1]-lines[i][1])/(lines[i][0]-lines[j][0]));
  br=[...new Set(br)].sort((a,b)=>a-b);
  let samples=br.length?[2*br[0]-12,...br.slice(1).map((x,i)=>x+br[i]),2*br.at(-1)+12]:[0];
  let agg=samples.map(z12=>lists.reduce(([a,b],ls)=>{let [p,q]=ls.reduce((l,m)=>l[0]*z12+12*l[1]<=m[0]*z12+12*m[1]?l:m);return[a+p,b+q];},[0,0]));
  for(let z=-8;z<=15;z++){let truth=lists.reduce((a,ls)=>a+Math.min(...ls.map(([p,q])=>p*z+q)),0),val=Math.min(...agg.map(([p,q])=>p*z+q));affchecks++;if(truth!==val)throw Error(JSON.stringify({s,r,which,z,truth,val}));}
 }
}
console.log("PASS",{hchecks,gchecks,localchecks,affchecks});
