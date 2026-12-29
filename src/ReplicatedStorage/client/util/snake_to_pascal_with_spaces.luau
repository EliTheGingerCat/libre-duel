-- Attribution: DarkenedRing

const function snake_to_pascal_with_spaces(str: string): string
	str = str:gsub("^(%l)", function(letter)
		return string.upper(letter)
	end):gsub("_(%l)", function(letter)
		return " " .. string.upper(letter)
	end)

	return str
end

return snake_to_pascal_with_spaces
