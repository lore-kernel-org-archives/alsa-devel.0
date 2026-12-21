Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EB0606CB69
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=sR0aQygI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z1bl+0Xu
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B93EC6031B;
	Mon, 21 Dec 2026 18:23:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B93EC6031B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873802;
	bh=V4vxccUlAS83TaPwlNJBvzZW4ZGqsx1suNAJO9LoxwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=sR0aQygIi1A2E+Jy6yeOw/RwWaq3DnYawIQbUOJ1bwzEKmdGlRRgK+2SBxjJvOo24
	 aYTmJGRyKqWQ7XiqAXmvwQRlhEh7qKRQkYQhi51qSQ/OTItaPqWCIJ76BV6LLqQGGJ
	 HLX0oS542tB3mbaNAS2IdgUpXTS2hrn7QeCg2EnI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E27B7F80845; Mon, 21 Dec 2026 18:20:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AE8B5F80847;
	Mon, 21 Dec 2026 18:20:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1C4A1F806F9; Mon, 21 Dec 2026 18:20:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873648;
	b=bt+g7T7iraMPHiOfPFA2SIfRXR8O3gaMX8OuaAgGSsQeV2Zq5gzEgum7o+nX4Uz9H9ld
	 Edk7In8jfAk2hbpUmbOKq1niwrCq1ftyWTaOn5zh9kVzcsyw+IiZFKDH5ggf54JyPN1dT
	 v9jblmtUnG3e4+k5p0tQmqgbiwLdEccUBn2Me7H/uZlKnxkyivi5PsK7F8Hpnb4f+xQEM
	 mqbNEo7sRok7AxXCp0gElRhrKJKTrEC9SYsoo6z1PPNZR5kYGG57XvPK885zvnYUl0Bij
	 rNUk81sVc9Nsc+/7LSrJIU7LO1bmHPAW9bD3IjAWN4fL0ms+sF03vRz1wss6HqBv9gg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873648;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=V4vxccUlAS83TaPwlNJBvzZW4ZGqsx1suNAJO9LoxwY=;
	b=VwYeBBy1vJVH3OsYD2RUgIXkFRoVPJe6WsHA7YwLDYNNFgThayOM+mmYx31mt17CKPj4
	 y8cuEYQqEHhv1xDbmnZPfKwW4L5Vjt6MtEMYuHdmBVTtGcIQv9J7a936WCeLEK6TZDFEF
	 azYIXB9wFa02Gwu1A1GXdMPQC1V+R1prSLJb9PvpbEyc1xxjXllTpDFgJWrhA1nEz5LKi
	 DDfPZFQLiughdvhtrANzq1LVylO9DU4GD417x4pyLh0yVVgkftD8dfyf4YAMFQfo6DIAO
	 2ZZOFPCP9O9dNl5zJi0gUF+HAuPv05H7oUtgBEogib7D0Bfeg+MCb5+kw3kd29T7hng==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Z1bl+0Xu;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 59848F806D0
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:20:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 59848F806D0
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Z1bl+0Xu
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C535622D5;
	Mon, 21 Dec 2026 17:20:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39321F000E8;
	Mon, 21 Dec 2026 17:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873645;
	bh=X/PPZ7B2i/GFj47ABYhNy9RP29xtQ4wznxw2dA+96DE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z1bl+0XuJvGBi/D32LFULT3iLgR8fGL6RpQcfmMmhv7Q4pU9ENdY7Jgb2BNv1rNk2
	 SoHizkUnHhwtZ2ZAmUmZJICondU2wjkpRCTcL3vr+wgDhyRcITygxPzqM4vDE+PDJB
	 he4kyA+hbtDOCaCZk2609o1e2/NTyjfTsTym7ghQ4GrNBGP3lZHkYUECrDzkraVtKO
	 orsUZKmqRyw6aff8PUyB/RwMa7YBi6mrQdUnwRAD7Y95EUwlYk3zOFXHmabLRYBcLW
	 z6qabqJO/Lujwinn9vGi/2W9Om8ZmZEaW+Ojpzcb3MSYgWMXMK7DLnyOFA8zuJ4GYN
	 quyxTfc4zXKEw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cian Ruane <cian.ruane1@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Add quirk for Huawei MateBook
 X Pro 2020
