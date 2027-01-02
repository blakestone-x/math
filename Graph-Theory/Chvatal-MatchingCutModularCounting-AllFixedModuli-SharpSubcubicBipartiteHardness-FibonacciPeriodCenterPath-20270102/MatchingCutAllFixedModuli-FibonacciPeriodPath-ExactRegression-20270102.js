// Exact direct transition DP confirms the all-moduli path signatures.
function period(mod){let a=0,b=1,k=0;do{[a,b]=[b,(a+b)%mod];k++;if(k>mod*mod)throw Error('period bound')}while(a!==0||b!==1);return k}
function countPath(L,m,lSplit,rSplit,lPin,rPin){let D=[[0,0],[0,0]];for(let spin=0;spin<2;spin++)if(lPin===null||spin===lPin)D[spin][0]=1;
for(let i=0;i<L;i++){let T=[[0,0],[0,0]];for(let s=0;s<2;s++)for(let prev=0;prev<2;prev++)for(let cut=0;cut<2;cut++){if(cut&&(prev||(i===0&&lSplit)||(i===L-1&&rSplit)))continue;let t=s^cut;T[t][cut]=(T[t][cut]+D[s][prev])%m}D=T}let z=0;for(let s=0;s<2;s++)if(rPin===null||s===rPin)z=(z+D[s][0]+D[s][1])%m;return z}
let mods=0,wire=0,clause=0,maxP=0;
for(let m=2;m<=150;m++){let P=6*period(2*m);maxP=Math.max(maxP,P);for(let L of [P,P-1])for(let a=0;a<2;a++)for(let b=0;b<2;b++){if(countPath(L,m,false,false,a,b)!==+(a===b))throw Error('wire '+m+' '+L);wire++}for(let x=0;x<2;x++)for(let y=0;y<2;y++){let a=countPath(P,m,!!x,!!y,x?null:0,y?null:0);if(a!==+(x===0||y===0))throw Error('clause '+m);clause++}mods++}
console.log('PASS',{moduli:mods,wireCases:wire,clauseCases:clause,maxP});