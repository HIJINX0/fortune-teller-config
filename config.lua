Config = {}

-- ============================================
-- DEBUG SETTINGS
-- ============================================
Config.Debug = false -- Enable debug prints in console

-- ============================================
-- NPC CONFIGURATION
-- ============================================
Config.Blip = {
    Allowed = true,
    Name = "Fortune Teller",
    sprite = 587827268, -- Blip sprite hash (tarot card style)
    Pos = vector3(-308.39, 800.23, 118.98),
}

Config.Npc = {
    Pos = vector4(-308.39, 800.23, 118.98, 180.0), -- x, y, z, heading (Valentine example)
    distanceRemoveNpc = 50.0, -- Distance to remove/spawn NPC
    Allowed = true,
    Model = "CS_MP_TRAVELLINGSALESWOMAN", -- Fortune teller NPC model
    Scenario = "WORLD_HUMAN_SIT_GROUND", -- Animation/scenario for the NPC
}

-- ============================================
-- INTERACTION SETTINGS
-- ============================================
Config.InteractionDistance = 2.0 -- Distance in meters to show prompt
Config.PromptText = "Consult Fortune Teller" -- Text shown on interaction prompt
Config.Key = 0x760A9C6F -- G key (default RedM prompt key)

-- ============================================
-- PAYMENT CONFIGURATION
-- ============================================
Config.FortuneCost = 5.0 -- Cost in dollars for a fortune
Config.CurrencyType = 0 -- 0 = Cash, 1 = Gold (if using VORP's currency system)

-- ============================================
-- COOLDOWN SYSTEM
-- ============================================
Config.CooldownEnabled = false -- Enable/disable cooldown system
Config.CooldownMinutes = 60 -- Cooldown duration in minutes (60 = 1 hour)

-- ============================================
-- FORTUNE NOTE ITEM
-- ============================================
Config.FortuneItem = "fortune_note" -- Item name in database
Config.FortuneItemLabel = "Fortune Note" -- Display name
Config.AllowStacking = false -- If true, notes stack; if false, each is unique with metadata

-- ============================================
-- FORTUNE CATEGORIES & MESSAGES
-- ============================================
-- Each category has a weight (higher = more likely)
-- Total weight = sum of all weights
Config.FortuneCategories = {
    {
        category = "Lucky",
        weight = 30, -- 30% chance
        color = "~o~", -- VORP notification color codes
        fortunes = {
            "The stars align in your favor. Great fortune awaits you in the coming days.",
            "A mysterious stranger will bring you prosperity.",
            "Your next venture will yield unexpected rewards.",
            "The spirits whisper of gold hidden where the eagle soars.",
            "Lady Luck smiles upon you. Take a chance on fate today.",
            "A long-lost treasure will find its way to you.",
        }
    },
    {
        category = "Neutral",
        weight = 50, -- 50% chance
        color = "~q~",
        fortunes = {
            "The path ahead is clouded, but trust in your instincts.",
            "Change is coming, neither good nor ill, but inevitable.",
            "What you seek is closer than you think.",
            "Patience will reveal what haste obscures.",
            "The winds of fate blow where they will.",
            "Your destiny is written by your own hand.",
            "Time is a circle; what goes around comes around.",
            "The cards show balance - neither fortune nor folly.",
        }
    },
    {
        category = "Ominous",
        weight = 20, -- 20% chance
        color = "~e~",
        fortunes = {
            "Beware the shadow that follows. Danger lurks in familiar places.",
            "The cards speak of betrayal from one you trust.",
            "Dark days are ahead. Keep your wits and your weapon close.",
            "Death rides with you, but whose remains to be seen.",
            "The spirits are restless. An old debt comes due.",
            "Tread carefully, stranger. Not all paths lead home.",
        }
    }
}

-- ============================================
-- NOTIFICATION MESSAGES
-- ============================================
Config.Messages = {
    notEnoughMoney = "You don't have enough money for a fortune reading ($" .. Config.FortuneCost .. ").",
    onCooldown = "The spirits are still settling. Come back in %s.",
    fortuneReceived = "The fortune teller hands you a mysterious note...",
    fortuneTitle = "🔮 Your Fortune",
    readingInProgress = "The fortune teller studies the cards...",
    npcBusy = "The fortune teller is occupied with another customer.",
    errorOccurred = "Something went wrong. The spirits are displeased.",
    paymentSuccess = "You paid $%.2f for your fortune."
}

-- ============================================
-- ANIMATION SETTINGS
-- ============================================
-- Animation during fortune teller consultation
Config.ReadingAnimation = {
    enabled = true,
    dict = "amb_work@world_human_bartender@serve_player",
    anim = "take_beer_trans_serve_beer",
    duration = 3000 -- milliseconds
}

-- Animation for reading the fortune note item
Config.ReadFortuneAnimation = {
    enabled = true,
    dict = "mech_inventory@item@book@newspaper@inspecting_v1",
    anim = "inspect_high_hold",
    duration = -1, -- -1 = plays until cancelled
    flag = 1
}

-- ============================================
-- ADVANCED SETTINGS
-- ============================================
Config.PreventSpam = true -- Prevent multiple simultaneous requests from same player
Config.DeleteOnUse = false -- If true, fortune note is consumed when read
Config.MaxFortunesPerPlayer = -1 -- Max fortunes in inventory (-1 = unlimited)
