package main

import "core:fmt"
import "core:strings"
import "core:slice"

import "utils"

main :: proc() {
    content: []u8;   defer delete(content)
    lines: []string; defer delete(lines)
    content, lines = utils.GetFileLines()

    // TODO some solve here

    fmt.println("a1: ", answer1)

}
