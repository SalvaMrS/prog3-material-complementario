-- Filtro de pandoc: recuadros, ventanas tipo terminal/editor y diagramas mermaid.

local figuras = os.getenv("FIGURAS_DIR") or "latex/figuras"
local primer_h1_visto = false

local CALLOUTS = {
  { "^Ejercicio", "cexer", "\\faPencil*", "lejer" },
  { "^Situación", "chint", "\\faBolt", "lextra" },
  { "^Inseguridad", "cidea", "\\faHeart", "lextra" },
  { "^Respuesta sugerida", "ctip", "\\faComments", "lextra" },
  { "^Decí", "ctip", "\\faComments", "lextra" },
  { "^Énfasis", "cteach", "\\faStar", "lextra" },
  { "^Tiempo", "cnote", "\\faClock", "lextra" },
  { "^Checklist", "cterm", "\\faTasks", "lextra" },
  { "^Ojo", "cwarn", "\\faExclamationTriangle", "lwarn" },
  { "^Cuidado", "cwarn", "\\faExclamationTriangle", "lwarn" },
  { "^Si ya subiste", "cwarn", "\\faExclamationTriangle", "lwarn" },
  { "^Antes de cualquier rescate", "cwarn", "\\faLifeRing", "lwarn" },
  { "^Tip de terminal", "cterm", "\\faTerminal", "lterm" },
  { "^Tip de Vim", "cvim", "\\faEdit", "lvim" },
  { "^Tip", "ctip", "\\faLightbulb", "ltip" },
  { "^Prevención", "ctip", "\\faShield*", "ltip" },
  { "^Pista", "chint", "\\faSearch", "lhint" },
  { "^Si el commit", "chint", "\\faSearch", "lhint" },
  { "^Analogía", "cidea", "\\faBrain", "lidea" },
  { "^Nota para quien enseña", "cteach", "\\faChalkboardTeacher", "lextra" },
  { "^Nota", "cnote", "\\faThumbtack", "lnote" },
}

local usadas = {}

local function esc(s)
  local mapa = { ["\\"] = "\\textbackslash{}", ["{"] = "\\{", ["}"] = "\\}", ["&"] = "\\&", ["%"] = "\\%",
    ["$"] = "\\$", ["#"] = "\\#", ["_"] = "\\_", ["^"] = "\\^{}", ["~"] = "\\~{}" }
  return (s:gsub("[\\{}&%%$#_%^~]", mapa))
end

local function texto_de_lista(bloques)
  local s = pandoc.utils.stringify(bloques[1] or "")
  s = s:gsub("%s+", " ")
  if #s > 72 then
    s = s:sub(1, 72)
    s = s:gsub("[^%s]*$", "") .. "…"
  end
  return esc(s)
end

-- Teclas, comandos y modos de Vim
local NOMBRES_TECLA = {
  ctrl = "Ctrl", control = "Ctrl", alt = "Alt", altgr = "AltGr", shift = "Shift", cmd = "Cmd", command = "Cmd",
  super = "Super", win = "Win", windows = "Win", esc = "Esc", escape = "Esc", enter = "Enter", ["return"] = "Enter",
  intro = "Enter", tab = "Tab", backspace = "Backspace", supr = "Supr", del = "Supr", delete = "Supr",
  space = "Espacio", espacio = "Espacio", ["mayús"] = "Mayús", mayus = "Mayús", inicio = "Inicio", home = "Inicio",
  fin = "Fin", ["end"] = "Fin", ["repág"] = "RePág", ["avpág"] = "AvPág", pgup = "RePág", pgdn = "AvPág",
  insert = "Insert",
}
local MODIFICADORES = { ctrl = true, control = true, alt = true, altgr = true, shift = true, cmd = true, command = true, super = true, win = true, windows = true }
local FLECHAS = { ["↑"] = true, ["↓"] = true, ["←"] = true, ["→"] = true }

local function tecla_nombre(p)
  local k = p:lower()
  if NOMBRES_TECLA[k] then return NOMBRES_TECLA[k] end
  if FLECHAS[p] then return p end
  if p:match("^[Ff]%d%d?$") then return p:upper() end
  return nil
