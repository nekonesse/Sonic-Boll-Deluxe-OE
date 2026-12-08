

size=global.size[p2]
shielded=global.shielded[p2]

charm_init()

charm_run("start")
if (p2==0) a11y_say("Level start. "+string(global.levelname)+". Lives "+string(global.lifes),1)
