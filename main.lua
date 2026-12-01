-- Мод «Слой» для Balatro (Steamodded)
LAYER = LAYER or {}
LAYER.mod = SMODS.current_mod

local function load(path)
    local chunk, err = SMODS.load_file(path)
    assert(chunk, err)
    chunk()
end

load('src/atlases.lua')
load('src/layer.lua')
load('src/ui.lua')
load('src/seal.lua')
load('src/jokers.lua')
load('src/consumables.lua')
load('src/decks.lua')
load('src/blinds.lua')
load('src/tags.lua')
load('src/hands.lua')
load('src/challenges.lua')
