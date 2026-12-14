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
        chars := utf8.string_to_runes(code)

        for length := 1; length <= len(chars); length += 1 {
            valid := true

            for i := length; i < len(chars); i += 1 {
                if chars[i] != '?' &&
                    chars[i] != '?' && // instruction position might be unknown
                    chars[i] != chars[i % length] {
                        valid = false
                        break
                    }
            }

            if valid {
                return length
            }
        }

        return len(chars)
    }

    answer1: int

    for line in lines {
        answer1 += findMin(line)
    }

    fmt.println("a1: ", answer1)

}