Date: Mon, 21 Dec 2026 11:52:39 -0500
Message-ID: <20261221171316.1184659-244-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 3INFTVJE4YUUHOHOPUU5TH22YA6RRO4Q
X-Message-ID-Hash: 3INFTVJE4YUUHOHOPUU5TH22YA6RRO4Q
X-MailFrom: sashal@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3INFTVJE4YUUHOHOPUU5TH22YA6RRO4Q/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Cian Ruane <cian.ruane1@gmail.com>

[ Upstream commit f82a447ceebd1012d4dcbc48a4404c7e85d55109 ]

The Huawei MateBook X Pro 2020 (MACHC-WAX9) has a combined headphone and
microphone jack, but the BIOS marks pin 0x19 as unconnected (0x411111f0).
As a result the headset microphone is missing and only the internal
microphone is available.

The mic mute LED on the F7 key does not follow the capture mute state
either. The machine uses the PCI subsystem vendor ID 0x1e83 (Huaqin)
rather than 0x19e5, so the Huawei vendor-wide quirk that sets up the LED
does not match.

Add a fixup that configures pin 0x19 as a headset microphone without its
own jack detection and chains to ALC269_FIXUP_HEADSET_MODE, which enables
headset mode and the mic mute LED. This is the MACHR-WX9 fixup without
its other pin overrides. The remaining BIOS pin defaults work, and pin
0x14, which the MACHR-WX9 uses for a second speaker pair, produces no
sound on this machine. Configuring pin 0x19 with presence detection
(0x04a11040) does not work either: the jack state drops to unplugged
while the headset is still connected.

Tested on: HUAWEI MACHC-WAX9 (MateBook X Pro 2020), BIOS 1.26,
Ubuntu 26.04 (kernel 7.0.0-38-generic, with this patch backported).

