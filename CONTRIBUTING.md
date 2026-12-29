# Contributing to Perigee

Thanks for taking a look. I built Perigee for fun and work on it when I have time, so here's what to expect before you spend yours.

## Ideas

[Open an issue](https://github.com/rkeshs/perigee/issues) and say what you're trying to do. I read feature requests, and I might build one if I like it and have the time. I can't promise that, or say when.

## Bugs

Open an issue with:

- what you did, what you expected and what happened
- your system, such as macOS 15 or Windows 11
- a screenshot, if it's something you can see

Check the screenshot for project names you'd rather keep private.

## Pull requests

Pull requests are welcome, but reviewing takes time I often don't have. Yours may wait a long while, and I may not get to it at all. That says nothing about your work.

What helps:

- **Keep it small.** One fix or one feature is much easier to review.
- **Ask first about big changes.** Open an issue, so you don't build something I'd say no to.
- **Say how you tested it**, with a screenshot if it changes how something looks.

If you need a change soon, fork it. The licence allows that, and I won't mind.

## Working on the code

Perigee is written in [Blood](https://github.com/anomalyco/blood). The [README](README.md#get-perigee) shows how to install it and build the app.

```sh
blood pkg fetch    # the first time only
blood check        # types and ownership
blood test         # all the tests
```

Run both before you open a pull request.

| Folder | What's in it |
|---|---|
| `core` | Finding projects, reading skills, installing, updating and undoing. It knows nothing about windows. |
| `app` | The window: `model.blood` holds the state, `views.blood` draws it and `main.blood` runs it. |
| `system` | The Dock icon, and whether the system is light or dark. |
| `cli` | The `perigee` command. |
| `skills` | The skill that teaches agents to use the command. |

Three things to know:

- **Try installs, updates and removals on a throwaway project.** The app changes real files.
- **To support another agent**, add a line to `AGENTS` in `core/agents.blood`.
- **Stay compatible with the [`skills`](https://github.com/vercel-labs/skills) command.** Both use the same lock files, so keep any field Perigee doesn't recognise.
