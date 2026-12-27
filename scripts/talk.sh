#!/usr/bin/expect -f
# Sprachchat mit Devin: startet den Chat, schaltet Sprache ein und hört zu.
set repo [file dirname [file dirname [file normalize [info script]]]]

# Fenstergröße beim Start übernehmen und bei Änderungen weitergeben.
proc sync_size {} {
  global spawn_out
  if {![catch {exec stty size </dev/tty} size]} {
    catch {stty rows [lindex $size 0] columns [lindex $size 1] < $spawn_out(slave,name)}
  }
}

set timeout 90
# Ohne langes Nachdenken antwortet Devin im Gespräch schneller.
spawn -noecho $repo/scripts/chat.sh --reasoning none {*}$argv
sync_size
trap sync_size WINCH

expect {
  "❯" {}
  timeout { puts "\nDer Chat ist nicht gestartet."; exit 1 }
  eof { exit 1 }
}

# Eingabe schicken und dabei weiterlesen, sonst blockiert der Chat.
# Feste Dauer, weil die Statuszeile jede Sekunde tickt und nie ganz still ist.
# Achtung: expect versteht Musterlisten nur, wenn sie über mehrere Zeilen gehen.
proc drain {} {
  set end [expr {[clock milliseconds] + 700}]
  set ::timeout 1
  while {[clock milliseconds] < $end} {
    expect {
      -re {.+} {}
      timeout {}
    }
  }
}
proc enter {text} { drain; send -- $text; drain; send -- "\r" }

# Die erste Antwort dauert am längsten. Die Begrüßung wärmt das Modell vor.
enter "Begrüße mich in einem kurzen Satz."
set timeout 60
expect {
  "state=done" {}
  timeout {}
  eof { exit 1 }
}

enter "/voice on"
set timeout 20
expect {
  "Ctrl+B to start" { drain; send -- "\x02" }
  timeout { puts "\nSprache ließ sich nicht einschalten. Tippe /voice status." }
  eof { exit 1 }
}
interact
