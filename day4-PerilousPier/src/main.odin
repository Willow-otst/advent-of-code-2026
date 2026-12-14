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

        outer: for minLen < maxLen {
            for char, ref in code {

                if char != '?' &&
                    rune(code[ref % minLen]) != '?' &&
                    rune(code[ref % minLen]) != char {
                        minLen += 1
                        break
                    }

                // fmt.println(ref, len(code)-1, rune(code[ref % minLen]), char)
                if ref == len(code)-1 {
                    break outer
                }
            } // inner for
        } // outer for
        fmt.println(minLen, code)
        return minLen
    } // Find min

    answer1: int
    for line in lines {
        answer1 += findMinCode(line)
    }

    fmt.println("a1: ", answer1)

}
