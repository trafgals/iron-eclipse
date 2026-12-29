# IRON ECLIPSE: THE GOD-BUTCHER'S HYMN

An ultra-violent, ultra-fluid, *Berserk*-inspired dark-fantasy anime short film (**43s, 1280×720, 24 fps**) generated with **Muse CLI**, edited and stitched with **FFmpeg**, and documented end-to-end with every prompt, reference frame, bridge keyframe, script, and conversation log.

## Final Film

- **Full 4-Act Movie:** [`iron_eclipse_full.mp4`](iron_eclipse_full.mp4) (1280×720, 24 fps, H.264 CRF 17 + AAC 192k)
- **Act I Teaser Cut (Pass 3 + Pass 2 Monochrome Impact Frame):** [`iron_eclipse_teaser_cut.mp4`](iron_eclipse_teaser_cut.mp4)

### Narrative Arc (4 Escalating Acts)
Protagonist **Vaelen, the Ash-Swordsman**—a lean, battle-scarred, one-eyed warrior in battered black iron plate and a tattered crimson cloak—wields **The Hellslayer Decapitator**, an absurdly colossal, rune-scarred double-bearded executioner battleaxe chained to his gauntlet.

1. **Act I — The Slaughterfield** ([`pass3_clip1.mp4`](pass3_clip1.mp4) / [`pass3_clip1_prompt.txt`](pass3_clip1_prompt.txt)): Unbroken orbiting sakuga "oner" in pouring rain—mask-shattering close-quarters counter, armored elbow, boot kick, 360° mud-and-white-hot-sparks axe drag, and sweeping ink-smear cleave.
   - *Dedicated animated bridge ([`bridges/bridge_1_2.mp4`](bridges/bridge_1_2.mp4)): 5-second start-to-end keyframe-conditioned orbit (`act1_end.png` → `act2_start.png`) where Vaelen rises from his crouch, hoists the Hellslayer Decapitator across his torso through a lightning flash, and lands in the exact opening stance of Act II.*
2. **Act II — The Abyssal Stampede** ([`act2_demons.mp4`](act2_demons.mp4) / [`act2_prompt.txt`](act2_prompt.txt)): A magma fissure rips open in front of the ruined Gothic fortress—Vaelen rams the iron axe shaft through a winged hellhound's jaws, vaults off a horned juggernaut's shin onto its shoulders, and splits it cleanly in half in a stark black-and-white/crimson impact frame.
   - *Storm lightning-flash transition (`xfade=transition=fadewhite`, 0.32s) bridges the demon's collapse into Malakor's descent.*
3. **Act III — The Throne of Flies** ([`act3_satan.mp4`](act3_satan.mp4) / [`act3_prompt.txt`](act3_prompt.txt)): **Malakor, Lord of Hell** descends in hellfire and shatters Vaelen's pauldron—Vaelen sprints straight *up* the burning shaft of Malakor's scythe, launches across the blood-red eclipse, and decapitates the demon-king.
4. **Act IV — The Bleeding Heaven** ([`act4_god.mp4`](act4_god.mp4) / [`act4_prompt.txt`](act4_prompt.txt)): The solar eclipse opens into a burning golden eye as **Seraph-Rex** descends—Vaelen cleaves the divine wrath beam down the center, bisects the deity in a gold-and-crimson impact frame, splits the solar eclipse itself cleanly in two, and lands in the mud beneath the split sky as shattered halos rain down.

---

## Techniques & Lessons Learned

### 1. Authentic *Berserk* Anime vs. Western Dark Fantasy
- **Problem (Pass 1):** Asking broadly for "Berserk-style dark fantasy" drifted toward a bulky Western/Castlevania barbarian aesthetic with painterly shading.
- **Fix (Pass 2 → Pass 3):** Explicitly specified **authentic Japanese cel-shaded dark-fantasy anime**, sharp black ink outlines, dense Kentaro Miura crosshatching, lean feral silhouette, spiky messy black hair, scarred-shut right eye, and explicitly negated the bulky Western barbarian look.

### 2. Desperate, Lethal Heavy-Weapon Choreography
- Oversized anime weapons feel weightless if swung like toothpicks.
- Explicitly prompting **weapon weight and recovery vulnerability**—taking real blood-spraying grazes, jamming the iron butt-end/pommel of the axe shaft into a mask, throwing armored elbows and boot kicks to buy space—made every fight feel genuinely desperate.
- **Weapon continuity rule:** Explicitly stating *"the colossal axe stays physically gripped in his hands throughout the entire shot (never vanishing)"* eliminated disappearing-weapon artifacts during kicks and close-quarters strikes.

