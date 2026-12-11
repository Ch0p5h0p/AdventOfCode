
local ids = {}

for line in io.lines("input") do
    if ids[line] == nil then
        ids[line] = 1
    else
        ids[line] = ids[line] + 1
    end
end 

local maxes = {
    0,
    0,
    0,
}

for id, count in pairs(ids) do
    for i = 1, #maxes do
        if ids[maxes[i]] == nil then
            table.insert(maxes, i, id)
            table.remove(maxes)
            goto continue
        end

        if count > ids[maxes[i]] then
            table.insert(maxes, i, id)
            table.remove(maxes)
            break
        end
        ::continue::
    end
end

print("Top 3: "..table.concat(maxes, ", "))

local product = 1
for i = 1, #maxes do
    product = product * maxes[i]
end

print("Max product: "..product)


local mins = {
    0,
    0,
    0,
}

for id, count in pairs(ids) do
    for i = 1, #mins do
        if ids[mins[i]] == nil then
            table.insert(mins, i, id)
            table.remove(mins)
            goto continue
        end

        if count < ids[mins[i]] then
            table.insert(mins, i, id)
            table.remove(mins)
            break
        end
        ::continue::
    end
end

print("Top 3: "..table.concat(mins, ", "))

local product = 1
for i = 1, #mins do
    product = product * mins[i]
end

print("Min product: "..product)
