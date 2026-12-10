-- Word output: write the authors, numbered affiliations and keywords from the YAML,
-- because Quarto's default Word title page shows only the title and abstract.
if not FORMAT:match("docx") then
  return {}
end

local s = pandoc.utils.stringify

function Meta(m)
  if not m["by-author"] then return end
  local line, n = pandoc.Inlines{}, #m["by-author"]
  for i, a in ipairs(m["by-author"]) do
    if i > 1 then line:extend(pandoc.Inlines(i == n and ", and " or ", ")) end
    line:extend(pandoc.Inlines(s(a.name.literal)))
    local nums = {}
    for _, af in ipairs(a.affiliations or {}) do table.insert(nums, s(af.number)) end
    line:insert(pandoc.Superscript(table.concat(nums, ",")))
  end
  local author = pandoc.List{ pandoc.MetaInlines(line) }
  for _, af in ipairs(m["by-affiliation"] or {}) do
    author:insert(pandoc.MetaInlines({ pandoc.Superscript(s(af.number)), pandoc.Str(s(af.name)) }))
  end
  m.author = author
  return m
end

function Pandoc(doc)
  local kw = doc.meta.keywords
  if not kw then return end
  local words = {}
  for _, k in ipairs(kw) do table.insert(words, s(k)) end
  local para = pandoc.Para({ pandoc.Emph("Keywords"), pandoc.Str(": ") })
  para.content:extend(pandoc.Inlines(table.concat(words, ", ")))
  doc.blocks:insert(1, para)
  return doc
end
