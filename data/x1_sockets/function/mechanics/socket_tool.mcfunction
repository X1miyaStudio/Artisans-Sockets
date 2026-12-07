tag @s add x1_socket_tool
scoreboard players set @s x1_socket_craft 0
execute at @s as @e[type=minecraft:item,tag=!x1_socket_tool,distance=..1.5] if items entity @s contents #x1_sockets:valid_gems run tag @s add x1_socket_gem_candidate
execute at @s as @e[type=minecraft:item,tag=x1_socket_gem_candidate,distance=..1.5,sort=nearest,limit=1] run function x1_sockets:mechanics/dispatch_gem
execute at @s run tag @e[type=minecraft:item,tag=x1_socket_gem_candidate] remove x1_socket_gem_candidate
execute if entity @s[tag=x1_socket_done] at @s run playsound minecraft:block.anvil.use master @a[distance=..12] ~ ~ ~ 0.7 1.15
execute if entity @s[tag=x1_socket_done] at @s run particle minecraft:enchant ~ ~0.35 ~ 0.25 0.2 0.25 0.05 18 force
tag @s remove x1_socket_tool
tag @s remove x1_socket_done
