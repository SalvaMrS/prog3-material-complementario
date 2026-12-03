-- Filtro de pandoc: recuadros, ventanas tipo terminal/editor y diagramas mermaid.

local figuras = os.getenv("FIGURAS_DIR") or "latex/figuras"
local primer_h1_visto = false

local CALLOUTS = {
  { "^Ejercicio", "cexer", "\\faPencil*" },
  { "^Situación", "chint", "\\faBolt" },
  { "^Inseguridad", "cidea", "\\faHeart" },
  { "^Respuesta sugerida", "ctip", "\\faComments" },
  { "^Decí", "ctip", "\\faComments" },
  { "^Énfasis", "cteach", "\\faStar" },
  { "^Tiempo", "cnote", "\\faClock" },
  { "^Checklist", "cterm", "\\faTasks" },
  { "^Ojo", "cwarn", "\\faExclamationTriangle" },
  { "^Cuidado", "cwarn", "\\faExclamationTriangle" },
  { "^Si ya subiste", "cwarn", "\\faExclamationTriangle" },
  { "^Antes de cualquier rescate", "cwarn", "\\faLifeRing" },
  { "^Tip de terminal", "cterm", "\\faTerminal" },
  { "^Tip de Vim", "cvim", "\\faEdit" },
  { "^Tip", "ctip", "\\faLightbulb" },
  { "^Prevención", "ctip", "\\faShield*" },
  { "^Pista", "chint", "\\faSearch" },
  { "^Si el commit", "chint", "\\faSearch" },
  { "^Analogía", "cidea", "\\faBrain" },
  { "^Nota para quien enseña", "cteach", "\\faChalkboardTeacher" },
  { "^Nota", "cnote", "\\faThumbtack" },
}

local TERMINALES = { bash = "Terminal", sh = "Terminal", shell = "Terminal", console = "Terminal", powershell = "PowerShell" }
local EDITORES = { python = "editor · Python", toml = "editor · TOML", markdown = "editor · Markdown", yaml = "editor · YAML", ini = "editor · config" }

local function raw(s) return pandoc.RawBlock("latex", s) end

local function contar_lineas(texto)
  local n = 1
  for _ in texto:gmatch("\n") do n = n + 1 end
  return n
end

-- Reserva lugar antes de una ventana y evita cortarla si es corta.
local function antes_de_ventana(texto)
  local n = contar_lineas(texto)
  local reserva = math.min(n + 4, 18)
  local opcion = n <= 22 and "[unbreakable]" or ""
  return "\\needspace{" .. reserva .. "\\baselineskip}\n", opcion
end

-- Caracteres de control de Verbatim: ¦ escape, « abre, » cierra.
local function escapar_verbatim(s)
  return (s:gsub("¦", "|"):gsub("«", "<<"):gsub("»", ">>"))
end

local function ventana_terminal(lang, texto)
  local prompt = lang == "powershell" and "PS>" or "$"
  local lineas = {}
  for linea in (texto .. "\n"):gmatch("(.-)\n") do
    local l = escapar_verbatim(linea)
    if l:match("^%s*$") then
      table.insert(lineas, "")
    elseif l:match("^%s*#") then
      table.insert(lineas, "¦comentario«" .. l .. "»")
    else
      table.insert(lineas, "¦prompt«" .. prompt .. "» " .. l)
    end
  end
  local pre, opcion = antes_de_ventana(texto)
  return raw(pre .. "\\begin{terminal}" .. opcion .. "{" .. TERMINALES[lang] .. "}\n\\begin{Verbatim}[commandchars=¦«»]\n"
    .. table.concat(lineas, "\n") .. "\n\\end{Verbatim}\n\\end{terminal}")
end

local function ventana_salida(texto)
  local pre, opcion = antes_de_ventana(texto)
  return raw(pre .. "\\begin{salida}" .. opcion .. "\n\\begin{Verbatim}\n" .. texto .. "\n\\end{Verbatim}\n\\end{salida}")
end

local function diagrama(texto)
  os.execute("mkdir -p '" .. figuras .. "'")
  local nombre = figuras .. "/mermaid-" .. pandoc.sha1(texto)
  local pdf = nombre .. ".pdf"
  local f = io.open(pdf, "r")
  if f then
    f:close()
  else
    local mmd = io.open(nombre .. ".mmd", "w")
    mmd:write(texto)
    mmd:close()
    local cmd = "npx -y @mermaid-js/mermaid-cli@11 -q -i '" .. nombre .. ".mmd' -o '" .. pdf ..
      "' --pdfFit -c '" .. figuras .. "/../mermaid.json' -p '" .. figuras .. "/../puppeteer.json'"
    if not os.execute(cmd) then
      io.stderr:write("ERROR mermaid: " .. nombre .. ".mmd\n")
      return ventana_salida(texto)
    end
  end
  return raw("\\begin{center}\\includegraphics[width=0.85\\linewidth,height=0.4\\textheight,keepaspectratio]{"
    .. pdf .. "}\\end{center}")
end

function CodeBlock(el)
  local lang = (el.classes[1] or ""):lower()
  if lang == "mermaid" then
    return diagrama(el.text)
  elseif TERMINALES[lang] then
    return ventana_terminal(lang, el.text)
  elseif EDITORES[lang] then
    local pre, opcion = antes_de_ventana(el.text)
    return { raw(pre .. "\\begin{editor}" .. opcion .. "{" .. EDITORES[lang] .. "}"), el, raw("\\end{editor}") }
  else
    return ventana_salida(el.text)
  end
end