end

local function tecla_tex(nombre) return "\\tecla{" .. esc(nombre) .. "}" end

local function atajo(texto)
  local partes = {}
  for p in (texto .. "+"):gmatch("(.-)%+") do
    table.insert(partes, (p:gsub("^%s+", ""):gsub("%s+$", "")))
  end
  if #partes == 1 then
    local n = tecla_nombre(partes[1])
    return n and tecla_tex(n) or nil
  end
  local hay_modificador = false
  local salida = {}
  for _, p in ipairs(partes) do
    if p == "" then return nil end
    local n = tecla_nombre(p)
    if n then
      if MODIFICADORES[p:lower()] then hay_modificador = true end
      table.insert(salida, tecla_tex(n))
    elseif #p == 1 or (utf8.len(p) == 1) then
      table.insert(salida, tecla_tex(p:upper()))
    else
      return nil
    end
  end
  if not hay_modificador then return nil end
  return table.concat(salida, "\\sumatecla{}")
end

local MODOS = {
  normal = { "vimnormal", "Normal" }, insertar = { "viminsertar", "Insertar" }, insert = { "viminsertar", "Insertar" },
  comando = { "vimcomando", "Comando" }, visual = { "vimvisual", "Visual" },
}

function Inlines(inls)
  local salida = {}
  local i = 1
  while i <= #inls do
    local el = inls[i]
    if el.t == "RawInline" and el.format:match("html") and el.text:lower() == "<kbd>" then
      local j, contenido = i + 1, {}
      while j <= #inls and not (inls[j].t == "RawInline" and inls[j].text:lower() == "</kbd>") do
        table.insert(contenido, inls[j]); j = j + 1
      end
      if j <= #inls then
        local txt = pandoc.utils.stringify(pandoc.Inlines(contenido))
        local n = tecla_nombre(txt) or txt
        table.insert(salida, pandoc.RawInline("latex", tecla_tex(n)))
        i = j
      else
        table.insert(salida, el)
      end
    elseif el.t == "Code" then
      local tex = atajo(el.text)
      if tex then
        table.insert(salida, pandoc.RawInline("latex", tex))
      elseif el.text:match("^:%S") and #el.text <= 30 then
        table.insert(salida, pandoc.RawInline("latex", "\\vimcmd{" .. esc(el.text) .. "}"))
      else
        table.insert(salida, el)
      end
    elseif el.t == "Strong" then
      local txt = pandoc.utils.stringify(el):lower():gsub("^modo%s+", "")
      local m = MODOS[txt]
      if m then
        table.insert(salida, pandoc.RawInline("latex", "\\modo{" .. m[1] .. "}{" .. m[2] .. "}"))
      else
        table.insert(salida, el)
      end
    else
      table.insert(salida, el)
    end
    i = i + 1
  end
  return salida
end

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

local VIM_MODOS = {
  normal = { "vimnormal", "-- NORMAL --" }, insertar = { "viminsertar", "-- INSERTAR --" },
  insert = { "viminsertar", "-- INSERTAR --" }, comando = { "vimcomando", "-- COMANDO --" },
  command = { "vimcomando", "-- COMANDO --" }, visual = { "vimvisual", "-- VISUAL --" },
}

