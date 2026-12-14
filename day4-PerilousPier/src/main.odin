package main

import "core:fmt"
import "core:strings"
import "core:slice"

import "utils"

main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()

    // for line in lines {
    //     fmt.println(line)
    // }

    // abcdefg
    // 0123456
    // ^^ x
    // 0123012
    // ^   ^

    findMinCode :: proc(code: string) -> int {
        elements: [dynamic]rune
        for char in code {
            if char == '?' { continue }
            if slice.contains(elements[:], char) { continue }
            append(&elements, char)
        }

        minLen, maxLen: int
        minLen = len(elements)
        if minLen <= 1 {
            return 1
        }
        maxLen = len(code)-1

        for i: int = 0; i <= minLen; i += 1 {
            unique: [dynamic]rune
            for j: int = i; j <= maxLen; j += minLen {
                char: rune = rune(code[j])
                if (char != '?' && !slice.contains(unique[:], char)) {
                    append(&unique, char)
                }
            }
            if len(unique) > 1 {
                i = 0
                minLen += 1
            }
        }

        return minLen
    } // Find min

    answer1: int
    for line in lines {
        answer1 += findMinCode(line)
        fmt.println(findMinCode(line), line)
    }

    fmt.println("a1: ", answer1)

}
