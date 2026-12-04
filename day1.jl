d = Dict{Int64,Int64}()
function input(lst::Vector{Int64})
  max3prod = 1
  min3prod = 1
  for i in lst
    if haskey(d, i)
      d[i] = d[i]+1
    else
      d[i] = 1
    end
  end
  l = collect(values(d))
  sort!(l,rev= true)

  for i in 1:3
    k = first(k for (k,v) in d if v == l[i])
    max3prod *= k
    delete!(d, k)
    a = first(a for (a,b) in d if b == l[length(l)+1 - i])
    min3prod *= a
    delete!(d,a)
  end
  return "$max3prod $min3prod"
end

inp = parse.(Int, split(read("day1.txt", String)))


println(input(inp))
