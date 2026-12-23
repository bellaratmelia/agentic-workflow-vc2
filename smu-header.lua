--[[
smu-header.lua
Adds the SMU logo to every slide, plus a small tracker that shows which of the five steps the room is on.

How it works:
  * A section slide written as `# Title {step="2"}` starts Step 2.
  * Every `##` slide after it belongs to Step 2 until the next `#` slide.
  * A `#` slide without `step` (e.g. the appendix) shows the logo with no tracker.

To rename the steps, edit STEPS below.
]]

local STEPS = { "Ask once", "Make it reusable", "Upgrade it", "Break it", "Share it" }

-- Build the header HTML. `current` is the step number, or nil outside the steps.
local function header_html(current)
  local items = {}
  if current then
    for i, name in ipairs(STEPS) do
      local class = (i == current) and ' class="now"' or ""
      table.insert(items, string.format("<li%s><b>%d</b> %s</li>", class, i, name))
    end
  end
  return pandoc.RawBlock("html",
    '<div class="smu-header">' ..
    '<img src="images/smu-logo.svg" alt="Singapore Management University">' ..
    "<ol>" .. table.concat(items) .. "</ol></div>")
end

-- Walk through the document in order and add the header after each slide title.
function Pandoc(doc)
  local out, current = pandoc.List(), nil
  for _, block in ipairs(doc.blocks) do
    out:insert(block)
    if block.t == "Header" and block.level <= 2 then
      if block.level == 1 then
        current = tonumber(block.attributes["step"])
      end
      out:insert(header_html(current))
    end
  end
  -- The cover slide has no `##` title, so place the logo in front of its title text.
  if doc.meta.title then
    local title = pandoc.Inlines(doc.meta.title)
    title:insert(1, pandoc.RawInline("html",
      '<span class="smu-header"><img src="images/smu-logo.svg" alt="Singapore Management University"></span>'))
    doc.meta.title = pandoc.MetaInlines(title)
  end
  doc.blocks = out
  return doc
end
