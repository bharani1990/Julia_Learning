function mult_iter(x, y)
    result = 0
    for i in 1:y
        result += x
        println("$i\t$x * $y = $result")
    end
    println("Final Result = $result")
    return result
end

function mult_recur(x, y)
    if y == 1
        println("mult_recur($x, $y) \t = $x\n")
        return x
    else
        println("mult_recur($x, $y) \t = $x + mult_recur($x, $(y - 1))")
        return x + mult_recur(x, y - 1)
    end
end

function fibo_iter(x)
    f1, f2 = (0, 1)
    println("\nF_0 = 0")
    for i in 1:x
        f1, f2 = (f2, f1 + f2)
        println("F_$i = $f1")
    end
    println("\nFinally, $f1\n")
    return f1
end

function fibo_recur(x)
    if x < 2
        println("\nB_0 = 0")
        return x
    else
        println("F_$x = F_$(x - 1) + F_$(x - 2)")
        fibo_recur(x - 1) + fibo_recur(x - 2)
    end
end

function towersofhanoi(disks, from, to, spare)
    if disks == 1
        println("Move disk from $from to $to")
    else
        towersofhanoi(disks - 1, from, spare, to)
        towersofhanoi(1, from, to, spare)
        towersofhanoi(disks - 1, spare, to, from)
    end
end
