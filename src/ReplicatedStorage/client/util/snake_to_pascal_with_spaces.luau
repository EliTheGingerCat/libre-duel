const function snake_to_pascal_with_spaces(snake: string): string
	-- i'm definitely making this more complicated than it needs to be (bad code alert!!)
	local formatted = string.split(snake)
	if formatted[1] then
		formatted[1] = string.upper(formatted[1])
	end
	for i, v in formatted do
		if v == "_" then
			formatted[i] = " "
			if formatted[i + 1] then
				formatted[i + 1] = string.upper(formatted[i + 1])
			end
		end
	end
	return table.concat(formatted)
end

return snake_to_pascal_with_spaces
