local Context = require("Test.Remote.Context")
local M = {}

local function limited(value, limit, budget)
  local text = Context.Text(value, math.min(limit, budget.bytes))
  budget.bytes = budget.bytes - #text
  return text
end

local function safe(value, seen, depth, budget)
  budget.n = budget.n + 1
  if budget.n > 2048 then
    return limited("<node limit>", 32, budget)
  end
  local kind = type(value)
  if "string" == kind then
    return limited(value, 4096, budget)
  end
  if "boolean" == kind or "nil" == kind then
    return value
  end
  if "number" == kind then
    if value ~= value or math.abs(value) == math.huge then
      return limited("<nonfinite>", 32, budget)
    end
    return value
  end
  if "table" ~= kind then
    return limited("<" .. kind .. ">", 32, budget)
  end
  if seen[value] then
    return limited("<cycle>", 32, budget)
  end
  if depth >= 6 then
    return limited("<depth limit>", 32, budget)
  end
  seen[value] = true
  local result = {}
  local count = 0
  for key, item in next, value, nil, nil do
    count = count + 1
    if count > 128 or budget.n > 2048 or budget.bytes <= 256 then
      break
    end
    if type(key) == "string" or type(key) == "number" then
      local name = limited(key, 256, budget)
      result[name] = safe(item, seen, depth + 1, budget)
    end
  end
  seen[value] = nil
  return result
end

function M.New(gi)
  local task, world, serial
  serial = 0
  return function(request, now, currentWorld, manager)
    if task and task.status == "running" and world ~= currentWorld then
      task.status, task.error = "cancelled", "world changed"
      task.co = nil
    end
    world = currentWorld
    local op = request.command
    if "tick" == op then
      if task and task.status == "running" then
        task.now = now
        if now >= task.deadline then
          task.status, task.error, task.co = "timeout", "task deadline exceeded", nil
        else
          local ok, value = coroutine.resume(task.co)
          if not ok then
            task.error = Context.Text(debug.traceback(task.co, tostring(value)), 8192)
            task.status, task.co = "failed", nil
          elseif coroutine.status(task.co) == "dead" then
            task.result = safe(value, {}, 0, {n = 0, bytes = 32768})
            task.status, task.co = "succeeded", nil
          end
        end
      end
      return {}
    elseif "execute_lua" == op then
      assert(currentWorld, "world unavailable")
      assert(not task or task.status ~= "running", "instance busy")
      assert(type(request.code) == "string", "code must be a string")
      local timeout = request.timeout or 30
      assert(type(timeout) == "number" and timeout > 0 and timeout <= 300, "timeout must be in (0,300]")
      local fn, err = load("return function(ctx)\n" .. request.code .. [[

end]], "remote-test", "t", _G)
      assert(fn, err)
      serial = serial + 1
      task = {
        id = request._execution_id or tostring(serial),
        status = "running",
        steps = {},
        params = request.params or {},
        now = now,
        deadline = now + timeout
      }
      local ctx = Context.New(gi, currentWorld, manager, task)
      local body = fn()
      task.co = coroutine.create(function()
        return body(ctx)
      end)
      return {
        execution_id = task.id
      }
    elseif "get_result" == op then
      assert(task and task.id == request.execution_id, "unknown or expired execution id")
      return {
        execution_id = task.id,
        status = task.status,
        result = task.result,
        error = task.error,
        steps = task.steps
      }
    elseif "describe" == op then
      return {
        status = task and task.status or "idle",
        execution_id = task and task.id
      }
    end
    error("unknown command")
  end
end

function M.CreateBridge(gi)
  local json = require("rapidjson")
  local dispatch = M.New(gi)
  return function(payload, now, world, manager)
    local ok, result = xpcall(function()
      return dispatch(json.decode(payload), now, world, manager)
    end, debug.traceback)
    if not ok then
      return json.encode({
        ok = false,
        error = Context.Text(result, 8192)
      })
    end
    return json.encode({ok = true, data = result})
  end
end

return M