function CodeBlock(el)
  local lang = (el.classes[1] or ""):lower()
  if lang == "mermaid" then
    return diagrama(el.text)
  elseif lang == "vim" or lang:match("^vim%-") then
    local m = VIM_MODOS[lang:match("^vim%-(.+)$") or "normal"] or VIM_MODOS.normal
    local pre = antes_de_ventana(el.text)
    return raw(pre .. "\\begin{ventanavim}{" .. m[1] .. "}{}\n\\begin{Verbatim}\n" .. el.text ..
      "\n\\end{Verbatim}\n\\tcblower\n" .. m[2] .. "\n\\end{ventanavim}")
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
  for _, b in ipairs(el.content) do
    local x = b.t == "Para" and b.content[1]
    if x and x.t == "RawInline" and x.text == "\\noindent{}" then table.remove(b.content, 1) end
  end
  local primero = el.content[1]
  if not primero or primero.t ~= "Para" or not primero.content[1] or primero.content[1].t ~= "Strong" then
    return nil
  end
  local titulo = pandoc.utils.stringify(primero.content[1])
  for _, c in ipairs(CALLOUTS) do
    if titulo:match(c[1]) then
      usadas[c[4]] = (usadas[c[4]] or 0) + 1
      if c[2] == "cexer" then
        -- "Ejercicio N.M · Título": número a la etiqueta mini, título a la barra
        local inls = primero.content[1].content
        local numero, titulo_inls, visto = {}, {}, false
        for _, x in ipairs(inls) do
          if not visto and x.t == "Str" and x.text == "·" then
            visto = true
          elseif visto then
            table.insert(titulo_inls, x)
          else
            table.insert(numero, x)
          end
        end
        if not visto then numero, titulo_inls = {}, inls end
        local function latex(lista)
          local s = pandoc.write(pandoc.Pandoc({ pandoc.Plain(lista) }), "latex")
          return (s:gsub("[%.:]%s*$", ""):gsub("%s+$", ""))
        end
        local num = pandoc.utils.stringify(pandoc.Inlines(numero)):gsub("^Ejercicio%s*", "")
        local resto = {}
        for i = 2, #primero.content do table.insert(resto, primero.content[i]) end
        while #resto > 0 and (resto[1].t == "Space" or resto[1].t == "SoftBreak") do table.remove(resto, 1) end
        local bloques = { raw("\\needspace{10\\baselineskip}\n\\begin{ejercicio}{" .. esc(num) .. "}{" .. latex(titulo_inls) .. "}") }
        if #resto > 0 then table.insert(bloques, pandoc.Para(resto)) end
        for i = 2, #el.content do table.insert(bloques, el.content[i]) end
        table.insert(bloques, raw("\\end{ejercicio}"))
        return bloques
      end
      local bloques = { raw("\\needspace{5\\baselineskip}\n\\begin{recuadro}{" .. c[2] .. "}{" .. c[3] .. "}{" .. c[4] ..
        "}{" .. texto_de_lista(el.content) .. "}") }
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
  local k = 1
  local x = el.content[1]
  if x and x.t == "RawInline" and x.text == "\\noindent{}" then k = 2 end
  if el.content[k] and el.content[k].t == "Strong" and #pandoc.utils.stringify(el) < 90 then
    local n = pandoc.utils.stringify(el):match("^Paso ") and 10 or 5
    return { raw("\\needspace{" .. n .. "\\baselineskip}"), el }
  end
  if k == 2 and #el.content == 2 and el.content[2].t == "Image" then table.remove(el.content, 1) end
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

local function sin_sangria(b)
  if (b.t == "Para" or b.t == "Plain") and b.t == "Para" then
    table.insert(b.content, 1, pandoc.RawInline("latex", "\\noindent{}"))
  end
end

local function es_etiqueta(b)
  if b.t ~= "Para" then return false end
  local primero = b.content[1]
  return primero and (primero.t == "Strong") and #pandoc.utils.stringify(b) < 120
end

function Blocks(bloques)
  local salida = {}
  for i, b in ipairs(bloques) do
    local sig = bloques[i + 1]
    local prev = bloques[i - 1]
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
    -- Sangría solo entre párrafos consecutivos de texto corrido
    if b.t == "Para" and not (prev and prev.t == "Para" and not es_etiqueta(b)) then sin_sangria(b) end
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

function Listas(doc)
  for nombre, n in pairs(usadas) do
    if n > 0 then doc.meta["tiene_" .. nombre] = true end
  end
  return doc
end

return {
  { Blocks = Blocks, Pandoc = Pandoc },
  { Inlines = Inlines },
  { CodeBlock = CodeBlock, BlockQuote = BlockQuote, Table = Table, Para = Para },
  { Pandoc = Listas },
}
