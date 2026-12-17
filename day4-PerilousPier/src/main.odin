package main

// std
import "core:fmt"
import "core:strings"
import "core:slice"
import "core:unicode/utf8"

// src
import "utils"

main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()


    findMin :: proc(code: string) -> int {
        length: int = 1
        searching: bool = true
        for searching {
            view: [dynamic]rune
            for i: int = 0; i < length; i += 1 {
                append(&view, '?')
            }
            for i: int = 0; i < len(code); i += 1 {
                a, b: rune
                a = rune(code[i])
                b = rune(view[i % length])
                // fmt.println(a, b, length, i % length, view)

                if a == '?' {
                    if i == len(code)-1 {
                        searching = false
                    }
                    continue
                }
                if b == '?' {
                    view[i % length] = a
                    b = a
                }
                if a != b {
                    length += 1
                    break
                }
                if i == len(code)-1 {
                    searching = false
                }
            }
        }

        return length
    }

    answer1: int

    for line in lines {
        answer1 += findMin(line)
    }
    // fmt.println(findMin(lines[5]))

    fmt.println("a1: ", answer1)

}
