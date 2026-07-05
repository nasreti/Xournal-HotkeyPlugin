function initUi()
  -- Pen tool on B
  app.registerUi({
    ["menu"] = "Pen tool",
    ["callback"] = "pen",
    ["accelerator"] = "b"
  })
  -- Eraser tool on E
  app.registerUi({
    ["menu"] = "Eraser tool",
    ["callback"] = "eraser",
    ["accelerator"] = "e"
  })
  -- Cycle colours forward on TAB
  app.registerUi({
    ["menu"] = "Cycle colours (next)",
    ["callback"] = "cycleColorNext",
    ["accelerator"] = "Tab"
  })
  -- Cycle colours backward on Q
  app.registerUi({
    ["menu"] = "Cycle colours (previous)",
    ["callback"] = "cycleColorPrev",
    ["accelerator"] = "q"
  })
end

-- =====================
-- TOOLS
-- =====================
function pen()
  app.uiAction({["action"] = "ACTION_TOOL_PEN"})
end

function eraser()
  app.uiAction({["action"] = "ACTION_TOOL_ERASER_STANDARD"})
end

-- =====================
-- COLOR CYCLING
-- =====================
local colorList = {
  0xff0000, -- red
  0xff7f00, -- orange
  0xffff00, -- yellow
  0x7fff00, -- chartreuse
  0x00ff00, -- green
  0x00ff7f, -- spring green
  0x00ffff, -- cyan
  0x007fff, -- azure
  0x0000ff, -- blue
  0x7f00ff, -- violet
  0xff00ff, -- magenta
  0xff007f, -- rose
  0xffffff, -- white
  0x808080, -- gray
  0x000000  -- black
}

local currentColor = 1

local function applyColor()
  app.changeToolColor({
    ["color"] = colorList[currentColor],
    ["selection"] = true
  })
end

function cycleColorNext()
  currentColor = currentColor % #colorList + 1
  applyColor()
end

function cycleColorPrev()
  currentColor = (currentColor - 2) % #colorList + 1
  applyColor()
end