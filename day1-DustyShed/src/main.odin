package main

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    if len(os.args) < 2 {
        fmt.println("Usage: program <input_file>")
        return
    }

    path: string = os.args[1]

    contents: []u8
    err: os.Error

    contents, err = os.read_entire_file(path, context.allocator)
    if err != nil {
        fmt.println("Error reading file:", err)
        return
    }
    defer delete(contents)

    lines: []string
    lines, err = strings.split_lines(string(contents))
    if err != nil {
        fmt.println("Error splitting lines:", err)
        return
    }
    defer delete(lines)

    entries: map[string]int = make(map[string]int)
    defer delete(entries)

    key: string
    value: int
    ok: bool

    for line in lines {
        if value, ok := entries[line]; !ok {
            entries[line] = 1
        } else {
            entries[line] = value + 1
        }
    }

    for key, value in entries {
        fmt.printf("%s : %d\n", key, value)
    }
}
