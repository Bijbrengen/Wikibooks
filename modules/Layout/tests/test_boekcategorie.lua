-- Execute from the repository root: luatex --luaonly modules/Layout/tests/test_boekcategorie.lua
-- A small Scribunto stub exercises the actual Book and Series content modules.
local title
mw = {
    title = {
        getCurrentTitle = function() return title end,
        new = function() return { exists = false } end,
    },
}

local array = { search = function() return false end }
local extract = {}
local text = { trim = function(s) return s end }
local function include(...)
    local values = {}
    for i, name in ipairs({...}) do
        values[i] = ({ array = array, extract = extract, text = text })[name] or {}
    end
    return table.unpack(values)
end

local cases = {
    { "book root", 0, false, "Leertaal", true },
    { "series root", 0, false, "Onderwijs", true },
    { "chapter", 0, true, "Leertaal/Inleiding", false },
    { "print version", 0, true, "Leertaal/Printversie", false },
    { "template test book", 10, true, "Sjabloon:Opmaak/Test/Book", false },
    { "template test series", 10, true, "Sjabloon:Opmaak/Test/Reeks", false },
    { "template root", 10, false, "Sjabloon:Opmaak", false },
    { "user root", 2, false, "Gebruiker:Voorbeeld", false },
    { "talk root", 1, false, "Overleg:Leertaal", false },
}

for _, directory in ipairs({"modules/Layout", "modules/Module_Layout"}) do
    for _, name in ipairs({"Book", "Series"}) do
        local content = dofile(directory .. "/Production/Content/" .. name .. ".lua")
        for _, case in ipairs(cases) do
            title = { namespace = case[2], isSubpage = case[3], prefixedText = case[4], subpageText = case[4]:match("[^/]+$") }
            local call = { include = include, language_path = "nl", message = { OBJECT = { BOOKSHELF = "Boekenplank" } }, unnamed = {}, part = {}, collection = {}, progress = 50 }
            local categories = content.main(call).content.categories
            local has_book = categories:find("[[Categorie:Boek]]", 1, true) ~= nil
            assert(has_book == case[5], directory .. "/" .. name .. ": " .. case[1])
            local has_phase = categories:find("[[Categorie:Fase 2]]", 1, true) ~= nil
            assert(has_phase == (title.subpageText ~= "Printversie"), "phase category must remain unchanged")
        end
        print(directory .. "/" .. name .. ": " .. #cases .. " scenarios OK")
    end
end
