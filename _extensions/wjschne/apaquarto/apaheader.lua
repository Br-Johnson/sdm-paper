-- Formats level 4 and 5 headers for APA format.

local function last_nonspace_char(s)
  if not s then
    return nil
  end
  s = s:gsub("%s+$", "")
  if s == "" then
    return nil
  end
  return s:sub(-1)
end


function Header(hx)
  if hx.level > 3 then
    local header_text = pandoc.utils.stringify(hx.content)
    local last_char = last_nonspace_char(header_text)
    if not last_char then
      return hx
    end
    -- Add a period unless a punctuation mark is already present
    if not (last_char == "." or last_char == "?" or last_char == "!") then
      hx.content[#hx.content + 1] = pandoc.Str(".")
    end
    if FORMAT == "docx" then
      -- Adds a "Style Separator" character that allows the headier to appear as if it were on the same line as the subsequent paragraph.
      local htext = pandoc.utils.stringify(hx.content)
      local prefix = "<w:p><w:pPr><w:pStyle w:val=\"Heading" ..
      hx.level .. "\"/><w:rPr><w:vanish/><w:specVanish/></w:rPr></w:pPr><w:r><w:t>"
      local suffix = "</w:t></w:r><w:r><w:t xml:space=\"preserve\"> </w:t></w:r></w:p>"
      return pandoc.RawBlock('openxml', prefix .. htext .. suffix)
    end
    return hx
  end
end
