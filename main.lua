local deck = SMODS.Back {
    loc_txt = {
        name = 'Ancient Deck',
        text = {
            "Start run with",
            "{C:attention}Hieroglyph{} and {C:attention}Petroglyph"
        }
    },
    key = "KeKeAncientDeck",
    atlas = 'Joker',
    prefix_config = { atlas = false },
    pos = G.P_CENTERS.j_ancient.pos,
    config = { vouchers = { 'v_hieroglyph', 'v_petroglyph' } }
}
local deck = SMODS.Back {
    loc_txt = { name = 'Voucherless Ancient Deck', text = { 'Start run in {C:attention}ante -1', '{C:blue}-1{} hand every round', '{C:red}-1{} discard every round' } },
    key = "KeKeAncientDeckVoucherless",
    atlas = 'Joker',
    prefix_config = { atlas = false },
    pos = G.P_CENTERS.j_ancient.pos,
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante or G.GAME.round_resets.ante
                G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante - 2
                G.GAME.round_resets.hands = G.GAME.round_resets.hands - 1
                G.GAME.round_resets.discards = G.GAME.round_resets.discards - 1

                ease_hands_played(-1)
                ease_discard(-1)
                ease_ante(-2)
                return true
            end
        }))
    end
}
