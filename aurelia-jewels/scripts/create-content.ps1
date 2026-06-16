# ============================================================
#  Lumiere Jewels - content seeding via Shopify Admin REST API
#  Reads Hebrew content from content-data.json (UTF-8), sends UTF-8 bodies.
#  Idempotent: skips collections/products/pages that already exist.
# ============================================================
$ErrorActionPreference = "Stop"

# --- load .env ---
$envPath = Join-Path $PSScriptRoot "..\.env"
$cfg = @{}
Get-Content $envPath -Encoding UTF8 | Where-Object { $_ -match "^\s*[^#].*=" } | ForEach-Object {
  $k,$v = $_ -split "=",2; $cfg[$k.Trim()] = $v.Trim()
}
$store = $cfg["SHOPIFY_STORE_URL"]
$ver   = $cfg["SHOPIFY_API_VERSION"]
$token = $cfg["SHOPIFY_ACCESS_TOKEN"]
$base  = "https://$store/admin/api/$ver"
$H     = @{ "X-Shopify-Access-Token" = $token }

# --- load data (UTF-8) ---
$dataPath = Join-Path $PSScriptRoot "content-data.json"
$data = (Get-Content $dataPath -Encoding UTF8 -Raw) | ConvertFrom-Json

function Api($method, $path, $bodyObj) {
  $uri = "$base/$path"
  $bytes = $null
  if ($bodyObj) {
    $json = $bodyObj | ConvertTo-Json -Depth 12
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($json)
  }
  for ($i=0; $i -lt 6; $i++) {
    try {
      if ($bytes) { return Invoke-RestMethod -Uri $uri -Headers $H -Method $method -Body $bytes -ContentType "application/json; charset=utf-8" }
      else        { return Invoke-RestMethod -Uri $uri -Headers $H -Method $method }
    } catch {
      $code = $_.Exception.Response.StatusCode.value__
      if ($code -eq 429) { Start-Sleep -Milliseconds 1800; continue }
      Write-Host "  ! API error $code on $method $path" -ForegroundColor Red
      try { $r = New-Object IO.StreamReader($_.Exception.Response.GetResponseStream()); Write-Host ("    " + $r.ReadToEnd()) -ForegroundColor Red } catch {}
      throw
    }
  }
}

Write-Host "== Connected to $store ==" -ForegroundColor Cyan

# 1) SMART COLLECTIONS (rule: product tag == handle)
$existing = (Api GET "smart_collections.json?limit=250" $null).smart_collections
foreach ($c in $data.collections) {
  if ($existing | Where-Object { $_.title -eq $c.title }) {
    Write-Host "  = collection exists: $($c.title)" -ForegroundColor DarkGray; continue
  }
  $payload = @{ smart_collection = @{
    title = $c.title; body_html = "<p>$($c.body)</p>"; sort_order = "best-selling"
    rules = @( @{ column="tag"; relation="equals"; condition=$c.tag } ); disjunctive = $false
  }}
  $r = Api POST "smart_collections.json" $payload
  Write-Host "  + collection: $($c.title)  (id $($r.smart_collection.id))" -ForegroundColor Green
}

# 2) PRODUCTS
$imgBase = "https://images.unsplash.com/"
$existProds = (Api GET "products.json?limit=250&fields=id,title" $null).products
foreach ($p in $data.products) {
  if ($existProds | Where-Object { $_.title -eq $p.title }) {
    Write-Host "  = product exists: $($p.title)" -ForegroundColor DarkGray; continue
  }
  $images = @(); foreach ($im in $p.imgs) { $images += @{ src = "$imgBase$im" } }
  $payload = @{ product = @{
    title = $p.title; body_html = "<p>$($p.body)</p>"; vendor = "Lumiere Jewels"
    product_type = $p.cat; tags = $p.tags; status = "active"; images = $images
    variants = @(@{ price = "$($p.price)"; sku = $p.sku; inventory_management = "shopify"
      inventory_quantity = 10; weight = [double]$p.weight; weight_unit = "g" })
    metafields = @(
      @{ namespace="specs"; key="material"; type="single_line_text_field"; value="$($p.material)" }
      @{ namespace="specs"; key="stone";    type="single_line_text_field"; value="$($p.stone)" }
      @{ namespace="specs"; key="carat";    type="single_line_text_field"; value="$($p.carat)" }
      @{ namespace="specs"; key="origin";   type="single_line_text_field"; value="$($p.origin)" }
      @{ namespace="specs"; key="weight_g"; type="single_line_text_field"; value="$($p.weight)" }
    )
  }}
  $r = Api POST "products.json" $payload
  Write-Host "  + product: $($p.title)  (id $($r.product.id), $($p.price) ILS)" -ForegroundColor Green
}

# 3) PAGES
$existPages = (Api GET "pages.json?limit=250&fields=id,handle" $null).pages
foreach ($pg in $data.pages) {
  if ($existPages | Where-Object { $_.handle -eq $pg.handle }) {
    Write-Host "  = page exists: $($pg.handle)" -ForegroundColor DarkGray; continue
  }
  $r = Api POST "pages.json" @{ page = @{ title=$pg.title; handle=$pg.handle; body_html=$pg.body } }
  Write-Host "  + page: $($pg.title)  (/pages/$($pg.handle))" -ForegroundColor Green
}

Write-Host "`n== DONE ==" -ForegroundColor Cyan
