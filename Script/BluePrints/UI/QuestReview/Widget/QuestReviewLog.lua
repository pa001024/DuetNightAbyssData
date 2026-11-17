require("UnLua")
local DEBUG_LOG = false
return function(Tag, Fmt, ...)
  if not DEBUG_LOG then
    return
  end
  local Ok, Text = pcall(string.format, Fmt, ...)
  _G.DebugPrint(string.format("[QR/%s] %s", tostring(Tag), Ok and Text or tostring(Fmt)))
end
