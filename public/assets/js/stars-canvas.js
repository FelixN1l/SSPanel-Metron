(function(){
  try{
    var dpr = Math.max(1, Math.min(window.devicePixelRatio||1, 2));
    var canvas = document.createElement('canvas');
    canvas.id = 'star-canvas';
    canvas.style.position='fixed';
    canvas.style.top=0;
    canvas.style.left=0;
    canvas.style.zIndex=0;
    canvas.style.pointerEvents='none';
    var ctx = canvas.getContext('2d');
    function resize(){
      var w = window.innerWidth, h = window.innerHeight;
      canvas.width = Math.floor(w*dpr);
      canvas.height = Math.floor(h*dpr);
      canvas.style.width = w+'px';
      canvas.style.height = h+'px';
      ctx.setTransform(dpr,0,0,dpr,0,0);
    }
    var stars=[], layers=[{n:1800,s:1,spd:0.6},{n:900,s:2,spd:0.4},{n:450,s:3,spd:0.25}], h2=2000;
    function init(){
      stars=[]; var w=window.innerWidth;
      layers.forEach(function(L){
        for(var i=0;i<L.n;i++){
          stars.push({x:Math.random()*w,y:Math.random()*h2,s:L.s,spd:L.spd});
        }
      });
    }
    var last=performance.now();
    function tick(t){
      var dt=(t-last)/16.67; last=t; var w=window.innerWidth,h=window.innerHeight;
      ctx.clearRect(0,0,w,h);
      for(var i=0;i<stars.length;i++){
        var st=stars[i]; st.y-=st.spd*dt*2; if(st.y<-10) st.y+=h2+10;
        if(st.y<=h){ ctx.fillStyle='#fff'; ctx.fillRect(st.x,st.y,st.s,st.s); }
      }
      requestAnimationFrame(tick);
    }
    function start(){
      document.body.classList.add('has-canvas-stars');
      document.body.appendChild(canvas);
      resize(); init(); last=performance.now(); requestAnimationFrame(tick);
    }
    window.addEventListener('resize', resize);
    if(document.readyState==='loading') document.addEventListener('DOMContentLoaded', start); else start();
  }catch(e){}
})();






