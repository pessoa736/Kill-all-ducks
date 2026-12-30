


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
		duck.p = {}
		duck.size = (math.random(5, 15)/10)*8
		
		duck.p[1] = vec(duck.size/2, duck.size/2)
		duck.p[2] = vec(duck.size/2, -duck.size/2)
		duck.p[3] = vec(-duck.size/2, duck.size/2)
		duck.p[4] = vec(-duck.size/2, -duck.size/2)
		
		duck.ponto_proximo = function(self, point)
		 local maior = 0
			local index = 1
		 for i = 1, 4 do
			 local dis = self.p[i] - point
			 if dis:dot(dis) >= maior then 
				 maior = dis:dot(dis)
					index = i
				end
			end
			return index
		end
		
		
		duck.angle = 0
		
		duck.vel = vec(
		 math.random(-200, 200)/100, 
			(-8+math.random(-10, 15)/10)/2
		)
		
		duck.acel = vec(
		 0,
			9.8/(60*2)
		)
		
		table.insert(self, duck)
	end
	
	function space:update()
	 for idx, duck in ipairs(self) do
		  duck.vel = duck.vel + duck.acel
				duck.pos = duck.pos + duck.vel
				
				if duck.pos.x <= 0 then 
				 duck.pos.x = 0 
				 duck.vel.x = -duck.vel.x/2
				end
				
				if duck.pos.x >= 240-16 then 
				 duck.pos.x = 240-16 
				 duck.vel.x = -duck.vel.x/2
				end
				
		end
	end
	
	function space:draw() 
	 for idx, duck in ipairs(self) do
			spr(duck.cur_spr, duck.pos, -1, 2)
		end
	end
	
	return space
end

