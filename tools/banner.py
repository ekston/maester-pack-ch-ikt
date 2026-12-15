from PIL import Image, ImageDraw, ImageFont
W,H=1200,630; RED=(218,41,28); BG=(14,17,22); FG=(245,245,245); MUTED=(160,166,176)
im=Image.new('RGB',(W,H),BG); d=ImageDraw.Draw(im)
F='/usr/share/fonts/opentype/inter/'
def f(n,s): return ImageFont.truetype(F+n,s)
# subtle grid motif on right
for x in range(640,W,36):
    for y in range(36,H,36):
        d.ellipse([x-1.5,y-1.5,x+1.5,y+1.5],fill=(38,44,54))
# red square with Swiss cross: arms 6 units wide, 7 units long from centre edge (cross total 20x20 in 32 square)
S=150; x0,y0=80,80
d.rounded_rectangle([x0,y0,x0+S,y0+S],radius=14,fill=RED)
u=S/32; cx,cy=x0+S/2,y0+S/2
a=3*u; L=10*u
d.rectangle([cx-a,cy-L,cx+a,cy+L],fill=FG); d.rectangle([cx-L,cy-a,cx+L,cy+a],fill=FG)
d.text((x0+S+28,y0+42),"MAESTER PACK · CHIKT",font=f('Inter-Medium.otf',26),fill=MUTED)
d.text((x0+S+28,y0+78),"v0.1",font=f('Inter-Medium.otf',26),fill=MUTED)
d.text((80,300),"Swiss ICT minimum",font=f('InterDisplay-Bold.otf',72),fill=FG)
d.text((80,382),"standard 2023",font=f('InterDisplay-Bold.otf',72),fill=FG)
d.text((80,478),"Technical evidence from Microsoft 365",font=f('Inter-Regular.otf',32),fill=FG)
d.text((80,532),"Community pack · not affiliated with BACS or BWL",font=f('Inter-Regular.otf',22),fill=MUTED)
im.save('/mnt/project-files/swiss-pack/ch-ikt/assets/banner.png',optimize=True)