Signed-off-by: Cian Ruane <cian.ruane1@gmail.com>
Link: https://patch.msgid.link/20261027234732.6893-1-cian.ruane1@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f82a447ceebd` to the checked-out Linux v7.3.6 tree.** The
Huawei MateBook X Pro 2020 loses a physical headset input because its
BIOS marks the microphone pin as disconnected. Its F7 microphone-mute
indicator also misses the existing Huawei LED quirk. The fix selects one
subsystem ID, overrides one pin, and uses headset and LED handling
already present in v7.3.6. The upstream diff needs a context adjustment.
I verified that the adjusted patch applies and compiled the affected
driver object. [Verified v7.3.6 backport](/tmp/machc-
review.FohiYmyg/machc-v7.3.6.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ALSA: hda/realtek:` · `Add` · Apply a model-specific
audio quirk for the Huawei MACHC-WAX9. |
| 1.2 Tags | `Signed-off-by: Cian Ruane <cian.ruane1@gmail.com>` ·
`Link:
https://patch.msgid.link/20261027234732.6893-1-cian.ruane1@gmail.com` ·
`Signed-off-by: Takashi Iwai <tiwai@suse.de>`. These are all the
trailers. The author’s hardware test is recorded in the body. |
| 1.3 Failure and cause | The author reports that BIOS 1.26 sets pin
`0x19` to `0x411111f0`, leaving only the internal microphone available.
The machine’s PCI subsystem vendor is `0x1e83`, while the Huawei LED
fallback matches `0x19e5`. The author tested the patch on the physical
laptop with Ubuntu 26.04 kernel `7.0.0-38-generic`. |
| 1.4 Hidden fix | The subject says “Add quirk,” but the body identifies
two observable failures. It also records why the precise pin value
matters. Enabling independent presence detection made a connected
headset appear unplugged. [Original submission](https://patch.msgid.link
/20261027234732.6893-1-cian.ruane1@gmail.com) |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `sound/hda/codecs/realtek/alc269.c`, **11 additions, 0
deletions**. Three data declarations change. No function is added or
modified. |
| 2.2 Hunk behavior | The first hunk adds the private fixup ID. The
second gives it a one-pin override, `0x19 = 0x04a11140`, and chains it
to `ALC269_FIXUP_HEADSET_MODE`. The third selects it for subsystem ID
`1e83:3e21` during normal codec probe. |
| 2.3 Mechanism | The local HDA parser skips pins marked
`AC_JACK_PORT_NONE`. The replacement value describes an external
microphone and sets `AC_DEFCFG_MISC_NO_PRESENCE`, so the driver can use
the input without relying on that pin’s faulty jack detection. [Pin
parser](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:209) ·
[Jack detection](/home/sasha/linux-cve/sound/hda/common/jack.c:29) |
| 2.4 Quality and risk | The exact subsystem match and single-pin
override keep regression risk low. The author tested the alternative
with presence detection and found it unreliable. The patch also avoids
overriding speaker pin `0x14`, which the author found produced no sound
on this model. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Local blame traces the neighboring Huawei entries and
headset-to-LED chain to `aeeb85f26c3b`, the Realtek driver split.
Upstream-parent blame traces the neighboring 2019 MACHR-WX9 entry to
`11bdeb33df05`. Neither establishes when the 2020 laptop first exhibited
the firmware problem. Its first affected kernel release is unverified. |
| 3.2 Fixes target | There is no `Fixes:` trailer to follow. The
reported cause is a firmware pin default and a missing machine match. |
| 3.3 File history | Recent local changes include a headset-microphone
fix for ASUS (`7c0b34f98b0a`) and mute-LED support for HP
(`40ce3ee67f23`). The 2019 Huawei quirk and the neighboring HONOR entry
are absent from local ancestry. They explain the diff context mismatch.
|
| 3.4 Author | The path-limited HDA history search from January 2025
found this submission as Cian Ruane’s only match. The author supplied
the hardware test. Takashi Iwai, listed as a SOUND maintainer, committed
the patch. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | The new entry refers directly to
`ALC269_FIXUP_HEADSET_MODE`. That fixup already chains to
`ALC255_FIXUP_MIC_MUTE_LED` locally. The 2019 Huawei quirk is an example
cited by the author, with no reference to its ID in the added code.
[Local fixup chain](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:4897) |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID.
`-a` found one revision, v1. The retrieved thread contains the
submission and Iwai’s reply accepting it. The reply contains no change
request, objection, or stable nomination. [Submission](https://patch.msg
id.link/20261027234732.6893-1-cian.ruane1@gmail.com) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87cxspswtr.wl-tiwai@suse.de/)
|
| 4.2 Recipients | `b4 dig -w` and the mail headers identify Takashi
Iwai as the addressee, with Jaroslav Kysela, `linux-sound`, and `linux-
kernel` copied. Iwai replied. There is no independent `Reviewed-by:` or
`Tested-by:` trailer. |
| 4.3 Bug report | The original submission is the firsthand report and
hardware test. The model-and-symptom archive search returned that
thread. One tested machine is documented. |
| 4.4 Series | The submission is a standalone `[PATCH]`. The revision
and author/subject searches found no companion patch. |
| 4.5 Stable discussion | Searches of the stable archive by `MACHC-WAX9`
and by exact subject both returned “No results found.” The decision
rests on the hardware failure and local code. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The affected objects are the fixup enum,
`alc269_fixups[]`, and `alc269_fixup_tbl[]`. |
| 5.2 Callers | The HDA driver core calls the codec’s probe callback.
The registered ALC256 codec uses `alc269_probe()`, which passes both
tables to `snd_hda_pick_fixup()`. [Driver binding](/home/sasha/linux-
cve/sound/hda/common/bind.c:124) · [Quirk selection](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9458) |
| 5.3 Callees | `snd_hda_apply_fixup()` applies the pin override at
`PRE_PROBE`, before `alc269_parse_auto_config()`. The headset callback
sets the parser flags and later installs the headset hooks. The chained
LED callback enables generic capture-mute LED handling. [Fixup
dispatch](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:784) ·
[Headset callback](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:2130) · [LED
callback](/home/sasha/linux-cve/sound/hda/codecs/realtek/realtek.c:165)
|
| 5.4 Reachability | The omission takes effect automatically at device
probe. A user encounters it through ordinary headset capture and
capture-mute controls. The ALSA control-write path is available to a
process with permission to use the sound device. [ALSA control
write](/home/sasha/linux-cve/sound/core/control.c:1394) |
| 5.5 Similar patterns | The local Acer Aspire headset quirk already
uses a one-pin `0x19` override with independent detection disabled and
the same headset-mode chain. The Dell four-pole headset fixup also uses
that chain. [Local examples](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:4887) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local exposure | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138`. The ALC256 driver, disconnected-pin parser behavior, and
`0x19e5` Huawei fallback are present. The sound tree contains no MACHC-
WAX9 or `1e83:3e21` entry. The author’s firmware report therefore
matches a concrete omission in this checkout. [Huawei vendor
fallback](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8637)
|
| 6.2 Backport difficulty | **Minor context adjustment, verified.**
Plain `git apply --check` rejected the upstream diff at the absent
MACHR-WX9 context. I relocated the three insertions using local
neighbors, preserving all 11 upstream additions verbatim. The result
passed `git apply --check`, applied to a fresh copy of the `HEAD` file,
and compiled as `alc269.o` with the driver enabled. [Adjusted
patch](/tmp/machc-review.FohiYmyg/machc-v7.3.6.patch) |
| 6.3 Alternative fix | Searches by model, subsystem ID, and subject
found no equivalent local change. The existing `MACH-WX9` entry matches
`19e5:3204` and uses a different pin configuration. [Existing model
entry](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8496) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects one
subsystem ID in the ALSA Realtek HDA codec driver. Losing the headset
microphone is a functional failure for users of that machine. |
| 7.2 Activity | The latest 20 local Realtek commits include microphone,
speaker, and LED corrections for individual machines. The candidate
follows an established local driver pattern. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Users of the MACHC-WAX9 with subsystem ID
`1e83:3e21` and the ALC269-family codec driver enabled. The hardware
evidence covers BIOS 1.26. |
| 8.2 Trigger | Normal codec initialization reads the BIOS pin default.
Plugging in a headset exposes the missing input, and changing capture
mute exposes the indicator problem. No special timing or privileged
operation is required to encounter either symptom during ordinary
permitted audio use. |
| 8.3 Severity | **MEDIUM.** The external microphone is unavailable, and
the F7 indicator fails to track capture mute. The documented impact is
loss of audio functionality on the affected machine. |
| 8.4 Benefit and risk | **High benefit for affected users, low
regression risk.** The patch restores a physical input and its mute
indication through an exact-ID match, one pin override, and existing
callbacks. The remaining uncertainty is runtime behavior on v7.3.6
hardware. The local test covered compilation. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For:** firsthand hardware report and test, a
failure explained by local code, exact subsystem match, and a verified
backport. **Against:** the original diff needs context adjustment, which
the supplied patch resolves. **Unresolved:** physical testing of v7.3.6,
behavior on other BIOS revisions, and the first affected release. |
| 9.2 Stable criteria | **1 PASS** — the pin encoding and chain agree
with local code, and the author tested the machine. **2 PASS** — a
physical input and mute indication fail. **3 PASS** — losing headset
capture is a user-visible hardware failure covered by the stable rules.
**4 PASS** — 11 additions in one driver file. **5 PASS** — the diff adds
only private quirk data. **6 PASS** — the adjusted patch applies and the
object compiles. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10) |
| 9.3 Exception | Model-specific hardware quirk in an existing driver. |
| 9.4 Decision basis | The exact hardware match and verified local fixup
chain make this suitable for v7.3.6. The adjusted patch carries only the
changes needed for this laptop. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Used `git show` and `git interpret-trailers --parse` on
`f82a447ceebd`. Verified the subject, author, committer, three trailers,
firmware values, and reported hardware test. |
| 2 | Checked the upstream parent and result blob IDs against the
supplied diff. `git show --numstat` and hunk inspection confirmed
`+11/−0`, three declarations, one pin, one ID, and one chain. Decoded
both pin values against the local HDA definitions. |
| 3 | Ran range-limited `git blame` on `HEAD` and the upstream parent,
path-limited file and author logs, and `git merge-base --is-ancestor`
for the neighboring commits. Checked `MAINTAINERS` and the older Huawei
LED history. The driver split is in local ancestry. The MACHR-WX9 and
neighboring HONOR commits are absent. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both archived
messages. Direct web opens failed and ordinary archive GETs returned
HTTP 403. The b4 mailbox and public-inbox POST searches supplied the
thread and search results. Both stable-specific POST queries explicitly
returned “No results found.” |
| 5 | Semcode was unavailable. Traced the codec binding, exact-ID
lookup, pin parser, fixup dispatcher, headset hooks, capture controls,
and LED trigger in local source. Compared the Acer and Dell entries. |
| 6 | Checked `git describe HEAD`, the Makefile version, local source,
and path-limited history. Tested both the rejected upstream diff and the
successful adjustment. Applied the adjustment to a fresh `HEAD` snapshot
and verified it matched the compiled source byte-for-byte. Kbuild
produced an x86-64 `alc269.o` in an isolated build with
`CONFIG_SND_HDA_CODEC_ALC269=y`. |
| 7 | Checked the driver’s Kconfig and Makefile and the latest 20 local
commits under `sound/hda/codecs/realtek/`. |
| 8 | Cross-checked the reported symptoms against pin parsing, PCI
matching, ALSA control access, and mic-mute LED handling. Severity and
risk are assessments based on the documented failure and the scope of
the diff. |
| 9 | Checked the six criteria against the local stable rules, the
author’s test, and the local apply and compile results. **Unverified:**
runtime behavior on a physical MACHC-WAX9 running this exact build,
other BIOS revisions, and the first affected kernel release. |

**YES**

 sound/hda/codecs/realtek/alc269.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 1f028f628b369..d78d166aeeab8 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4324,6 +4324,7 @@ enum {
 	ALC255_FIXUP_DELL_HEADSET_MIC,
 	ALC256_FIXUP_HUAWEI_MACH_WX9_PINS,
 	ALC256_FIXUP_HUAWEI_MACHR_WX9_PINS,
+	ALC256_FIXUP_HUAWEI_MACHC_WAX9_PINS,
 	ALC298_FIXUP_HUAWEI_MBX_STEREO,
 	ALC295_FIXUP_HP_X360,
 	ALC295_FIXUP_HP_PAVILION_X360,
@@ -5055,6 +5056,15 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC269_FIXUP_HEADSET_MODE
 	},
+	[ALC256_FIXUP_HUAWEI_MACHC_WAX9_PINS] = {
+		.type = HDA_FIXUP_PINS,
+		.v.pins = (const struct hda_pintbl[]) {
+			{ 0x19, 0x04a11140 }, /* use as headset mic, without its own jack detect */
+			{ }
+		},
+		.chained = true,
+		.chain_id = ALC269_FIXUP_HEADSET_MODE
+	},
 	[ALC298_FIXUP_HUAWEI_MBX_STEREO] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_huawei_mbx_stereo,
@@ -8718,6 +8728,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1e50, 0x7007, "Positivo DN50E", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
 	SND_PCI_QUIRK(0x1e50, 0x7036, "Acer Gadget E10 ETBook", ALC233_FIXUP_WUJIE_SPEAKERS),
 	SND_PCI_QUIRK(0x1e50, 0x7038, "Positivo DN140", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
+	SND_PCI_QUIRK(0x1e83, 0x3e21, "Huawei MACHC-WAX9", ALC256_FIXUP_HUAWEI_MACHC_WAX9_PINS),
 	SND_PCI_QUIRK(0x1ee7, 0x204e, "HONOR DRA-XX M1020", ALC256_FIXUP_HONOR_DRA_XX_SPEAKERS),
 	SND_PCI_QUIRK(0x1ee7, 0x2078, "HONOR BRB-X M1010", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1ee7, 0x2081, "HONOR MRB-XXX M1020", ALC256_FIXUP_HONOR_MRB_XXX_M1020_AUDIO),
-- 
2.53.0

