printh("success")

local s = shash_lib.new(4)
local obj1 = { name = "randy" }
local obj2 = { name = "robert" }
s:add(obj1, 4, 4, 4, 4)
s:add(obj2, 4, 4, 4, 4)

local cnt

cnt = 0
s:each(obj1, function() cnt = cnt + 1 end)
assert(cnt == 1)

s:update(obj2, 7, 7)

cnt = 0
s:each(obj1, function() cnt = cnt + 1 end)
assert(cnt == 1)

s:update(obj2, 8, 8)

cnt = 0
s:each(obj1, function() cnt = cnt + 1 end)
assert(cnt == 0)

s:update(obj1, 5, 5)

cnt = 0
s:each(obj1, function() cnt = cnt + 1 end)
assert(cnt == 1)

s:remove(obj2)

cnt = 0
s:each(obj1, function() cnt = cnt + 1 end)
assert(cnt == 0)
