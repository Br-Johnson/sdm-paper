-- Word output: draw callouts (Box 1) in black and white.
-- Fisheries does not allow color or shading in tables, and Quarto draws a Word
-- callout as a table with colored borders and a shaded title row.
-- Runs at post-render, after Quarto has turned the callout into Word XML.
if not FORMAT:match("docx") then
  return {}
end

local function mono(el)
  if el.format ~= "openxml" then return nil end
  local t = el.text
  t = t:gsub('w:color="%x%x%x%x%x%x"', 'w:color="auto"')
  t = t:gsub('<w:shd [^>]*/>', '')
  if t ~= el.text then
    el.text = t
    return el
  end
end

function Div(div)
  if div.classes:includes("docx-callout") then
    return div:walk({ RawBlock = mono })
  end
end
