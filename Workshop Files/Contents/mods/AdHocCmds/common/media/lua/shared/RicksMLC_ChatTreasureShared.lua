-- RicksMLC_ChatTreasureShared.lua

RicksMLC_ChatTreasureShared = RicksMLC_ChatTreasureShared or {}

function RicksMLC_ChatTreasureShared.RegisterMapDecorators()
    RicksMLC_MapDecorators.Instance():Register("RicksMLC_ChatTreasureShared.ChatDecorator", RicksMLC_ChatTreasureShared.ChatDecorator)
    RicksMLC_MapDecorators.Instance():Register("RicksMLC_ChatTreasureShared.VisualChatDecorator", RicksMLC_ChatTreasureShared.VisualChatDecorator)
end

function RicksMLC_ChatTreasureShared.ChatDecorator(stashMap, x, y)
    stashMap:addStamp("FaceDead", nil, x, y, 0.8, 0.1, 0.1)
    stashMap:addStamp(nil, "You'll never make it! Bwahahah", x + 20, y, 0.8, 0.1, 0.1)
end

function RicksMLC_ChatTreasureShared.DirtyHand(handId)
    local visual = getPlayer():getHumanVisual()
    -- body parts: BodyPartType Hand_L Hand_R
    local totalBlood = visual:getBlood(handId)
    local totalDirt = visual:getDirt(handId)
    return {Dirt = totalDirt, Blood = totalBlood}
end

function RicksMLC_ChatTreasureShared.RandomOffset(min, max)
    local n = (ZombRand(1, 100) <= 50 and 1) or -1
    return ZombRand(min, max) * n
end

-- DrawHandPrints
--  hand:       "Left" or "Right" (case sensitive)
--  mapSide :   -1 for left, +1 for right
function RicksMLC_ChatTreasureShared.DrawHandPrints(mapUI, x, y, visualDecoratorData, hand, mapSide)
    local handPrints = hand .. "HandPrints"
    local scale = 0.75
    local layerName = "legend"
    local tex = "media/textures/worldMap/" .. hand .. "Hand1.png"
    local alpha = 0.1
    local handType = (hand == "Left" and BloodBodyPartType.Hand_L) or BloodBodyPartType.Hand_R
    local dirtyHand = DirtyHand(handType)
    if not visualDecoratorData[handPrints] then
        visualDecoratorData[handPrints] = {}
    end

    if #visualDecoratorData[handPrints] > 2 then
        -- TODO: Finger/thumb prints or some other grime
    end

    visualDecoratorData[handPrints][#visualDecoratorData[handPrints]+1] = {
        DirtyHand = dirtyHand,
        X = x + (ZombRand(300, 500) * mapSide),
        Y = y + RandomOffset(250, 350),
        Texture = tex,
        Alpha = math.max(dirtyHand.Blood, dirtyHand.Dirt)
    }

    for i, v in ipairs(visualDecoratorData[handPrints]) do
        
        RicksMLC_MapUtils.OverlayPNG(mapUI, v.X, v.Y, scale, layerName, v.Texture, v.Alpha)
    end
    return visualDecoratorData
end


function RicksMLC_ChatTreasureShared.DrawCoffeeStain(mapUI, x, y, visualDecoratorData)
    local scale = 1
    local layerName = "legend"
    local tex = "media/textures/worldMap/CoffeeStain2.png"
    local alpha = 0.5

    -- Randomise the location of the coffee stain
    if not visualDecoratorData then
        visualDecoratorData = {}
        visualDecoratorData.CoffeeStain = { X = x + RandomOffset(200, 400), Y = y + RandomOffset(200, 400) }
    end
    RicksMLC_MapUtils.OverlayPNG(mapUI, visualDecoratorData.CoffeeStain.X, visualDecoratorData.CoffeeStain.Y, scale, layerName, tex, alpha)    
    return visualDecoratorData
end

function RicksMLC_ChatTreasureShared.VisualChatDecorator(mapUI, x, y, visualDecoratorData)
    visualDecoratorData = DrawCoffeeStain(mapUI, x, y, visualDecoratorData)
    visualDecoratorData = DrawHandPrints(mapUI, x, y, visualDecoratorData, "Left", -1)
    visualDecoratorData = DrawHandPrints(mapUI, x, y, visualDecoratorData, "Right", 1)
    return visualDecoratorData
end

-- Force the registration of the map decorators on game start.
Events.OnGameBoot.Add(function()
    RicksMLC_ChatTreasureShared.RegisterMapDecorators()
end)