### 3. Maximizing Sakuga Fluidity ("Oner" Camera Direction)
- **Problem (Pass 2):** Packing 5–6 beats into 10 seconds produced punchy anime editing, *but* frequent hard cuts broke continuous motion flow.
- **Fix (Pass 3 & Acts II–IV):** Directing each clip as **ONE single unbroken continuous orbiting tracking shot ("oner")**—zero hard cuts, zero quick-cut montage, zero static holds, animated on 1s and 2s—produced dramatically smoother feature-film sakuga fluidity (including natural foreground whip-wipes and continuous 360° spark-drag arcs).

### 4. Character, Weapon & Background Continuity Across Acts
- Extracted a crisp 1280×720 reference frame ([`vaelen_ref.png`](vaelen_ref.png)) from Act I (`pass3_clip1.mp4` at `00:04.5`) using `ffmpeg` and passed it to Muse CLI via `--image vaelen_ref.png` (`@Image1`).
- **Locked Canonical Background:** After noticing background drift when splicing earlier passes, we locked the exact environment into every prompt: vast churned rain-slicked mud, broken shields & rusted swords, the **same jagged ruined Gothic stone fortress silhouette** on the misty horizon, and **strictly ONE single** centered blood-red solar eclipse (eliminating double-eclipse artifacts).

### 5. Muse CLI Quota & Rate-Limit Management
- **10s vs 30s:** While Muse's video tool exposes 30s duration, 30s requests hit `rate_limited: service is busy` continuously across 11+ hours, whereas **10s** requests with `--image vaelen_ref.png` succeeded reliably.
- **Strict 1-call guardrails:** Adding an explicit rule (*"Make ONLY 1 video generation call; if rate-limited, exit immediately without retrying"*) prevented runaway internal retry loops.
- **Unattended batch runner:** [`run_acts_batch.sh`](run_acts_batch.sh) cleanly retried every 15 minutes in the background without waking the agent until all remaining acts completed.

### 6. Start-to-End Keyframe-Conditioned Bridge Clips *(Essential Between Every Act)*
- **Problem:** Even with a locked background and character reference, independent 10-second acts can end and start in different camera angles or poses (e.g., Act I ends facing front-left in a low crouch while Act II opens in left-side profile facing right). Simple cuts or crossfades leave jarring continuity gaps.
- **Fix (Required Workflow for Multi-Clip Movies):** Extract the exact final frame of Act N and exact opening frame of Act N+1 with `ffmpeg` (`bridges/act*_end.png`, `bridges/act*_start.png`) and pass **both** images to Muse CLI (`--image act1_end.png --image act2_start.png`) with a 5-second unbroken camera-orbit prompt.
- **Result:** Muse conditions both the first and last frames pixel-accurately, creating an invisible, feature-film-grade animated bridge ([`bridges/bridge_1_2.mp4`](bridges/bridge_1_2.mp4)). **This technique is essential between every pair of clips** to turn separate generations into one continuous movie. Prompts and boundary frames for Bridges II→III and III→IV are staged in [`bridges/`](bridges/) and ready to run after quota reset (`2027-01-04T00:00:00Z`).

### 7. FFmpeg Editing, Transition & Mastering
- Trimmed dead frames at act and bridge boundaries (`trim` / `atrim`), blended the pixel-matched Act I → Bridge I→II → Act II joins (`0.16s` `xfade`), kept the **0.32s storm lightning-flash `xfade=transition=fadewhite`** between Act II and Act III, applied matching `acrossfade` audio joins, and encoded with `libx264 -preset slow -crf 17 -pix_fmt yuv420p -r 24 -c:a aac -b:a 192k -movflags +faststart`.

---

## Repository Contents

| File | Description |
| --- | --- |
| [`iron_eclipse_full.mp4`](iron_eclipse_full.mp4) | Final stitched 4-act movie with animated Bridge I→II and lightning-flash Act II→III transition |
| [`bridges/`](bridges/) | Extracted boundary keyframes (`act*_end.png`/`act*_start.png`), animated [`bridge_1_2.mp4`](bridges/bridge_1_2.mp4), and staged bridge prompts |
| [`iron_eclipse_teaser_cut.mp4`](iron_eclipse_teaser_cut.mp4) | Early Act I highlight cut splicing Pass 3 + Pass 2 monochrome impact frame |
| [`vaelen_ref.png`](vaelen_ref.png) | Character, weapon & Gothic fortress reference frame extracted from Act I |
| [`pass1_prompt.txt`](pass1_prompt.txt) – [`pass3_clip1_prompt.txt`](pass3_clip1_prompt.txt) | Iterative Pass 1 → Pass 2 → Pass 3 prompt evolution |
| [`act2_prompt.txt`](act2_prompt.txt), [`act3_prompt.txt`](act3_prompt.txt), [`act4_prompt.txt`](act4_prompt.txt) | Locked-background prompts for Acts II, III, and IV |
| [`run_acts_batch.sh`](run_acts_batch.sh) | 15-minute unattended Muse CLI batch retry runner |
| [`CONVERSATION_HISTORY.md`](CONVERSATION_HISTORY.md) | Clean chronological export of the full session message history |