function BlockQuote(el)
  -- Saca reservas de espacio que el filtro de párrafos haya puesto adentro.
  while el.content[1] and el.content[1].t == "RawBlock" and el.content[1].text:match("^\\needspace") do
    table.remove(el.content, 1)
  end
  local primero = el.content[1]
  if not primero or primero.t ~= "Para" or not primero.content[1] or primero.content[1].t ~= "Strong" then
    return nil
  end
  local titulo = pandoc.utils.stringify(primero.content[1])
  for _, c in ipairs(CALLOUTS) do
    if titulo:match(c[1]) then
      if c[2] == "cexer" then
        local titulo_ej = titulo:gsub("[%.:]%s*$", "")
        local resto = {}
        for i = 2, #primero.content do table.insert(resto, primero.content[i]) end
        while #resto > 0 and (resto[1].t == "Space" or resto[1].t == "SoftBreak") do table.remove(resto, 1) end
        local bloques = { raw("\\needspace{10\\baselineskip}\n\\begin{ejercicio}{" .. pandoc.write(pandoc.Pandoc({ pandoc.Plain(primero.content[1].content) }), "latex"):gsub("[%.:]%s*$", "") .. "}") }
        if #resto > 0 then table.insert(bloques, pandoc.Para(resto)) end
        for i = 2, #el.content do table.insert(bloques, el.content[i]) end
        table.insert(bloques, raw("\\end{ejercicio}"))
        return bloques
      end
      local bloques = { raw("\\needspace{5\\baselineskip}\n\\begin{recuadro}{" .. c[2] .. "}{" .. c[3] .. "}") }
      for _, b in ipairs(el.content) do table.insert(bloques, b) end
      table.insert(bloques, raw("\\end{recuadro}"))
      return bloques
    end
  end
  return nil
end

-- Columnas con ancho proporcional al contenido, para que el texto haga salto de línea.
function Table(tbl)
  local n = #tbl.colspecs
  local largos = {}
  for i = 1, n do largos[i] = 4 end
  local function medir(filas)
    for _, fila in ipairs(filas) do
      for i, celda in ipairs(fila.cells) do
        if i <= n then
          largos[i] = math.max(largos[i], math.min(60, #pandoc.utils.stringify(celda.contents)))
        end
      end
    end
  end
  medir(tbl.head.rows)
  for _, cuerpo in ipairs(tbl.bodies) do medir(cuerpo.body) end
  local total = 0
  for i = 1, n do total = total + largos[i] end
  for i = 1, n do
    tbl.colspecs[i] = { tbl.colspecs[i][1], math.max(0.12, largos[i] / total) * 0.97 }
  end
  return tbl
end

local repo_dir = os.getenv("REPO_DIR") or "."

-- Párrafo con una sola imagen: captura centrada, con marco suave y epígrafe.
function Para(el)
  if el.content[1] and el.content[1].t == "Strong" and #pandoc.utils.stringify(el) < 90 then
    return { raw("\\needspace{5\\baselineskip}"), el }
  end
  if #el.content ~= 1 or el.content[1].t ~= "Image" then return nil end
  local im = el.content[1]
  local ruta = im.src:gsub("^%.%./", "")
  local epigrafe = pandoc.write(pandoc.Pandoc({ pandoc.Plain(im.caption) }), "latex")
  return raw("\\begin{captura}{" .. repo_dir .. "/" .. ruta .. "}\n" .. epigrafe .. "\n\\end{captura}")
end

-- Una línea que presenta una ventana ("Salida esperada:") no queda sola al pie:
-- se reserva lugar para la línea y la ventana completa.
local function reserva_para(sig)
  if sig.t == "CodeBlock" then
    local n = 1
    for _ in sig.text:gmatch("\n") do n = n + 1 end
    return math.min(n + 7, 26)
  elseif sig.t == "Table" or sig.t == "BulletList" or sig.t == "OrderedList" then
    return 9
  end
  return nil
end

local function presenta_algo(b)
  if b.t ~= "Para" and b.t ~= "Plain" then return false end
  local texto = pandoc.utils.stringify(b)
  return texto:match(":%s*$") or (b.content[1] and b.content[1].t == "Strong" and #texto < 120)
end

function Blocks(bloques)
  local salida = {}
  for i, b in ipairs(bloques) do
    local sig = bloques[i + 1]
    local reserva = sig and reserva_para(sig)
    if reserva and presenta_algo(b) then
      table.insert(salida, pandoc.RawBlock("latex", "\\needspace{" .. reserva .. "\\baselineskip}"))
    elseif reserva and (b.t == "OrderedList" or b.t == "BulletList") and sig.t == "CodeBlock" then
      local item = b.content[#b.content]
      local ultimo = item[#item]
      if ultimo and presenta_algo(ultimo) then
        table.insert(item, #item, pandoc.RawBlock("latex", "\\needspace{" .. reserva .. "\\baselineskip}"))
      end
    end
    table.insert(salida, b)
  end
  return salida
end

function Pandoc(doc)
  local bloques = {}
  local titulo = nil
  for _, b in ipairs(doc.blocks) do
    if b.t == "Header" and b.level == 1 and not primer_h1_visto then
      primer_h1_visto = true
      titulo = b.content
    else
      if b.t == "Header" then b.level = math.max(1, b.level - 1) end
      table.insert(bloques, b)
    end
  end
  if not doc.meta.title and titulo then doc.meta.title = pandoc.MetaInlines(titulo) end
  doc.blocks = bloques
  return doc
end

return {
  { Blocks = Blocks, Pandoc = Pandoc },
  { CodeBlock = CodeBlock, BlockQuote = BlockQuote, Table = Table, Para = Para },
}
