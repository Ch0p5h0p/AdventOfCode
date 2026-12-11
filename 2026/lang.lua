#!/usr/bin/env lua

local languages = {
    "Rust",
    "C",
    "C++",
    "Zig",
    "Forth",
    "Odin",
    "Haskell",
    "OCaml",
    "Lua",
    "Python",
}

math.randomseed(os.time())
print("Language: " .. languages[math.random(1,#languages)])
