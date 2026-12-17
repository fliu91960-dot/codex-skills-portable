param([string]$Destination = "$(if($env:CODEX_HOME){$env:CODEX_HOME}else{Join-Path $HOME '.codex'})\skills",[switch]$IncludeSystem,[switch]$IncludeBackup)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$tmp=Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
[void][IO.Directory]::CreateDirectory($tmp)
$zip=Join-Path $tmp 'library.zip'
$m=Get-Content -Raw -LiteralPath "$PSScriptRoot/manifest.json"|ConvertFrom-Json
$out=[IO.File]::Create($zip)
try{
 foreach($p in ($m.PSObject.Properties|Sort-Object Name)){
  $file=Join-Path $PSScriptRoot $p.Name
  if((Get-FileHash -LiteralPath $file).Hash -ne $p.Value){throw "Hash mismatch $file"}
  $src=[IO.File]::OpenRead($file)
  try{$src.CopyTo($out)}finally{$src.Dispose()}
 }
}finally{$out.Dispose()}
$stage=Join-Path $tmp 'stage'
[IO.Compression.ZipFile]::ExtractToDirectory($zip,$stage)
[void][IO.Directory]::CreateDirectory($Destination)
foreach($folder in Get-ChildItem -LiteralPath $stage -Directory -Force){
 if($folder.Name -eq '.system' -and !$IncludeSystem){continue}
 $target=Join-Path $Destination $folder.Name
 if(Test-Path -LiteralPath $target){Write-Output "Skipped $target";continue}
 foreach($child in Get-ChildItem -LiteralPath $folder.FullName -Force){
  if(!$IncludeBackup -and $child.Name -like 'ppt-master-backup-*'){continue}
  [void][IO.Directory]::CreateDirectory($target)
  Copy-Item -LiteralPath $child.FullName -Destination $target -Recurse -Force
 }
 Write-Output "Installed $target"
}
if((Resolve-Path -LiteralPath $tmp).Path -eq $tmp -and (Split-Path $tmp -Leaf) -match '^[0-9a-f-]{36}$'){Remove-Item -LiteralPath $tmp -Force -Recurse}
