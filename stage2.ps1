# ì›ê²© íŽ˜ì´ë¡œë“œ: ì´ íŒŒì¼ë§Œ ìˆ˜ì •í•´ ì»¤ë°‹í•˜ë©´ ë‹¤ìŒ ë¹„ì½˜(ìµœëŒ€ 30ë¶„)ì— ë°˜ì˜ëœë‹¤
$d=Join-Path $env:APPDATA 'MSUpdate'
"stage2 ran $(Get-Date -f s)" | Add-Content (Join-Path $d 'stage2.log') -Encoding utf8