local DATA_FILE = "task.txt"

-- Load tasks from file to Lua Table
local function load_tasks()
	local tasks = {}
	local file = io.open(DATA_FILE, "r")

	-- If the file doesn't exist yet, return an empty table
	if not file then
		return tasks
	end

	for line in file:lines() do
		-- capture status ('x' or ' ') and the task description
		local status_char, desc = line:match("^%[([x ])%] (.+)$")
		if desc then
			table.insert(tasks, {
				done = (status_char == "x"),
				desc = desc,
			})
		end
	end

	file:close() -- This is equivalent to file.close(file) the : passes the obj as the first arg
	return tasks
end

local function save_tasks(tasks)
	local file = io.open(DATA_FILE, "w")

	if not file then
		print("Error could not open " .. DATA_FILE .. " for writing.")
		return
	end

	for _, task in ipairs(tasks) do
		local status = task.done and "x" or " "
		file:write(string.format("[%s] %s\n", status, task.desc))
	end
	file:close()
end

local function list_tasks(tasks)
	if #tasks == 0 then
		print("No tasks found! Add one with: lua todo.lua add 'Learn Lua'")
		return
	end

	print("\n--- Your Task ---")
	for i, task in ipairs(tasks) do
		local mark = task.done and "✓" or " "
		print(string.format("%d. [%s] %s", i, mark, task.desc))
	end
	print("------------------\n")
end

local command = arg[1]
local tasks = load_tasks()

if command == "add" and arg[2] then
	table.insert(tasks, { done = false, desc = arg[2] })
	save_tasks(tasks)
	print("Added: " .. arg[2])
elseif command == "done" and arg[2] then
	local idx = tonumber(arg[2])
	if idx and tasks[idx] then
		tasks[idx].done = true
		save_tasks(tasks)
		print("Completed task #" .. idx .. ": " .. tasks[idx].desc)
	else
		print("Error: Invalid task number.")
	end
elseif command == "remove" and arg[2] then
	local idx = tonumber(arg[2])
	if idx and tasks[idx] then
		local removed = table.remove(tasks, idx)
		save_tasks(tasks)
		print("Removed task #" .. idx .. ": " .. removed.desc)
	else
		print("Error: Invalid task number.")
	end
elseif command == "clear" then
	for i = #tasks, 1, -1 do
		if tasks[i].done == true then
			local removed = table.remove(tasks, i)
			save_tasks(tasks)
			print("Removed task #" .. i .. ": " .. removed.desc)
		end
	end
elseif command == "list" or not command then
	list_tasks(tasks)
else
	print("Usage: lua todo.lua [list | add 'task' | done <number> | remove <number>]")
end
