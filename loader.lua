-- DexExplorerPlus + bundled Lunatic bridge 1.0.0.
-- Upload the patched out.lua to your Dex repository before using this loader.
-- Only use on projects you own or are authorized to inspect.
local url = "https://raw.githubusercontent.com/nexusstudioserver-rgb/DexExplorerPlus/main/out.lua?build=lunatic-1.0.0"
assert(type(loadstring) == "function", "Dex loader: loadstring is unavailable")
local downloaded, source = pcall(function() return game:HttpGet(url) end)
assert(downloaded, "Dex download failed: " .. tostring(source))
assert(type(source) == "string" and #source > 50000, "Dex download returned no usable source")
assert(source:find('local DEX_LUNATIC_BUILD = "1.0.0"', 1, true), "This is the old Dex build. Upload the patched out.lua first.")
local chunk, compileError = loadstring(source, "Dex-Lunatic-1.0.0")
assert(chunk, "Dex compile failed: " .. tostring(compileError))
local ok, result = pcall(chunk)
assert(ok, "Dex startup failed: " .. tostring(result))
print("Dex Lunatic bridge 1.0.0 loaded. Open an authorized script with View Script.")
return result
