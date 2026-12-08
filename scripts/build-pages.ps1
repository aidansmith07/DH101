<#
.SYNOPSIS
  Builds the styled cyberpunk .html pages from the site's Markdown sources.

.DESCRIPTION
  Every .md file in makes/, reflections/, pages/ and ai-log/ is converted into an
  .html file next to it (makes/week03.md -> makes/week03.html). Each page gets the
  same HUD header, footer, fonts, stylesheet and theme toggle as index.html, so it
  renders correctly when opened locally, through Live Server, or on GitHub Pages.

  The .md files stay the source of truth: edit them, then re-run this script.
  Links between Markdown files (../pages/markdown-guide.md) are rewritten to point
  at the generated .html pages.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File scripts\build-pages.ps1
#>
[CmdletBinding()]
param()

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$Root    = Split-Path -Parent $PSScriptRoot
$Folders = @('makes', 'reflections', 'pages', 'ai-log')

# Portal section each folder returns to, and whether its pages get prev/next links.
$Sections = @{
  'makes'       = @{ Anchor = 'makes';       Name = 'Weekly Makes';       Label = 'WEEKLY MAKES // ARTIFACT ARCHIVE';   Pager = $true  }
  'reflections' = @{ Anchor = 'reflections'; Name = 'Weekly Reflections'; Label = 'WEEKLY REFLECTIONS // CRITICAL THOUGHT'; Pager = $true  }
  'pages'       = @{ Anchor = 'dossier';     Name = 'Core Dossier';       Label = 'CORE DOSSIER & POLICIES';            Pager = $false }
  'ai-log'      = @{ Anchor = 'dossier';     Name = 'Core Dossier';       Label = 'CORE DOSSIER // AI LOG';             Pager = $false }
}

$P0 = [string][char]0   # wraps placeholder tokens during inline conversion
$BR = [string][char]2   # marks a Markdown hard line break (two trailing spaces)

$ReList      = '^( *)([-*+]|\d{1,9}[.)])( +|$)(.*)$'
$ReListStart = '^( *)([-*+]|\d{1,9}[.)])( +)(\S.*)$'
$ReFence     = '^ {0,3}(`{3,}|~{3,})\s*([^`\s]*)'
$ReHead      = '^ {0,3}(#{1,6})\s+(.+?)(?:\s+#+)?\s*$'
$ReHr        = '^ {0,3}([-*_])(?: *\1){2,} *$'
$ReQuote     = '^ {0,3}>'
$ReComment   = '^ {0,3}<!--'
$ReHtml      = '^ {0,3}</?(iframe|p|div|figure|figcaption|table|section|article|aside|details|summary|video|audio|picture|blockquote|ul|ol|dl|h[1-6]|pre|hr|center|form|nav|header|footer)(?=[\s/>]|$)'
$ReTableSep  = '^ *\|? *:?-{3,}:? *(\| *:?-{3,}:? *)*\|? *$'

# ------------------------------------------------------------------------------
# Helpers
# ------------------------------------------------------------------------------
function ConvertTo-HtmlText([string]$s) {
  return $s.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;')
}

function ConvertTo-HtmlAttr([string]$s) {
  return (ConvertTo-HtmlText $s).Replace('"', '&quot;')
}

function Add-Token([string]$html) {
  $script:Tokens.Add($html)
  return $P0 + ($script:Tokens.Count - 1) + $P0
}

# Relative links to Markdown sources point at their generated .html page instead.
function Convert-Href([string]$href) {
  if (-not [regex]::IsMatch($href, '^([a-zA-Z][a-zA-Z0-9+.-]*:|#)')) {
    $href = [regex]::Replace($href, '\.md(?=$|[#?])', '.html')
  }
  return $href
}

function Convert-RawHtml([string]$line) {
  return [regex]::Replace($line, '((?:href|src)\s*=\s*")([^"]*)(")', {
    param($m) $m.Groups[1].Value + (Convert-Href $m.Groups[2].Value) + $m.Groups[3].Value
  })
}

