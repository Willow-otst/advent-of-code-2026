package main

// std
import "core:fmt"
import "core:strings"
import "core:slice"
import "core:unicode/utf8"

// src
import "aoc:utils"

main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()


    findMin :: proc(code: string) -> int {
        length: int = 1
        searching: bool = true

        search: for true {
            view: [dynamic]rune
            for i in 0..<length {
                append(&view, '?')
            }

            for offset: int = 0; offset < len(view); offset += 1 {
                for segment: int = 0; segment < len(code); segment += 1 {
                    target: int = segment * length
                    if target > len(code) { break }

                    v: rune = rune(view[offset])
                    if offset + target >= len(code) { break }
                    t: rune = rune(code[offset + target])

                    // fmt.println(v, t, offset, segment, target)
                    if t == '?' { continue }
                    if v == '?' {
                        view[offset] = t
                        v = t
                    }
                    if t != v {
                        length += 1
                        continue search
                    }
                }
            }
            break
        }
        return length
    }

    answer1: int

    for line in lines {
        answer1 += findMin(line)
    }
    // findMin(lines[0])
    // fmt.println(findMin(lines[2]))

    // part 2
    answer2: int
    fullStr: string
    for line in lines {
        fullStr = strings.concatenate({fullStr, line})
    }
    // fmt.println(fullStr)
    answer2 = findMin(fullStr)

    fmt.println("a1: ", answer1)
    fmt.println("a2: ", answer2)
}
