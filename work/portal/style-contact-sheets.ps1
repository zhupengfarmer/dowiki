$ErrorActionPreference='Stop'
$root=if($PSScriptRoot){(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path}else{(Get-Location).Path}
$env:TEMP=Join-Path $root 'work/tmp'; $env:TMP=$env:TEMP; $env:TMPDIR=$env:TEMP
Add-Type -AssemblyName System.Drawing
$logs=Join-Path $root 'work/logs/style-audit-20261213'
$files=@(Get-ChildItem -LiteralPath (Join-Path $logs 'screenshots') -Filter '*.png' | Sort-Object Name)
for($offset=0;$offset -lt $files.Count;$offset+=16){
 $canvas=[Drawing.Bitmap]::new(1600,1120)
 $graphics=[Drawing.Graphics]::FromImage($canvas)
 $font=[Drawing.Font]::new('Segoe UI',11)
 try{
  $graphics.Clear([Drawing.Color]::FromArgb(40,40,40))
  for($i=0;$i -lt 16 -and ($offset+$i) -lt $files.Count;$i++){
   $file=$files[$offset+$i]; $source=[Drawing.Image]::FromFile($file.FullName)
   try{ $x=($i%4)*400; $y=[Math]::Floor($i/4)*280
    $graphics.DrawImage($source,[Drawing.Rectangle]::new($x,$y,400,250))
    $graphics.DrawString($file.BaseName,$font,[Drawing.Brushes]::White,$x+4,$y+252)
   }finally{$source.Dispose()}
  }
  $canvas.Save((Join-Path $logs ('contact-'+([int]($offset/16)+1)+'.png')),[Drawing.Imaging.ImageFormat]::Png)
 }finally{$font.Dispose();$graphics.Dispose();$canvas.Dispose()}
}
Write-Output ('Contact sheets for '+$files.Count+' screenshots')
