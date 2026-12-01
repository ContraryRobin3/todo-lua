-- Table as a sequential list (1-indexed)
local languages = { "Lua", "C", "Rust" }
print(languages[1]) -- ouputs lua

-- Table as a dictionary / record
local task = {
	desc = "Learn Lua Tables",
	done = false,
}
print(task.desc) -- dot notation
print(task["done"]) -- bracket notation

-- Combining both: A list of task dictionaries
local tasks = {
	{ desc = "Install Lua", done = true },
	{ desc = "Build CLI Tracker", done = false },
}

for index, item in ipairs(tasks) do
	print(index, item.desc)
end
