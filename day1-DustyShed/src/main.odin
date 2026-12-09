package main

import "core:fmt"
import "core:mem"
import "core:os"
import "core:slice"
import "core:strings"
import "core:strconv"

main :: proc() {
    if len(os.args) < 2 {
        fmt.println("Usage: program <input_file>")
        return
    }

    path: string = os.args[1]

    contents: []u8
    os_err: os.Error

    contents, os_err = os.read_entire_file(path, context.allocator)
    if os_err != nil {
        fmt.println("Error reading file:", os_err)
        return
    }
    defer delete(contents)

    lines: []string
    alloc_err: mem.Allocator_Error

    lines, alloc_err = strings.split_lines(string(contents))
    if alloc_err != nil {
        fmt.println("Error splitting lines:", alloc_err)
        return
    }
    defer delete(lines)

    entries: map[int]int = make(map[int]int)
    defer delete(entries)

    value: int
    ok: bool

    for line in lines {
        key: int
        key, ok = strconv.parse_int(line)
        if !ok { continue }
        if value, ok = entries[key]; !ok {
            entries[key] = 1
        } else {
            entries[key] = value + 1
        }
    }

    sorted: []slice.Map_Entry(int, int)
    sorted, alloc_err = slice.map_entries(entries)
    if alloc_err != nil {
        fmt.println("Error extracting entries:", alloc_err)
        return
    }
    defer delete(sorted)

    slice.sort_by(sorted, proc(a, b: slice.Map_Entry(int, int)) -> bool {
        return a.value > b.value
    })

    answer1, answer2: int = 1, 1
    for entry in sorted[:3] {
        answer1 *= entry.key
        fmt.printfln("%d: %d", entry.key, entry.value)
    }

    fmt.println("======")

    for entry in sorted[len(sorted) - 3:] {
        answer2 *= entry.key
        fmt.printfln("%d: %d", entry.key, entry.value)
    }
    fmt.printfln("answer1: %d : answer2: %d", answer1, answer2)
}
