// Exhaustive independent cut/balance vs stack-linked-class audit.
function classes(w,mode){
 const t=[];
 for(let i=0;i<w.length;i++){if(w[i]&1)t.push([i,-1]);if(w[i]&2)t.push([i,1]);}
 let pairs=[],match=new Uint8Array(t.length);
 if(mode==="stack"){
   let st=[];for(let i=0;i<t.length;i++){if(t[i][1]===1)st.push(i);else if(st.length){let j=st.pop();pairs.push([j,i]);match[i]=match[j]=1}}
 }else for(let i=0;i<t.length;i++)if(t[i][1]===1){let a=1;for(let j=i+1;j<t.length;j++){a+=t[j][1];if(!a){pairs.push([i,j]);match[i]=match[j]=1;break}}}
 let cuts=new Uint8Array(Math.max(0,t.length-1));
 for(let [i,j] of pairs)for(let k=i;k<j;k++)cuts[k]=1;
 for(let i=0;i+1<t.length;i++)if(t[i][0]===t[i+1][0])cuts[i]=1;
 let out=[];
 for(let i=0;i<t.length;){let j=i;while(j+1<t.length&&cuts[j])j++;
   let r=0,l=0;for(let h=i;h<=j;h++)if(!match[h]){if(t[h][1]===1)l++;else r++}
   if(r>1||l>1)throw Error("class counts");
   out.push([t[i][0],t[j][0],(r?2:0)+(l?1:0)]);
   i=j+1;
 }return out;
}
function op(w,up){let cs=classes(w,"stack");let c=cs.find(x=>x[2]===3),y=w.slice();
 if(c){y[up?c[1]:c[0]]&=up?1:2;return y}
 if(up){c=cs.find(x=>x[2]===1);if(c){y[c[0]]|=1;return y}}
 else{c=cs.findLast(x=>x[2]===2);if(c){y[c[1]]|=2;return y}}
 return null;
}
function direct(w){let r=0,l=0;for(let x of w){if(x&1)r++;if(x&2)l++}
 let y=w.slice();for(let j=0;j<2*Math.abs(r-l);j++){y=op(y,r<l);if(!y)throw Error("short string")}return y;
}
function formula(w){let cc=classes(w,"balance").filter(x=>x[2]),l=cc.filter(x=>x[2]===1).length,c=cc.some(x=>x[2]===3)?1:0,y=w.slice();
 cc.forEach(([a,b],j)=>{let s=j<l?2:j===l&&c?3:1;
 if(a===b)y[a]=s===2?1:s===1?2:3;
 else {y[a]=s===1?2:3;y[b]=s===2?1:3;}
 });return y;
}
let words=0,comp=0,up=0,adddel=0,inv=0;
function check(w){words++;
 if(JSON.stringify(classes(w,"stack"))!==JSON.stringify(classes(w,"balance")))throw Error("matching");
 let a=direct(w),b=formula(w);if(a.join()!==b.join())throw Error("reflection "+w+" "+a+" "+b);comp++;
 let e=op(w,true);if(e){up++;if(op(e,false)?.join()!==w.join())throw Error("inverse");inv++;
 if(e.some((x,i)=>x!==w[i]&&((x&1)!==(w[i]&1)))){let z=op(e,true);if(!z||!z.some((x,i)=>(x&2)!==(e[i]&2)))throw Error("add delete");adddel++}
 }
}
function rec(w,m){if(!m){check(w);return}for(let i=0;i<4;i++)rec([...w,i],m-1)}
for(let m=0;m<=8;m++)rec([],m);
console.log({words,comp,up,adddel,inv})
