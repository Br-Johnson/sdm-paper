-- Word output keeps tracked changes and comments for review.
-- Other formats show the text with all changes accepted and no comments.
if FORMAT:match("docx") then
  return {}
end

local drop = { "deletion", "comment-start", "comment-end", "paragraph-insertion", "paragraph-deletion" }

function Span(el)
  for _, class in ipairs(drop) do
    if el.classes:includes(class) then
      return {}
    end
  end
  if el.classes:includes("insertion") then
    return el.content
  end
end
