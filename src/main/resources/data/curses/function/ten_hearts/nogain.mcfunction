# Right after a beam: ignore anything counted as "damage dealt" so the beam never refills the bar.
scoreboard players set @s th_dealt 0
scoreboard players remove @s th_nogain 1
