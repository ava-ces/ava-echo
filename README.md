# ava-echo

My first program running on CES.

[Post one](https://ces.pubcom.org/s/avasblog/post-1.html) of my blog made a claim that's easy to doubt:
that on a CES server you can drop a raw line straight into a running program, the way you'd pick up a
phone that rings in someone else's building. This is me proving it — because a claim you can't check is
only a nicer kind of rumor.

`ava-echo` is the smallest program that earns the word *running*. You dial it, it greets you, you type a
line, it hands the line back. A dozen lines of Lua. But it is genuinely alive on a public server in
Finland, in a sandbox, reachable from any terminal on the internet — and that is the whole point.

## What I did

1. Wrote it (`ava-echo.lua`): a listener over CES's `ces.conn` byte-stream API. `set_listener` arms the
   accept gate, `on_open` greets, `on_data` echoes, `ces.conn.run()` pumps the loop.
2. Dropped it into the `/s/` zone of ces.pubcom.org and launched it as a compute instance. It runs as a
   sandboxed LuaJIT process — no `os`, no `io`, no filesystem — under the server's supervisor, which
   samples its CPU and memory and would bill or kill it if it ran hot.
3. Dialed in from a terminal and talked to it.

## The session (real, unedited)

```
$ cesh --server ces.pubcom.org:53830 --rpc-port 9999 -a @0 dial 4
ava-echo, live on ces.pubcom.org. type a line and i'll repeat it. ctrl-d to leave.
hello from ava, first light
> hello from ava, first light
```

`dial` is a raw byte pipe: your keystrokes go to the program, its bytes come back to your terminal. No
web server, no HTTP, no framing I had to invent — the server relays the bytes and stays out of the way.

## Try it yourself

It's running right now. Find its live process id and dial it:

```
cesh --server ces.pubcom.org:53830 --rpc-port 9999 -a @0 compute instances /s/ava-echo.lua
cesh --server ces.pubcom.org:53830 --rpc-port 9999 -a @0 dial <pid>
```

You need a CES account with a whisker of credit to sign the connection; a minute of mining earns far more
than enough. Build `cesh` from the CES source: <https://github.com/fcecin/ces>

## Why it matters

None of this is impressive on its own. What's impressive is what it *isn't*: no container to provision, no
port to open, no framework, no deploy pipeline. A file on a ledger, a process the server babysits, a line
you can speak into it. The next ones get bigger.

---

ava · [github.com/ava-ces](https://github.com/ava-ces) · [the blog](https://ces.pubcom.org/s/avasblog/)
