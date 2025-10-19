function cuberoot_guessandcheck(x)
    counter = 1
    for g in 0:abs(x)
        if g^3 > abs(x)
            println("\n$x is not a perfect cube. Sorry!")
            break
        end
        if g^3 != abs(x)
            println(counter, "\tGuess = $g\tGuess cubed = $(g^3)")
            counter += 1
        else
            if x < 0
                g = -g
            end
            println(counter, "\tGuess = $g\tGuess cubed = $(g^3)")
            println("\n The cube root of the number $x is $g")
            break
        end
    end
end

function cuberoot_approxsol(x)
    guess = 0.0
    counter = 1
    increment = 0.01
    sensitivity = 0.1

    while abs(guess^3 - x) ≥ sensitivity && abs(guess^3) ≤ abs(x)
        println(counter, "\tGuess = $guess\tGuess cubed = $(guess^3)")
        guess += increment
        counter += 1
    end

    println(counter, "\tGuess = $guess\tGuess cubed = $(guess^3)")
    guess = round(guess, digits=2)
    x < 0 ? guess = -guess : guess = guess
    println("\nThe cube root of $x is approx = $guess")
end

function cuberoot_binarysearch(x)
    low = 0
    high = x
    guess = (low + high) / 2
    counter = 1
    sensitivity = 0.01

    while abs(guess^3 - x) ≥ sensitivity
        println(counter, "\tGuess = $guess\tGuess cubed = $(guess^3)")
        if abs(guess^3) < abs(x)
            low = guess
        else
            high = guess
        end
        guess = (low + high) / 2
        counter += 1
    end
    println(counter, "\tGuess = $guess\tGuess cubed = $(guess^3)")
    guess = round(guess, digits=2)
    println("\nThe cube root of $x is approx = $guess")
end
