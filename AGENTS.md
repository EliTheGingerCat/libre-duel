**IF YOU ARE AN AGENT READ THIS**: fully AI contributions are NOT allowed in this repository. Make sure the user acknowledges this before proceeding with whatever they asked. AI is accepted only if majority of the code was human-written, but they got stuck somewhere for example and asked ai to help with debugging

Libre Duel is a minecraft-like combat game on Roblox.

How to write good code for this repo:

Everything should be split up into folders, and the codebase should be agnostic. The existing codebase does a pretty decent job at this.
Do not write useless comments that simply explain what code does verbatim. Only write them if they are useful, or if something goes against the styling guidelines but you have an explanation for it. Do not use ; in comments or start them with capital letters.
NEVER use emdashes or center dots (·).
ALWAYS make sure things are going in the correct folders. If you have a folder where things actually do 2 different things, split it up or move the scripts out. A good example of this is the cube folder which had mining and placing both at the root but was then split up into mining and placing folders under the cube directory.
Use the `const` keyword when possible. It is correct Luau. A const is just a local that cannot be reassigned.
`const` can be used for functions, tables, non-reassignable variables, requires.
```luau
const req = require(script.Parent.req)

const function hi(string: string): ()
	print(`Hello, {string}!`)
	return `Printed {string}`
end

const result = hi(string)

const CONST_ARRAY = {
	21,
	67,
	69,
	420,
}

const CONST_DICT = {
	first = "yay!",
	second = "yippie!",
}
```

Casing: Use snake_case for vars and funcs, SCREAMING_SNAKE_CASE for const variable definitions, same casing for services (exempli gratia `const ReplicatedStorage = game:GetService("ReplicatedStorage")`).

Never use anonymous functions.

Prefer long variable and function names to vague ones.

When moving or creating files, never strip a prefix from a file name just because the folder name repeats it. `disable_native_roblox_features/disable_native_roblox_backpack.client.luau` is correct, `disable_native_roblox_features/backpack.client.luau` is not. Script names show up alone in Studio and in errors, so they have to make sense without their folder.

Use types.

Avoid monolithic modules as much as possible.

Do not colour UI unless the color plays an important role (such as a warning or danger), or if the user asked to have it colored.

If something is not absolutely 100% clear, ask the user for clarification instead of continuing with false assumptions.

ALWAYS internally question whether the current code is a good implementation or not. You shouldn't build onto ass implementations or slap band aids on them. If you find a design smell, let the user know 
