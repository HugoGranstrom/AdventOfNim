#--gc:orc
#switch("define", "release")
switch("define", "nimPreviewHashRef")
switch("path", "helpers")
# begin Nimble config (version 2)
when withDir(thisDir(), system.fileExists("nimble.paths")):
  include "nimble.paths"
# end Nimble config
