function solve()
j = String[]

for line in eachline("day8.txt")
    k = split(line)
    push!(j, k[end])
end

seed = j[1]
pass_start=parse(Int64,j[2])
pass_length=parse(Int64,j[3])
println(pass_length,pass_start)
start = 1
copy_length= 1
size = pass_start+pass_length
while length(seed)<= size
  seed = seed*reverse(seed[start:start+copy_length-1])
  start +=1 
  copy_length+=1
end

  
println(seed[pass_start:pass_length+pass_start-1])
end
solve()

