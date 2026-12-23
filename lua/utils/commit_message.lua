local function filter_lines(arr)
	local filtered = {}

	for _, value in ipairs(arr) do
		if not value:lower():find("interaction id", 1, true) then
			table.insert(filtered, value)
		end
	end
	return filtered
end

local generate_commit_message = function()
	vim.notify("Getting Changes...", vim.log.levels.INFO)

	local diff = vim.trim(vim.fn.system({ "git", "diff" }))
	local prompt_title = [[
Write a git commit message for the provided diff using ONLY this exact format (no markdown fences, no greetings, no extra text):

type(module): short imperative summary (max 72 chars)

Brief explanation of why these changes were made and their context (1-2 sentences).

- Change one
- Change two

Rules:
- Allowed types: feat, fix, refactor, style, docs, test, chore, perf
- Use the imperative mood ("add", "fix", "remove", not "added" or "fixes")
- Keep the explanation focused on the "why", not just repeating the bullets
- Keep bullet points concise and focused on the "what"
- Enforce exact line breaks: put one blank line after the summary line, one blank line after the explanation, and place every bullet point on its own separate line ending with a newline
- Always end the output with a trailing newline
- Output strictly the plain commit message text
]]
	local max_retries = 3
	local attempts = 1
	local generated_message = ""
	local success = false

	while attempts < max_retries and not success do
		attempts = attempts + 1

		vim.notify("Generating description...", vim.log.levels.INFO)
		generated_message = vim.fn.system({
			"gemini-api",
			"generate",
			"-m",
			"gemini-3.5-flash-lite",
			prompt_title .. " " .. diff,
		})

		if vim.v.shell_error == 0 then
			if not generated_message:lower():find("error", 1, true) then
				success = true
			end
		end
		if not success and attempts < max_retries then
			vim.notify(
				"Gemini generation failed, retrying in 20s (" .. attempts .. "/" .. max_retries .. ")...",
				vim.log.levels.WARN
			)
			vim.wait(20000)
		end
	end
	--
	if success then
		local lines_raw = vim.split(generated_message:gsub("\r\n", "\n"), "\n", { trimempty = false })
		local lines = filter_lines(lines_raw)
		vim.api.nvim_put(lines, "c", true, true)
	else
		vim.notify("Failed to generate message after " .. max_retries .. " attempts.", vim.log.levels.ERROR)
	end
end

vim.api.nvim_create_user_command("GenerateCommitMessage", generate_commit_message, {})
