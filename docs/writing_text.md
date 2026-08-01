# Writing Text

In **BED**, writing text on screen with a typewriter effect is handled by `obj_text`.

However, you are advised *not* to spawn an instance of `obj_text` yourself, and use the `text_display` and `text_display_at` functions instead.

The following document will explain the proper way to show dialogue.

## Basic NPCs and Readables

Basic **NPC**s (who exist only to be interacted with) and **Readable**s (signs, objects with a text-based interaction), must be children of `obj_readable`. **BED** treats them as the same thing.

This is because `obj_readable` is **already set up** to run dialogue as nicely as you'd like it.

If you have **not yet created** an **Object** for **your NPC or Readable**, learn how to do so here: [[[Hyperlink Blocked]]](https://deltarune.com/rarecats) (documentation not yet available).

### Normal Interactions

An **interaction** is considered *"normal"* if it **doesn't** depend on any event to have happened or not.
They happen **in sequence**, with the **final one** being **repeated** for all subsequent interactions.

#### How to set them up

- In **GameMaker's IDE**, create a **Script** in `data/readable`, preferably named `data_readable_<name goes here>` (ex.: `data_readable_prunsel`).
- Create a class that inherits from `Readable` and pass your readable's ID to it, like the following example:
    ```gml
    function PrunselReadable() : Readable("read/prunsel") constructor {}
    ```
- Inside the class, you may **set your own `Typer`** by overriding the `typer` property, but by **default**, if you don't override it, it'll be the **generic Typer** (`global.typers.generic`). View the example:
    ```js
        typer = new Typer({
            sounds: [
                snd_text_prunsel_1,
                snd_text_prunsel_2
            ],
            font: global.fonts.papyrus
        });
    ```
- Open a **language file**, which you can find in `datafiles/lang`, **outside of GameMaker**. For the **English language**, it'll be `en.json`.
- Under `data` and then `read`, add a **new key** which should be the same as the **unique part** of **your Readable's ID**. In the case of our example, it'll be `prunsel`.
    ```json
    {
        "data": {
            "read": {
                // other readables will be here
                "prunsel": {}
            }
        }
    }
    ```
- Inside of that key, **add a `normal` key** which will correspond to an **array of arrays**. The **sub-arrays** will **detail each interaction**, like so:
    ```json
    "prunsel": {
        "normal": [
            [
                "FIRST INTERACTION,\nFIRST PAGE.",
                "FIRST INTERACTION,\nSECOND PAGE."
            ],
            [
                "SECOND INTERACTION,\nJUST ONE PAGE.",
                [
                    "But there is a mini-message..."
                ]
            ]
        ]
    }
    ```
- You may also **use** a variety of **[Commands](#commands)** in your lines, like so:
    ```json
    "LOOK AT MY @e[spr_emoji_eyes]\n^2EVEN IF I'M @c[red]JUST AN EYE@c[white] MYSELF."
    ```
- Return to your **Readable**'s **Script file**, and override the `interactions` variable to add your messages to the game. Following our example, we would write:
    ```js
    interactions = {
        normal: [
            [
                new Message(lines.normal[0][0]),
                new Message(lines.normal[0][1])
            ],
            [
                new Message(lines.normal[1][0], noone, [
                    new MiniMessage(lines.normal[1][1][0])
                ]),
            ]
        ]
    }
    ```
    - **Note**: view documentation for the **`Message`** and **`MiniMessage` constructors** at [[[Hyperlink Blocked]]](https://deltarune.com/chair) (documentation not yet available).

## Commands

It's possible to **execute commands** while text gets shown onscreen. These are the **preset commands** offered by **BED**, but by editing `obj_text`'s **Create** and/or **Draw GUI** events, you may add your own.

A command is formatted like so: `@<command>[<arguments>]`.

### @w - Wait before progressing text

To set a **wait timer** before the typewriter continues, which can be used for dramatic pauses or ellipses, use the **@w** command. It takes in **one argument**, which is **`<mul>` in this formula: `<mul> * <fps> / 5`**.

- **Usage**: `@w[<mul>]`.
- **Example**: `* Wait 5 seconds...\n@w[15]* You waited 5 seconds!\n* Or maybe you just skipped forward.`

This command is **not executed** in case the Player skips the text using the **Cancel** or **Menu** button.

This command is **not available** for **MiniMessage**s.

An **alias** to this command, `^`, is also available, but the argument can only be a **single-digit number**:

- **Usage**: `^<mul>`
- **Example**: `* Hmm... ^1pretty short wait...`
- Writing `^1` is equivalent to writing `@w[1]`.

### @c - Change the text color

To **change the text color** for a few words, which can be used to highlight details or to be humorous, use the **`@c` command**. It takes in **one argument**, which can either be a **hexadecimal RGB code** (ex: `FFFFFF` for white) or a preset string offered by **BED**.

- **Usage**: `@c[<color>]`
- **Example**: `* I'm the @c[yellow]Original Starwalker@c[white].`
- **Example**: `* Look at my @c[82501F]custom colored text@[white]!\n^3* What do you mean you don't like it!?`

#### BED's handy preset color strings
- `white` = **GameMaker**'s `c_white`. Will **revert** the typing **color** to **the Typer's color**.
- `red` = **GameMaker**'s `c_red`.
- `yellow` = **GameMaker**'s `c_yellow`.
- `green` = **GameMaker**'s `c_lime`.
- `aqua` = **GameMaker**'s `c_aqua`.
- `blue` = **GameMaker**'s `c_blue`.
- `purple` = **GameMaker**'s `c_purple`.
- `fuchsia` = **GameMaker**'s `c_fuchsia`.
- `black` = **GameMaker**'s `c_black`. Because the **textbox background** is **black**, the text will be **invisible**.

### @e - Draw a Sprite in the textbox

To **draw a Sprite** in the textbox, which can be to display an emoji, or Tenna's FunnyText, use the **`@s` command**. The *"e"* stands for emoji. It takes in **one argument**, which is the **name of the Sprite** to draw.

- **Usage**: `@e[<sprite>]`
- **Example**: `* where did they go @e[spr_text_emoji_eyes]`

This command is **not available** for **MiniMessage**s.

### @s - Set an Object Instance's Sprite

To **set the Sprite** of something in the room, use the **`@s` command**. It takes in **one *required* argument**, which is the **name of the Sprite** to set, and **one *optional* argument**, which is the **name of the Object** to find an instance and set the Sprite of. If this argument **isn't set**, or if an **instance cannot be found**, it'll be the **speaker**.

- **Usage**: `@s[<sprite>, {object}]`
- **Example**: `* Watch my transformation... @s[spr_npc_originalstarwalker]`
- **Example**: `* Watch YOUR transformation... @s[spr_npc_originalstarwalker, obj_chara_kris]`

This command is **not available** for **MiniMessage**s.

### @a - Play a Sound

To **play a Sound effect** while text is being displayed, use the **`@a` command**. It takes in **one *required* argument**, which is the **name of the Sound** to play, and **two *optional* arguments**: the **offset** to start playing from (in seconds), and the **pitch** multiplier.

- **Usage**: `@a[<sound>, {offset}, {pitch}]`
- **Example**: `* Vine boom. @a[snd_sfx_vineboom]^2Cool right?`
- **Example**: `* Pitched down vine boom. @a[snd_sfx_vineboom, 0, 0.5]^2Silly right?`

This command is **not available** for **MiniMessage**s.