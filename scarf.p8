pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- rule 105 cellular automaton
-- scrolls upward forever

local rules = {0, 1, 1, 0, 1, 0, 0, 1}

local grid_width = 98
local current_row = {}
local next_row = {}

function _init()
  cls(0)

  -- seed row
  current_row[4] = 1
  current_row[18] = 1
  current_row[36] = 1
  current_row[44] = 1
  current_row[62] = 1
  current_row[88] = 1

  draw_row(current_row, 0)
end

function _update()
  generate_next_row()
  scroll_screen_up()
  draw_row(next_row, 127)

  current_row = next_row
  next_row = {}
end

function generate_next_row()
  -- the original processing sketch leaves both edge cells off.
  next_row[1] = 0
  next_row[grid_width] = 0

  for x = 2, grid_width - 1 do
    local left = current_row[x - 1] or 0
    local center = current_row[x] or 0
    local right = current_row[x + 1] or 0

    -- convert the three cells to an index:
    -- 111 = 1, 110 = 2, ... 000 = 8
    local rule_index = 8 - (left * 4 + center * 2 + right)

    next_row[x] = rules[rule_index]
  end
end

function scroll_screen_up()
  -- pico-8's screen is 128 pixels wide, or 64 bytes per row.
  -- move screen rows 1-127 to rows 0-126.
  memcpy(0x6000, 0x6040, 8128)

  -- clear the new bottom row (row 127).
  memset(0x7fc0, 0, 64)
end

function draw_row(row, y)
  for x = 1, grid_width do
    if row[x] == 1 then
      pset(x - 1, y, 7)
    end
  end
end

__gfx__
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00077000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00700700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
