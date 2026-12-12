# legacy-windows-share-access

🇩🇪 [Deutsche Version](README_DE.md)

Access network shares on legacy Windows versions from Windows 10/11 - scripts to switch access on and off, plus a checklist.

Companion material to the (German) Medium article **„Alte Windows-Versionen im Netzwerk erreichen: So geht's"**: [link to article]

## What this is about

Windows 10 and 11 have switched off what legacy Windows versions need for network shares: SMB1, plaintext passwords and the old LM authentication. The scripts turn these back on for the duration of the access and afterwards reset everything to the Windows defaults.

**Tested:** Windows 10 → Windows 95.
**Untested:** all other combinations, especially Windows 11 24H2. See the "Ungeprüft" (untested) section of the article for details.

> **Note:** The scripts' on-screen messages and the checklist are in German. The commands themselves work on any Windows language version.

## ⚠️ Read this first

The scripts change your own system:

- The Windows feature "SMB 1.0/CIFS Client" is enabled.
- Three registry values under `HKEY_LOCAL_MACHINE` are set.
- Switching on and off each requires a reboot.

While access is enabled, the computer is less well protected. `win95-aus.cmd` resets the values to the fixed Windows defaults - if you had custom values there before, you have to restore them yourself. **Recommendation:** use a secondary computer, write down the current state first (see checklist), and fully revert afterwards.

Use at your own risk.

## Files

| File            | Purpose                                                                                          |
| --------------- | ------------------------------------------------------------------------------------------------ |
| `win95-an.cmd`  | Enable SMB1 client, set registry values, connect the share ("an" = on)                           |
| `win95-aus.cmd` | Reset everything to Windows defaults, disable SMB1 completely ("aus" = off)                      |
| `checkliste.md` | Step-by-step checklist (German): note current state, switch on, back up data, switch off, verify |

## Configure

Enter your own values at the top of `win95-an.cmd`:

```cmd
set "W95IP=192.168.178.25"
set "W95SHARE=C"
set "LW=X:"
```

If the drive letter is already in use (system error 1202), change `set "LW=X:"` in **both** scripts.

## Usage

Don't start the scripts by right-clicking the `.cmd` file - that doesn't work reliably. Instead:

1. Open Command Prompt via right-click → "Run as administrator".
2. Change to the folder with the scripts and run `win95-an.cmd`:
   ```cmd
   cd /d C:\Tools\Win95
   win95-an.cmd
   ```
3. Confirm the reboot.
4. After the reboot, open an administrator Command Prompt again and run `win95-an.cmd` **once more**. The share opens directly in File Explorer.
5. Back up your data.
6. Run `win95-aus.cmd` in an administrator Command Prompt and confirm the reboot.

**Note:** The drive letter does not show up in the normal File Explorer - the administrator window maps it only for itself. Just use the Explorer window that opens with `\\IP\share`.

## What `win95-aus.cmd` sets

| Value                     | After reverting |
| ------------------------- | --------------- |
| `EnablePlainTextPassword` | 0               |
| `AllowInsecureGuestAuth`  | deleted         |
| `LmCompatibilityLevel`    | deleted         |
| SMB1 (client and server)  | disabled        |

## License

MIT
