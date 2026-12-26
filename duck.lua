


function create_ducks_space(game)
	local space = {}
	
	function space:launch()
	 local duck = {}
		duck.cur_spr = 1
		
		duck.pos = vec(
		 math.random(
			 game.spawzone_x or 0, 
				game.spawzone_w or 240
			),
			136+16
		)
		
		duck.angle = 0
		duck.size = (math.random(5, 15)/10)*8
		
		duck.vel = vec(
		 math.random(-200, 200)/100, 
			(-8+math.random(-10, 15)/10)/9.8
		)
		
		duck.acel = vec(
		 0,
			1/(9.8*60)
		)
		
		table.insert(self, duck)
	end
	
	function space:update()
	 for idx, duck in ipairs(self) do
		  duck.vel = duck.vel + duck.acel
				duck.pos = duck.pos + duck.vel
		end
	end
	
	function space:draw() 
	 for idx, duck in ipairs(self) do
			spr(duck.cur_spr, duck.pos)
		end
	end
	
	return space
end

