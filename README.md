<p align="center">
  <img src="https://raw.githubusercontent.com/uranest/core/main/assets/logo.png" width="110" alt="Ura">
</p>

<h1 align="center">ai</h1>

<p align="center">
  Chat interface for <a href="https://github.com/uranest/ura">ura</a>.<br>
  One API over Ollama and llama.cpp.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-0.0.1-2F74E8" alt="version 0.0.1">
  <img src="https://img.shields.io/badge/deps-http%20json%20llama-555" alt="deps http json llama">
</p>

---

Talk to a model with turns. Ollama is the HTTP backend. llama.cpp loads a GGUF file.

```ura
use "@/core"
use "@/ai"

fn main() i32:
    mind Ai = Ai::new(Ai::Backend::OLLAMA)
    match mind.open("127.0.0.1", 11434, "q:latest"):
        case fail(why): io::fatal(why)
        case ok():
    mind.system = "Answer in one short sentence."

    match mind.ask("Say hello."):
        case fail(why): io::fatal(why)
        case ok(text):
            io::out(text.chars())
            io::out("\n")
    return 0
```

```ura
brain Ai = Ai::new(Ai::Backend::LLAMA)
match brain.open("model.gguf"):
    case fail(why): io::fatal(why)
    case ok(got):
        brain = got

turns Array<Ai::Turn>
ask Ai::Turn
ask.role = "user"
ask.content = "Say hello."
turns.push(ask)

match brain.chat(turns):
    case ok(text):
        io::out(text.chars())
```

A dropped `Ai` closes a llama model. `close()` is still there when you want the status.

## API

| Call | Result |
|---|---|
| `Ai::new(backend)` | `Ai` |
| `mind.open(host, port, model)` | `Status` |
| `mind.open(path)` | `Promise<Ai>` |
| `mind.ask(text)` | `Promise<String>` |
| `mind.chat(turns)` | `Promise<String>` |
| `mind.ready()` | `bool` |
| `mind.close()` | `Status` |
| `Ai::Turn` | `role`, `content` |

`mind.system` is the system prompt. `mind.tokens` caps llama.cpp replies.

## Native library

```
make          # install llama.cpp C libraries if they are missing
make check
```

`ura install` installs the Ura package. The C library is installed by `make` in that package folder. If the C library is missing, the package prints the full folder path and the command to copy: `make -C` followed by that path.

## Files

```
_.ura
turn/_.ura
client/_.ura
client/open.ura
client/prompt.ura
client/ollama.ura
client/llama.ura
client/chat.ura
tests/_.ura
```

## Used by

This library stays in [uranest](https://github.com/uranest). These apps use it:

- Medi — local ChatGPT-style assistant.
- ai-chat — guest chat and saved history.
