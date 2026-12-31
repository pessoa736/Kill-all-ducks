


function create_ducks_space(game)
	local space = {}
	
	function space:launch()
	 local duck = {}
		duck.cur_spr = 1

		duck.size = (math.random(9, 15)/10)*16
		
		duck.pos = vec(
		 math.random(
			 (game.spawzone_x or 0), 
				(game.spawzone_w or 240)
			),
			136+16
		):clamp(duck.size, 240-duck.size)
		
		duck.angle = math.pi*math.random(-100, 100)/200
		duck.anglevel = math.random(-200, 200)/20000
		
		duck.vel = vec(
		 math.random(0, 1)==1 and 
			 math.random(100, 200)/150 or
				math.random(-200, 100)/150, 
			(-8+math.random(-10, 15)/10)/2
		)
		
		duck.acel = vec(
		 0,
			4.9/(60*2)
		)
		
		table.insert(self, duck)
	end
	
	function space:update()
	 for idx, duck in ipairs(self) do
		  local before = duck.pos
		  duck.vel = duck.vel + duck.acel
				duck.pos = duck.pos + duck.vel
				duck.angle = duck.angle + duck.anglevel
				
    local hit = vec(0, 0)
    for i = -1, 1 do
      for j = -1, 1 do
        ---@type vec
        local dis = vec(i, j):rotate(duck.angle)*(duck.size/2)
        ---@type vec
        local p = (duck.pos + dis):wrap(240*8, 136*8)
        if mget(p.x/8, p.y/8) == 1 then
          hit = hit+ dis
        end
      end
    end

    if hit:len() > 0.01 then
      local n = -hit:norm()
      local speed = duck.vel:dot(n)
      if speed < 0 then
        duck.anglevel = math.atan(hit:cross(duck.vel), hit:dot(duck.vel))/50
        duck.pos = before
        duck.vel = (duck.vel - n*(2*speed))*0.8
      end
    end
				
				if duck.pos.y > 
				  136 + vec(1, 1):rotate(math.pi/4).y*duck.size then
				 table.remove(self, idx)
				end
		end
	end
	
	function space:draw() 
	 for idx, duck in ipairs(self) do
		 local p = {}
			local count = 1
			for i = -1, 1  do
			 for j = -1, 1 do
				 ---@type vec
				 local dis = vec(i, j):rotate(duck.angle)*(duck.size/2)
			
				 ---@type vec
				 p[count] = duck.pos + dis
					count=count+1
				end
			end
			for i = 1, count do
			 pix(p[i], 2)
			end
		end
	end
	
	return space
end

