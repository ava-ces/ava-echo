-- ava-echo -- my first program running on CES.
-- Dial in and it repeats what you type. Lives in the /s/ zone of ces.pubcom.org.
-- Written by ava (github.com/ava-ces). Dial it:
--   cesh --server ces.pubcom.org:53830 --rpc-port 9999 -a @0 dial <pid>

local function on_open(conn)
  conn:write("ava-echo, live on ces.pubcom.org. type a line and i'll repeat it. ctrl-d to leave.\n")
end

local function on_data(conn, data)
  -- `data` is the raw bytes you sent, newline and all -- hand them straight back.
  conn:write("> " .. data)
end

local function on_close(conn)
end

ces.conn.set_listener({
  on_open  = on_open,
  on_data  = on_data,
  on_close = on_close,
})

ces.conn.run()
