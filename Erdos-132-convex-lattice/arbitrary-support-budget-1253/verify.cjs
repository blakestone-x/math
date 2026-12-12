'use strict'; const assert=x=>{if(!x)throw Error('counterexample')};let seen=0, smoothfree=0, allmulti=0, nontriv=0;
for(let h=3;h<=6;h++)for(let j=0;j<2**h;j++){
 const J=Array.from({length:h},(_,i)=>j>>i&1),q=h-J.reduce((a,b)=>a+b,0);
 for(let pat=0;pat<3**h;pat++){
  const H=[],I=new Map();let x=pat,smooth=0,B=0;
  for(let i=0;i<h;i++){let pre=(i+h-1)%h,n=x%3;x=Math.floor(x/3);
   let r=[...(J[pre]?[pre]:[]),...Array.from({length:n},(_,a)=>h+2*i+a),...(J[i]?[i]:[])];
   if(!r.length)break;H.push(new Set(r));smooth+=Math.max(0,r.length-2);
   for(let p of r)I.set(p,(I.get(p)||0)|(1<<i));
   if(r.length===2&&J[pre]&&J[i])B++;
  }
  if(H.length<h)continue;seen++;let L=J.filter((v,i)=>v&&(H[i].size===1||H[(i+1)%h].size===1)).length;
  let comparable=0;for(let u=0;u<h;u++)for(let v=u+1;v<h;v++){let a=H[u],b=H[v];if([...a].every(i=>b.has(i))||[...b].every(i=>a.has(i)))comparable++}
  assert(comparable===L);
  let slots=0;for(let r of H){let w=[...r];for(let i=1;i<w.length;i++){let a=I.get(w[i-1]),b=I.get(w[i]),c=a&b;if(c===a||c===b)slots++}}
  assert(slots===I.size-q-B);if(!smooth){assert(L<=q+B);smoothfree++}
  if(H.every(r=>r.size>=2)){assert(L===0);allmulti++}if(smooth&&L>0&&L<=q+B)nontriv++;
 }}
const k=257,x=185*255,y=185*32,dist2=(ax,ay,bx,by)=>(ax-bx)**2+(ay-by)**2;
assert(255**2+32**2===k**2&&221**2+60**2===229**2&&(221-46)**2+60**2===185**2);
assert(x>183*k&&x<185*k&&0<y&&y<24*k&&38**2+84**2<100**2&&2**2+24**2<25**2);
const r2=dist2(46*k,0,x,y);assert(r2>(139*k)**2&&r2<(185*k)**2);
console.log('valid cyclic words',seen,'smooth-free',smoothfree,'all multiple',allmulti,'additional singleton/smooth budget examples',nontriv);
console.log('rational example: outer diameter 229, second 185, inner diameter squared',r2+'/'+k**2);