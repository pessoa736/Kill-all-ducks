-- repo: https://github.com/pessoa736/Kill-all-ducks.git
-- title:   kill-all-ducks
-- author:  pessoa736(davi passos), github.com/pessoa736.
-- desc:    just kill all ducks
-- site:    https://github.com/pessoa736/Kill-all-ducks
-- license: MIT License 
-- version: 0.1
-- script:  lua
-- clock:   3.58
-- lua:     5.5

require "duck"
t = 0

function BOOT()
 ducks = create_ducks_space({spawzone_x = 0, spawzone_w = 240})
end


function TIC()
 if t%30==0 and #ducks< 10  then 
  trace(#ducks);ducks:launch() 
 end
	ducks:update()
	cls()
	
	ducks:draw()
	
	
	t=t+1
end

