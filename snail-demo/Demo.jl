module Demo


using FunctionalCollections


function f1()
   A = @Persistent [1, 2, 3]
end

function f2()
   append(f1(), [4, 5, 6])
end


end
