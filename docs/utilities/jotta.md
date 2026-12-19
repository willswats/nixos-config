# Jotta

Generate a [personal login token](https://www.jottacloud.com/web/secure) and login:

```bash
jotta-cli login
```

(desktop) Sync:

```bash
jotta-cli sync setup --root /run/media/will/2TB/Dropbox
```

(laptop) Sync:

On setup exclude folders `Games`, `Entertainment`, `Edits` and `DotsGames`.

```bash
jotta-cli sync setup --root /home/will/Dropbox
```

Then:

```bash
jotta-cli sync start
```
