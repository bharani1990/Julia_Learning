function linearsearch(haystack, needle)
    flag = false
    for i in eachindex(haystack)
        check = (haystack[i] == needle)
        if check
            flag = true
        end
        println("Index[$i] = $(haystack[i]) == $needle? ", check)
    end
    if flag
        println("\n$needle yes")
    else
        println("\n$needle no")
    end
    return flag
end

function guessinggame()
    lower = 0
    upper = 100
    attempts = 1
    gameinstruction = "
    This is a multiline comment in Julia
    It spans multiple lines and is useful for
    providing detailed explanations or temporarily
    disabling blocks of code. When ready, press Enter
    "
    println(gameinstruction)
    readline()
    while true
        guess = lower + round(Int, (upper - lower) / 2, RoundUp)
        if attempts > 7
            break
        end
        print("I guess ", guess, ".\n[l]ower, [h]igher or [c]orrect? ")
        input = readline()
        while input ∉ ["l", "h", "c"]
            print("Please enter [l], [h] or [c]: ")
            input = readline()
        end
        if input == "l"
            upper = guess
        elseif input == "h"
            lower = guess
        else
            break
        end
        attempts += 1
    end
    if attempts > 7
        println("\nI think I am giving up! Also, i think you are cheating!")
    elseif attempts == 1
        println("\nI win! Yippee! First guess baby!")
    else
        println("\nI win! It took me $attempts guesses. Still, i win")
    end
end
