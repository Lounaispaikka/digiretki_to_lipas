-- Pandoc Lua filter: makes massatiedonsiirto.md work both as PDF (LaTeX) and HTML.
--  * banner image at the top (PDF version in LaTeX, SVG in HTML)
--  * figure cross-references written as [kuva \ref*{fig-x}](#fig-x):
--    LaTeX keeps \ref*, HTML gets the figure number
--  * figures are numbered "Kuva N:" in HTML (LaTeX does this itself)
--  * .pdf images are replaced with .svg in HTML
--  * ::: {.loppu} block is kept together at the bottom of the last page in LaTeX

local latex = FORMAT:match('latex') ~= nil

function Pandoc(doc)
  -- figure numbers in document order
  local fignum, n = {}, 0
  doc = doc:walk{
    Figure = function(f)
      n = n + 1
      if f.identifier ~= '' then fignum[f.identifier] = n end
      if not latex then
        local first = f.caption.long[1]
        if first and first.content then
          first.content:insert(1, pandoc.Space())
          first.content:insert(1, pandoc.Str('Kuva ' .. n .. ':'))
        end
      end
      return f
    end,
  }

  doc = doc:walk{
    RawInline = function(el)
      if latex or (el.format ~= 'tex' and el.format ~= 'latex') then return nil end
      local id = el.text:match('^\\ref%*?{(.-)}$')
      if id then return pandoc.Str(tostring(fignum[id] or '?')) end
    end,
    Image = function(img)
      if not latex then img.src = img.src:gsub('%.pdf$', '.svg') end
      return img
    end,
    Div = function(div)
      if latex and div.classes:includes('loppu') then
        local out = pandoc.List{
          pandoc.RawBlock('latex',
            '\\vfill\n\\noindent\\begin{minipage}{\\textwidth}\\small\\setlength{\\parskip}{0.5em}')
        }
        out:extend(div.content)
        out:insert(pandoc.RawBlock('latex', '\\end{minipage}'))
        return out
      end
    end,
  }

  local banner
  if latex then
    banner = pandoc.RawBlock('latex',
      '\\begin{center}\\includegraphics[width=\\textwidth]{kuvat/digiretki_banner.pdf}\\end{center}\n\\vspace{1em}')
  else
    banner = pandoc.Para{ pandoc.Image('Digiretki – Digitaalisen retkeilydatan yhteentoimivuuden kehittäminen', 'kuvat/digiretki_banner.svg', '',
      pandoc.Attr('', {'banner'})) }
  end
  doc.meta['include-before'] = pandoc.MetaBlocks{ banner }
  -- latest version: footnote on the date in PDF, print-only note in HTML
  local url = 'https://lounaispaikka.github.io/digiretki_to_lipas/'
  local note = pandoc.Inlines{ pandoc.Str('Ajantasainen'), pandoc.Space(),
    pandoc.Str('versio:'), pandoc.Space(), pandoc.Link(url, url) }
  if latex then
    local d = pandoc.Inlines(doc.meta.date or {})
    d:insert(pandoc.Note{ pandoc.Para(note) })
    doc.meta.date = pandoc.MetaInlines(d)
  else
    doc.blocks:insert(1, pandoc.Div(pandoc.Para(note), pandoc.Attr('', {'vain-tulostus'})))
  end
  if not latex then
    local function btn(text, href)
      return pandoc.Link(text, href, '', pandoc.Attr('', {'lataa'}))
    end
    doc.blocks:insert(1, pandoc.Para{
      btn('Lataa PDF', 'massatiedonsiirto.pdf'), pandoc.Space(),
      btn('Markdown-lähdetiedosto', 'massatiedonsiirto.md'), pandoc.Space(),
      btn('GitHub-projekti', 'https://github.com/Lounaispaikka/digiretki_to_lipas'),
    })
  end
  return doc
end