function Get-PlainText([string]$md) {
  $t = [regex]::Replace($md, '!\[([^\]]*)\]\([^)]*\)', '$1')
  $t = [regex]::Replace($t, '\[([^\]]+)\]\([^)]*\)', '$1')
  $t = [regex]::Replace($t, '<[^>]+>', '')
  $t = [regex]::Replace($t, '[*_`]', '')
  return $t.Trim()
}

function Get-Slug([string]$md) {
  $t = (Get-PlainText $md).ToLowerInvariant()
  $t = $t -replace '[^\p{L}\p{N}\s-]', '' -replace '\s+', '-' -replace '-{2,}', '-'
  $t = $t.Trim('-')
  if (-not $t) { $t = 'section' }
  if ($script:Slugs.ContainsKey($t)) {
    $script:Slugs[$t]++
    $t = "$t-$($script:Slugs[$t])"
  } else {
    $script:Slugs[$t] = 0
  }
  return $t
}

function Test-BlockStart([string]$line) {
  return ($line -match $ReHead) -or ($line -match $ReFence) -or ($line -match $ReHr) -or
         ($line -match $ReQuote) -or ($line -match $ReComment) -or ($line -match $ReHtml) -or
         ($line -match $ReListStart)
}

# ------------------------------------------------------------------------------
# Inline Markdown: code, links, images, emphasis, line breaks
# ------------------------------------------------------------------------------
function ConvertTo-InlineHtml([string]$text) {
  $script:Tokens = New-Object System.Collections.Generic.List[string]
  $s = $text

  # Editor notes in HTML comments never render.
  $s = [regex]::Replace($s, '<!--.*?-->', '', 'Singleline')

  # Code spans are literal text.
  $s = [regex]::Replace($s, '(`+)(.+?)\1', {
    param($m) Add-Token ('<code>' + (ConvertTo-HtmlText $m.Groups[2].Value.Trim()) + '</code>')
  })

  # Backslash escapes.
  $s = [regex]::Replace($s, '\\([\\`*_{}\[\]()#+\-.!|>~$])', {
    param($m) Add-Token (ConvertTo-HtmlText $m.Groups[1].Value)
  })

  # Images: ![alt](src "title")
  $s = [regex]::Replace($s, '!\[([^\]]*)\]\(\s*<?([^)\s>]+)>?(?:\s+"([^"]*)")?\s*\)', {
    param($m)
    $html = '<img src="' + (ConvertTo-HtmlAttr (Convert-Href $m.Groups[2].Value)) + '" alt="' + (ConvertTo-HtmlAttr $m.Groups[1].Value) + '"'
    if ($m.Groups[3].Success) { $html += ' title="' + (ConvertTo-HtmlAttr $m.Groups[3].Value) + '"' }
    Add-Token ($html + ' loading="lazy">')
  })

  # Links: [text](href "title"). The text stays in place so it still gets emphasis.
  $s = [regex]::Replace($s, '\[([^\]]+)\]\(\s*<?([^)\s>]+)>?(?:\s+"([^"]*)")?\s*\)', {
    param($m)
    $href = Convert-Href $m.Groups[2].Value
    $open = '<a href="' + (ConvertTo-HtmlAttr $href) + '"'
    if ($m.Groups[3].Success) { $open += ' title="' + (ConvertTo-HtmlAttr $m.Groups[3].Value) + '"' }
    if ($href -match '^https?://') { $open += ' target="_blank" rel="noopener noreferrer"' }
    (Add-Token ($open + '>')) + $m.Groups[1].Value + (Add-Token '</a>')
  })

  # Autolinks: <https://example.com>
  $s = [regex]::Replace($s, '<(https?://[^>\s]+)>', {
    param($m)
    $u = ConvertTo-HtmlAttr $m.Groups[1].Value
    Add-Token ('<a href="' + $u + '" target="_blank" rel="noopener noreferrer">' + $u + '</a>')
  })

  # Inline HTML tags pass through untouched.
  $s = [regex]::Replace($s, '</?[A-Za-z][A-Za-z0-9-]*(?:\s[^<>]*)?/?>', { param($m) Add-Token $m.Value })

  # Escape whatever is left, keeping existing entities.
  $s = [regex]::Replace($s, '&(?!#?\w+;)', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;')

  # Emphasis.
  $s = [regex]::Replace($s, '\*\*\*(?=\S)(.+?)(?<=\S)\*\*\*', '<strong><em>$1</em></strong>')
  $s = [regex]::Replace($s, '\*\*(?=\S)(.+?)(?<=\S)\*\*', '<strong>$1</strong>')
  $s = [regex]::Replace($s, '(?<!\w)__(?=\S)(.+?)(?<=\S)__(?!\w)', '<strong>$1</strong>')
  $s = [regex]::Replace($s, '(?<![\w*])\*(?=\S)(.+?)(?<=\S)\*(?![\w*])', '<em>$1</em>')
  $s = [regex]::Replace($s, '(?<!\w)_(?=\S)(.+?)(?<=\S)_(?!\w)', '<em>$1</em>')
  $s = [regex]::Replace($s, '~~(?=\S)(.+?)(?<=\S)~~', '<del>$1</del>')

  # Restore placeholders (a token may contain another token).
  while ($s.Contains($P0)) {
    $s = [regex]::Replace($s, $P0 + '(\d+)' + $P0, { param($m) $script:Tokens[[int]$m.Groups[1].Value] })
  }
  return $s.Replace($BR, '<br>')
}

# Joins the lines of one paragraph, honouring "two trailing spaces" hard breaks.
function ConvertTo-LinesInline([string[]]$lines) {
  $parts = foreach ($l in $lines) {
    if ($l -match ' {2,}$') { $l.Trim() + $BR } else { $l.Trim() }
  }
  return ConvertTo-InlineHtml ((@($parts) -join "`n").TrimEnd($BR.ToCharArray()))
}

# ------------------------------------------------------------------------------
# Block Markdown
# ------------------------------------------------------------------------------
function Split-TableRow([string]$row) {
  $r = $row.Trim()
  if ($r.StartsWith('|')) { $r = $r.Substring(1) }
  if ($r.EndsWith('|') -and -not $r.EndsWith('\|')) { $r = $r.Substring(0, $r.Length - 1) }
  return @([regex]::Split($r, '(?<!\\)\|') | ForEach-Object { $_.Trim() })
}

function ConvertFrom-List([string[]]$Lines, [int]$Start) {
  $null = $Lines[$Start] -match $ReList
  $baseIndent = $Matches[1].Length
  $marker     = $Matches[2]
  $ordered    = $marker -match '^\d'
  $startNum   = if ($ordered) { [int]($marker -replace '\D', '') } else { 1 }

  $items = New-Object System.Collections.Generic.List[object]
  $cur   = $null
  $loose = $false
  $i     = $Start
  $n     = $Lines.Count

  while ($i -lt $n) {
    $line = $Lines[$i]

    if ($line -match '^\s*$') {
      # A blank line ends the list unless the next text is indented into the
      # current item or is another item of this list.
      $j = $i + 1
      while ($j -lt $n -and $Lines[$j] -match '^\s*$') { $j++ }
      if ($j -ge $n) { break }
      $next = $Lines[$j]
      $nextIndent = $next.Length - $next.TrimStart(' ').Length
      if ($nextIndent -ge $cur.ContentIndent) { $cur.Lines.Add(''); $i++; continue }
      $sibling = $false
      if ($next -match $ReList -and $next -notmatch $ReHr) {
        $ni = $Matches[1].Length; $nm = $Matches[2]
        $sibling = ($ni -lt $cur.ContentIndent) -and (($nm -match '^\d') -eq $ordered)
      }
      if ($sibling) { $loose = $true; $i++; continue }
      break
    }

    $indent = $line.Length - $line.TrimStart(' ').Length

    if ($line -match $ReList -and $line -notmatch $ReHr) {
      $mi = $Matches[1].Length; $mm = $Matches[2]; $msp = $Matches[3]; $mt = $Matches[4]
      if ($null -eq $cur -or $mi -lt $cur.ContentIndent) {
        if (($mm -match '^\d') -ne $ordered) { break }   # a different kind of list starts
        $cur = [pscustomobject]@{
          Text          = $mt
          Lines         = New-Object System.Collections.Generic.List[string]
          ContentIndent = $mi + $mm.Length + [Math]::Max(1, $msp.Length)
        }
        $items.Add($cur)
        $i++
        continue
      }
    }

    if ($indent -ge $cur.ContentIndent) {
      $cur.Lines.Add($line.Substring($cur.ContentIndent))
      $i++
      continue
    }

    # Lazy continuation of the item's paragraph.
    if ($Lines[$i - 1] -notmatch '^\s*$' -and -not (Test-BlockStart $line)) {
      if ($cur.Lines.Count -eq 0) { $cur.Text += "`n" + $line } else { $cur.Lines.Add($line.Trim()) }
      $i++
      continue
    }
    break
  }

  $tag  = if ($ordered) { 'ol' } else { 'ul' }
  $attr = if ($ordered -and $startNum -ne 1) { " start=""$startNum""" } else { '' }
  $body = New-Object System.Text.StringBuilder
  foreach ($it in $items) {
    $text  = $it.Text
    $check = ''
    if ($text -match '^\[([ xX])\]\s+(.*)$') {
      $check = if ($Matches[1] -ne ' ') { '<input type="checkbox" disabled checked> ' } else { '<input type="checkbox" disabled> ' }
      $text  = $Matches[2]
    }
    $inline = ConvertTo-LinesInline ($text -split "`n")
    $sub    = if ($it.Lines.Count -gt 0) { ConvertTo-BlockHtml ([string[]]$it.Lines) } else { '' }
    if (-not $inline.Trim() -and -not $sub.Trim()) { continue }   # e.g. an item holding only an editor comment
    if ($loose -and $inline.Trim()) { $inline = "<p>$inline</p>" }
    if ($sub) { $sub = "`n" + $sub }
    [void]$body.Append("<li>$check$inline$sub</li>`n")
  }

  $html = if ($body.Length -gt 0) { "<$tag$attr>`n$($body.ToString())</$tag>`n" } else { '' }
  return [pscustomobject]@{ Html = $html; Next = $i }
}

function ConvertTo-BlockHtml([string[]]$Lines) {
  $out = New-Object System.Text.StringBuilder
  $i = 0
  $n = $Lines.Count

  while ($i -lt $n) {
    $line = $Lines[$i]

    if ($line -match '^\s*$') { $i++; continue }

    # Fenced code block
    if ($line -match $ReFence) {
      $fence = $Matches[1]; $lang = $Matches[2]
      $close = '^ {0,3}' + [regex]::Escape([string]$fence[0]) + '{' + $fence.Length + ',}\s*$'
      $code = New-Object System.Collections.Generic.List[string]
      $i++
      while ($i -lt $n -and $Lines[$i] -notmatch $close) { $code.Add($Lines[$i]); $i++ }
      $i++
      $cls = if ($lang) { ' class="language-' + (ConvertTo-HtmlAttr $lang) + '"' } else { '' }
      [void]$out.Append("<pre><code$cls>" + (ConvertTo-HtmlText ($code -join "`n")) + "</code></pre>`n")
      continue
    }

    # HTML comment (editor notes): skipped, possibly across several lines
    if ($line -match $ReComment) {
      $end = $line.IndexOf('-->', $line.IndexOf('<!--') + 4)
      while ($end -lt 0 -and $i + 1 -lt $n) { $i++; $line = $Lines[$i]; $end = $line.IndexOf('-->') }
      if ($end -lt 0) { $i++; continue }
      $rest = $line.Substring($end + 3)
      if ($rest.Trim()) { $Lines[$i] = $rest } else { $i++ }
      continue
    }

    # Raw HTML block (iframes, <p><small> notes, ...): copied until a blank line
    if ($line -match $ReHtml) {
      while ($i -lt $n -and $Lines[$i] -notmatch '^\s*$') {
        [void]$out.Append((Convert-RawHtml $Lines[$i]) + "`n")
        $i++
      }
      continue
    }

    # ATX heading
    if ($line -match $ReHead) {
      $level = $Matches[1].Length; $text = $Matches[2]
      $id = Get-Slug $text
      [void]$out.Append("<h$level id=""$id"">" + (ConvertTo-InlineHtml $text) + "</h$level>`n")
      $i++
      continue
    }

    # Horizontal rule
    if ($line -match $ReHr) {
      [void]$out.Append("<hr>`n")
      $i++
      continue
    }

    # Blockquote
    if ($line -match $ReQuote) {
      $quote = New-Object System.Collections.Generic.List[string]
      while ($i -lt $n -and $Lines[$i] -match $ReQuote) {
        $quote.Add(($Lines[$i] -replace '^ {0,3}> ?', ''))
        $i++
      }
      [void]$out.Append("<blockquote>`n" + (ConvertTo-BlockHtml ([string[]]$quote)) + "</blockquote>`n")
      continue
    }

    # Table
    if ($line.Contains('|') -and $i + 1 -lt $n -and $Lines[$i + 1] -match $ReTableSep) {
      $aligns = @(Split-TableRow $Lines[$i + 1] | ForEach-Object {
        if ($_ -match '^:-+:$') { 'center' } elseif ($_ -match '-:$') { 'right' } else { '' }
      })
      $header = @(Split-TableRow $line)
      [void]$out.Append("<table>`n<thead>`n<tr>")
      for ($c = 0; $c -lt $header.Count; $c++) {
        $style = if ($c -lt $aligns.Count -and $aligns[$c]) { " style=""text-align: $($aligns[$c])""" } else { '' }
        [void]$out.Append("<th scope=""col""$style>" + (ConvertTo-InlineHtml $header[$c]) + '</th>')
      }
      [void]$out.Append("</tr>`n</thead>`n<tbody>`n")
      $i += 2
      while ($i -lt $n -and $Lines[$i].Contains('|') -and $Lines[$i] -notmatch '^\s*$') {
        $cells = @(Split-TableRow $Lines[$i])
        [void]$out.Append('<tr>')
        for ($c = 0; $c -lt $header.Count; $c++) {
          $cell  = if ($c -lt $cells.Count) { $cells[$c] } else { '' }
          $style = if ($c -lt $aligns.Count -and $aligns[$c]) { " style=""text-align: $($aligns[$c])""" } else { '' }
          [void]$out.Append("<td$style>" + (ConvertTo-InlineHtml $cell) + '</td>')
        }
        [void]$out.Append("</tr>`n")
        $i++
      }
      [void]$out.Append("</tbody>`n</table>`n")
      continue
    }

    # List
    if ($line -match $ReList -and $line -notmatch $ReHr) {
      $list = ConvertFrom-List $Lines $i
      [void]$out.Append($list.Html)
      $i = $list.Next
      continue
    }

    # Paragraph
    $para = New-Object System.Collections.Generic.List[string]
    $para.Add($line)
    $i++
    while ($i -lt $n -and $Lines[$i] -notmatch '^\s*$' -and -not (Test-BlockStart $Lines[$i])) {
      $para.Add($Lines[$i])
      $i++
    }
    $html = ConvertTo-LinesInline ([string[]]$para)
    if ($html.Trim()) { [void]$out.Append("<p>$html</p>`n") }
  }

  return $out.ToString()
}

# ------------------------------------------------------------------------------
# Page template (mirrors _layouts/default.html with paths relative to a subfolder)
# ------------------------------------------------------------------------------
$Template = @'
<!DOCTYPE html>
<!-- GENERATED FILE: built from {{SOURCE}} by scripts/build-pages.ps1.
     Edit the .md file and re-run the script; changes made here will be overwritten. -->
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>{{TITLE}} // DH101</title>
  <meta name="description" content="{{TITLE}}. DH 101 Spring 2026, Denison University: Critical Making, AI Reflection &amp; Digital Culture.">
  <!-- Anti-flicker theme initialization -->
  <script>
    (function() {
      var saved = localStorage.getItem('cyber-theme');
      if (saved === 'light' || saved === 'dark') {
        document.documentElement.setAttribute('data-theme', saved);
      } else if (window.matchMedia && window.matchMedia('(prefers-color-scheme: light)').matches) {
        document.documentElement.setAttribute('data-theme', 'light');
      } else {
        document.documentElement.setAttribute('data-theme', 'dark');
      }
    })();
  </script>
  <link rel="stylesheet" href="../assets/css/cyberpunk.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;600;800;900&family=Rajdhani:wght@400;500;600;700&family=Share+Tech+Mono&display=swap" rel="stylesheet">
</head>
<body>

  <!-- KEYBOARD BYPASS SKIP LINK (WCAG 2.4.1) -->
  <a href="#main-content" class="skip-link">Skip to main content</a>

  <!-- TOP HUD BAR -->
  <header class="cyber-hud-bar" role="banner">
    <div class="hud-branding">
      <a href="../index.html" class="hud-brand-link" aria-label="DH101 Terminal Home">
        <span class="hud-status-dot" aria-hidden="true"></span>
        <span style="color: var(--neon-cyan);">TERMINAL:</span>
        <span style="color: var(--neon-green);">ACTIVE</span>
        <span class="hud-node" style="color: var(--text-muted); margin-left: 0.5rem;">// DH101</span>
      </a>
    </div>

    <div class="hud-actions">
      <!-- THEME TOGGLE BUTTON -->
      <button type="button" class="cyber-theme-toggle" aria-label="Switch to Light Mode" title="Toggle Light / Dark Mode">
        <span class="theme-toggle-icon" aria-hidden="true">☀️</span>
        <span class="theme-toggle-text">DARK</span>
      </button>

      <!-- MOBILE HAMBURGER MENU BUTTON -->
      <button type="button" class="hud-menu-toggle" aria-label="Toggle Navigation Menu" aria-expanded="false" aria-controls="sub-nav">
        <span class="menu-icon" aria-hidden="true">☰</span>
        <span>MENU</span>
      </button>
    </div>

    <!-- RESPONSIVE NAVIGATION DRAWER -->
    <nav id="sub-nav" class="hud-nav-container" aria-label="Course Navigation">
      <ul class="hud-nav">
        <li><a href="../index.html" aria-label="Return to Main Portal home page">◀ MAIN PORTAL</a></li>
        <li><a href="../pages/about.html"{{ACTIVE_ABOUT}} aria-label="View About Me and Qualifications page">ABOUT / QUALIFICATIONS</a></li>
        <li><a href="../index.html#makes"{{ACTIVE_MAKES}} aria-label="View Weekly Makes archive">MAKES</a></li>
        <li><a href="../index.html#reflections"{{ACTIVE_REFLECTIONS}} aria-label="View Weekly Reflections archive">REFLECTIONS</a></li>
        <li><a href="../index.html#dossier"{{ACTIVE_DOSSIER}} aria-label="View Course Dossier and Policies">DOCS</a></li>
      </ul>
    </nav>
  </header>

  <!-- MAIN WRAPPER -->
  <main id="main-content" class="cyber-container" role="main">
    <div class="log-toolbar">
      <a href="../index.html#{{ANCHOR}}" class="cyber-btn" style="font-size: 0.8rem; padding: 0.4rem 1rem;" aria-label="Return to the {{SECTION_NAME}} section of the main portal">
        ◀ RETURN TO PORTAL
      </a>
      <span class="cyber-tag">{{SECTION_LABEL}}</span>
    </div>

    <!-- MARKDOWN CONTENT RENDERED WITH CYBERPUNK STYLING -->
    <article class="markdown-body">
{{BODY}}
    </article>
{{PAGER}}  </main>

  <!-- FOOTER -->
  <footer class="cyber-footer" role="contentinfo">
    <div class="footer-tags">
      <span>// NETWORK: DENISON_DH</span>
      <span>// STATUS: ARCHIVED</span>
      <span>// PROTOCOL: SECURE_MD</span>
    </div>
    <p>© 2026 Aidan Smith // DH101 Spring 2026. Powered by Cyberpunk Design System &amp; WCAG 2.1 AA Accessibility Standards.</p>
  </footer>

  <!-- CYBER THEME & NAVIGATION INTERACTION -->
  <script src="../assets/js/cyber-theme.js" defer></script>

</body>
</html>
'@

function Get-PagerHtml($docs, [int]$k, $section) {
  if (-not $section.Pager -or $docs.Count -lt 2) { return '' }
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append("    <nav class=""log-pager"" aria-label=""$($section.Name) pages"">`n")
  if ($k -gt 0) {
    $p = $docs[$k - 1]
    [void]$sb.Append("      <a href=""$($p.File.BaseName).html"" class=""cyber-btn pager-prev"" rel=""prev""><span class=""sr-only"">Previous page: </span>◀ $(ConvertTo-HtmlText $p.Title)</a>`n")
  }
  if ($k -lt $docs.Count - 1) {
    $x = $docs[$k + 1]
    [void]$sb.Append("      <a href=""$($x.File.BaseName).html"" class=""cyber-btn cyber-btn-pink pager-next"" rel=""next""><span class=""sr-only"">Next page: </span>$(ConvertTo-HtmlText $x.Title) ▶</a>`n")
  }
  [void]$sb.Append("    </nav>`n")
  return $sb.ToString()
}

# ------------------------------------------------------------------------------
# Build
# ------------------------------------------------------------------------------
$utf8  = New-Object System.Text.UTF8Encoding($false)
$built = 0

foreach ($folder in $Folders) {
  $dir = Join-Path $Root $folder
  if (-not (Test-Path $dir)) { continue }
  $section = $Sections[$folder]

  # Pass 1: read every source and find its title (needed for prev/next labels).
  $docs = @(Get-ChildItem -Path $dir -Filter *.md -File | Sort-Object Name | ForEach-Object {
    $text = [IO.File]::ReadAllText($_.FullName, $utf8).TrimStart([char]0xFEFF)
    $text = $text -replace "`r`n?", "`n" -replace "`t", '    '
    # Strip Jekyll front matter if a file ever gains some.
    $text = [regex]::Replace($text, '\A---\n(?:[\w-]+:.*\n)*---\n', '')
    $lines = $text.Split("`n")
    $h1 = @($lines | Where-Object { $_ -match '^#\s+\S' } | Select-Object -First 1)
    $title = if ($h1.Count) { Get-PlainText ($h1[0] -replace '^#\s+', '') } else { $_.BaseName }
    [pscustomobject]@{ File = $_; Lines = $lines; Title = $title }
  })

  # Pass 2: convert and write each page.
  for ($k = 0; $k -lt $docs.Count; $k++) {
    $doc = $docs[$k]
    $script:Slugs = @{}
    # Not re-indented: extra leading spaces would change the contents of <pre> blocks.
    $body = (ConvertTo-BlockHtml ([string[]]$doc.Lines)).TrimEnd()

    $active = ' class="active" aria-current="page"'
    $isAbout = ($folder -eq 'pages' -and $doc.File.BaseName -eq 'about')
    $html = $Template
    $html = $html.Replace('{{SOURCE}}', "$folder/$($doc.File.Name)")
    $html = $html.Replace('{{TITLE}}', (ConvertTo-HtmlAttr $doc.Title))
    $html = $html.Replace('{{ANCHOR}}', $section.Anchor)
    $html = $html.Replace('{{SECTION_NAME}}', $section.Name)
    $html = $html.Replace('{{SECTION_LABEL}}', (ConvertTo-HtmlText $section.Label))
    $html = $html.Replace('{{ACTIVE_ABOUT}}', $(if ($isAbout) { $active } else { '' }))
    $html = $html.Replace('{{ACTIVE_MAKES}}', $(if ($folder -eq 'makes') { ' class="active"' } else { '' }))
    $html = $html.Replace('{{ACTIVE_REFLECTIONS}}', $(if ($folder -eq 'reflections') { ' class="active"' } else { '' }))
    $html = $html.Replace('{{ACTIVE_DOSSIER}}', $(if (($folder -eq 'pages' -or $folder -eq 'ai-log') -and -not $isAbout) { ' class="active"' } else { '' }))
    $html = $html.Replace('{{PAGER}}', (Get-PagerHtml $docs $k $section))
    $html = $html.Replace('{{BODY}}', $body)   # last, so page text can never be mistaken for a placeholder

    $target = Join-Path $dir ($doc.File.BaseName + '.html')
    [IO.File]::WriteAllText($target, $html.Replace("`r`n", "`n"), $utf8)
    Write-Host ("  built  {0,-32} <- {1}/{2}" -f "$folder/$($doc.File.BaseName).html", $folder, $doc.File.Name)
    $built++
  }
}

Write-Host "Done: $built page(s) generated."
