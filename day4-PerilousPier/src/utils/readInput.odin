package utils

import "core:fmt"
import "core:os"
import "core:mem"
import "core:strings"
import "core:slice"


GetFileLines :: proc() -> ([]u8, []string) {
    // Read Input File
    assert(!(len(os.args) < 2), "Usage: program <input_file>")

    path: string = os.args[1]
    contents: []u8
    os_err: os.Error
    contents, os_err = os.read_entire_file(path, context.allocator)
    assert(os_err == nil, fmt.tprintf("Error reading file: %v", os_err))

    // convert to lines
    trimmed: string
    lines: []string
    alloc_err: mem.Allocator_Error

    trimmed = strings.trim_space(string(contents))
    lines, alloc_err = strings.split_lines(trimmed)
    assert(alloc_err == nil, fmt.tprintf("Error splitting lines: %v", alloc_err))


    // lines is a view into contents so both must be returned to caller so that
    // they can be freed in the owning scope
    return contents, lines
}
