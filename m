Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A6160A0333
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=q+jBpAqe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gueb524h
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 21BB1602EE;
	Mon, 21 Dec 2026 18:20:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 21BB1602EE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873663;
	bh=JQRgB7NrYEH5ApmutI1QBg4sBh23nf5kIwvrovesE7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=q+jBpAqe5DxjzsjX0a8E69FP2nQECTS/FKkXSgDe4sTVo6JQB8w9ARXw2QK8BSSeJ
	 7IbkCkbmDECy39GxB3d/Hp+0jmJiO+N7iCF/A6opaERhCqrgJyR5I+cZd7R1ESQ3Ps
	 NJCrlbVy88JnpBS8BAs5jJm6TzTVnz7iMeaWvn0g=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EFD5CF80878; Mon, 21 Dec 2026 18:18:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BD402F8087C;
	Mon, 21 Dec 2026 18:18:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4B287F80854; Mon, 21 Dec 2026 18:18:38 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873516;
	b=g+1pI9K6FBEkT9jbcOxKO4RKd6cCvXNjF1pQShGWSIfIFK0Wcr40FZlgNLTIl/cKWB4N
	 hlmSJfEZV+hQNj+KkLU42iuBffBczsfmhr5VvUwodrUIsUpbXHPlgdYaspTl5ONJrQjXx
	 +x+QqFYV3bZMvnvzLIppJwOGUzDVG0RYmdg5Eq4r8rPkGuEUE59wqdYL4e1SF0L7KgWTR
	 CDGWH+fnejX1Ku8f3u0vHkHdj1XFlRPTat/owa6LLpfci/oLREDA6cBJM/G5ugRATj2zw
	 acrlK+vkcVVH8w/MZrKMpHn+vm4uES4S2qD8md3AyyFUUEFHaeoODU5BqorKslPXlbQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873516;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=JQRgB7NrYEH5ApmutI1QBg4sBh23nf5kIwvrovesE7U=;
	b=DFLpk1lnCIW7VRSVIjWdJCdXpBPGVrPi03cVQaxSrVBjtSDmAbdey0ixEsKn6UGlsrzh
	 GrU5FXPdAXGrEcFsqCdCrRpsmNDEKAGjswKBP9qsCzBqI4adP10XoeghRNqYTp5Lgq61u
	 Pl0ITzfKSdR+nl1S5Ivc4WlTa7/AuPYCGoRU7BRPCQasxbqHheshBWKXgxBjbFpOHWP6X
	 quC1pqSTVPEdaeZLRHMP3U9/C5RDf41/2W3IvCZhfNHPGBxVtHc7UDlXQQMxsvu3UeMtB
	 MXtyEzEXqbxhZBSvTwE37ZnOeH6pU0APxfxDz30a/iud33JGmadWtpGaCJUhxqqUayw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Gueb524h;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 143D6F806FC
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:18:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 143D6F806FC
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Gueb524h
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D66B662252;
	Mon, 21 Dec 2026 17:18:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9791F008B4;
	Mon, 21 Dec 2026 17:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873513;
	bh=SZ2TVaR9xLcg/+D4yPtwyE9D9zkpZvuqVbCFovz/ndg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gueb524hNH+R7bp6v8VxNna8dNYqze9hEdGyxNQly0teCQcca6HptQTxrNV+bI4YN
	 0NNtXb9YNg5HNR1Rd6Z/zW9JbsUKKBdxn355LcuBrTO5MVxM43RPEzIhXVDB8kEpMp
	 dJjn6fiw2qDDguN0dGaoaHLQsSNA857wi95CtnlTPZne5TXERmeX/yU73PImxPpDdS
	 h8S7eRLSNUCAUu0vU1mUQRLUeV7WhTUnFGLQk6UgbGdAXd1GWrle2tokZSqn2YJG/3
	 pF53L9zUbxrNeQuSjWUKHEbGuI4Y5NUAe1V7kbGWrmTlTWQYKwq+OX1yMxJGzSkmqZ
	 40PAhxzo1z25g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andrea Di Pietro <andreadipietro084@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable mute LEDs for HP
 OmniBook 7 14-hg0xxx
Date: Mon, 21 Dec 2026 11:51:26 -0500
Message-ID: <20261221171316.1184659-171-sashal@kernel.org>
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
Message-ID-Hash: EXIUHF3TK23QAPCXCVCIGTCYFBKVALKP
X-Message-ID-Hash: EXIUHF3TK23QAPCXCVCIGTCYFBKVALKP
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/EXIUHF3TK23QAPCXCVCIGTCYFBKVALKP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Andrea Di Pietro <andreadipietro084@gmail.com>

[ Upstream commit 463f7353676179a0535dcc2aa21516a4595b4601 ]

Use ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS for PCI SSID 103c:8f07
(HP OmniBook 7 Laptop 14-hg0xxx) so both mute and mic-mute LEDs
work alongside the dual CS35L41 I2C amplifiers.

Signed-off-by: Andrea Di Pietro <andreadipietro084@gmail.com>
Link: https://patch.msgid.link/20261121174326.16369-1-andreadipietro084@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `463f735367617` to the checked-out v7.3.6 tree.** Its
entry for HP subsystem ID `103c:8f07` already configures the two CS35L41
amplifiers but omits the speaker-mute and microphone-mute LEDs. The one-
line change selects an existing fixup that keeps the same amplifier
callback and registers both LEDs. The author confirmed both indicators
work on this exact laptop. [Local quirk entry](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:7926) · [Author’s hardware report]
(https://patch.msgid.link/20261121174326.16369-1-
andreadipietro084@gmail.com)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | **Record:** Subsystem `ALSA: hda/realtek`. Verb `Enable`. The
stated intent is to make both mute indicators work on the HP OmniBook 7
Laptop 14-hg0xxx. |
| 1.2 | **Record:** The complete trailers are `Signed-off-by: Andrea Di
Pietro <andreadipietro084@gmail.com>`, `Link:` to the original
submission, and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There are
no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
stable `Cc` trailers. [Submission](https://patch.msgid.link/202611211743
26.16369-1-andreadipietro084@gmail.com) |
| 1.3 | **Record:** The body identifies the exact SSID, both affected
LEDs, and the dual I²C amplifiers. It gives no affected kernel version
or crash trace. The submission explains the mechanism: the old entry
selected amplifier setup alone. |
| 1.4 | **Record:** “Enable” describes a hardware bug fix. The laptop
has physical mute indicators, and the author reports that selecting the
combined quirk makes them follow the mute controls. |

### Phase 2 — Diff

| Step | Record |
|---|---|
| 2.1 | **Record:** One file, `sound/hda/codecs/realtek/alc269.c`, with
one insertion and one deletion. The only hunk replaces one initializer
in `alc269_fixup_tbl[]`. No function changes. |
| 2.2 | **Record:** On normal codec probe, `103c:8f07` currently selects
`ALC287_FIXUP_CS35L41_I2C_2`. The replacement selects
`ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS` and updates the diagnostic
name from “HP Agusta G7KX” to the retail model. The numeric match stays
identical. |
| 2.3 | **Record:** This is an incomplete hardware quirk. Both fixups
call `cs35l41_fixup_i2c_two`; the replacement then chains to
`ALC245_FIXUP_HP_X360_MUTE_LEDS`, which configures the speaker LED
through a codec coefficient and the microphone LED through GPIO.
[Amplifier fixups](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:6726) · [LED
chain](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:6966) |
| 2.4 | **Record:** The change is surgical. The exact SSID match bounds
the regression risk. The hardware question is whether another variant
sharing that SSID has different LED wiring. The author raised that
question during review. |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | **Record:** `git blame` identifies `8dbbd39d0605b` as the commit
that added the amplifier-only `8f07` entry. Ancestry checks place its
first mainline release at v7.1: it is absent from v7.0 and present in
v7.1-rc1. It is an ancestor of local `HEAD`. |
| 3.2 | **Record:** There is no `Fixes:` target. Inspection of the
blamed commit confirms its purpose was to add dual-amplifier support for
HP laptops, including Agusta G7KX. |
| 3.3 | **Record:** Recent local file history includes similar LED
corrections for the HP ENVY 17 and OmniBook X Flip. The relevant
prerequisite is `1c4f6202876a7`, which introduced the combined fixup for
another HP OmniBook and records hardware testing on that model. It is an
ancestor of local `HEAD`. |
| 3.4 | **Record:** The path-limited author search found this submission
in upstream HDA history and no earlier matching local HDA commit by
Andrea Di Pietro. The author supplied firsthand hardware evidence.
`MAINTAINERS` lists Takashi Iwai and Jaroslav Kysela for sound.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:25610) |
| 3.5 | **Record:** The combined fixup and both LED callbacks already
exist locally. The candidate is standalone for the LED defect. The
separate amplifier-property change found during research is addressed
below. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record |
|---|---|
| 4.1 | **Record:** `b4 dig` matched the exact patch ID and found one
revision, v1, submitted November 21, 2026. The author connected the
retail model to “Agusta” using DMI and the amplifier firmware path. On
November 22, Iwai agreed that Agusta was the platform codename and
accepted the change. The two-message thread contains no objection,
revision request, or stable nomination. [Original submission](https://pa
tch.msgid.link/20261121174326.16369-1-andreadipietro084@gmail.com) ·
[Maintainer reply](https://lore.kernel.org/linux-sound/878q2l6zz3.wl-
tiwai@suse.de/) |
| 4.2 | **Record:** `b4 dig -w` and the message headers identify Iwai
and Kysela as direct recipients, with `linux-sound@vger.kernel.org`
copied. Iwai replied. |
| 4.3 | **Record:** The author reports that the replacement exposes and
drives both `hda::mute` and `hda::micmute` on their own `8F07` machine.
That verifies one affected machine. I found no independent LED test on
this SSID. |
| 4.4 | **Record:** The LED patch was a single submission. A separate
commit, `85ef6509bfc1e`, supplies CS35L41 properties for a reported
silent right speaker on the same SSID. Those property entries are absent
locally. The LED callbacks operate on the Realtek codec, and the fixup
dispatcher follows the LED chain independently of amplifier probe
success. The speaker defect therefore does not block this LED backport.
[Amplifier report](https://bugzilla.kernel.org/show_bug.cgi?id=222124) ·
[Fixup dispatcher](/home/sasha/linux-
cve/sound/hda/common/auto_parser.c:784) |
| 4.5 | **Record:** Searches of the stable list by model and subsystem
ID found no relevant stable-specific discussion, nomination, or
objection. |

### Phase 5 — Code semantics and reachability

| Step | Record |
|---|---|
| 5.1 | **Record:** No functions are added or modified. The affected
object is the quirk table consumed by `alc269_probe()`. |
| 5.2 | **Record:** The HDA driver binds the codec and invokes its
`.probe` callback. `alc269_probe()` passes `alc269_fixup_tbl` to
`snd_hda_pick_fixup()` during device initialization. [HDA
binding](/home/sasha/linux-cve/sound/hda/common/bind.c:124) · [Table
lookup](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9458) |
| 5.3 | **Record:** `cs35l41_fixup_i2c_two()` requests two I²C amplifier
components. The chained speaker callback programs coefficient `0x0b`,
bits 2–3. The microphone callback selects GPIO mask `0x04`. The generic
HDA helpers register the two LED class devices. [Speaker
callback](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:1629)
· [Microphone callback](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:1446) · [LED
registration](/home/sasha/linux-cve/sound/hda/codecs/generic.c:3903) |
| 5.4 | **Record:** Quirk selection happens at probe. During use, a
successful userspace ALSA mixer write that changes a mute control
produces a value notification. The ALSA LED layer updates the
corresponding trigger. A user with mixer write access can exercise this
path. [Mixer write](/home/sasha/linux-cve/sound/core/control.c:1394) ·
[LED notification](/home/sasha/linux-cve/sound/core/control_led.c:216) |
| 5.5 | **Record:** Five other HP SSIDs in the local table already
select the same combined fixup: `8a2e`, `8a31`, `8be8`, `8d9c`, and
`8d9f`. |

### Phase 6 — Local applicability

| Step | Record |
|---|---|
| 6.1 | **Record:** `git describe HEAD` returned `v7.3.6` at
`1a0388846138e`. The target file matches `HEAD`, and line 7926 contains
the original amplifier-only entry. [Local source](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:7926) |
| 6.2 | **Record:** The upstream commit’s standard diff passes `git
apply --check --verbose` with a 222-line offset. The supplied 20-line-
context rendering fails with strict context because neighboring entries
differ. It passes with `-C3`, retaining ten matching lines on each side.
No source adjustment is needed. |
| 6.3 | **Record:** A path-limited history search for the SSID found the
original introduction. The live table still selects the old fixup, and
the related local HP LED changes target other SSIDs. |

### Phase 7 — Subsystem context

| Step | Record |
|---|---|
| 7.1 | **Record:** ALSA HDA, Realtek ALC269-family codec driver.
**PERIPHERAL** for this decision because the changed entry is specific
to one hardware identifier. |
| 7.2 | **Record:** The subsystem is active. The latest 20 local
Realtek-driver commits include laptop LED, speaker, and microphone
corrections, with multiple fixes dated November 10–23, 2026. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | **Record:** The affected population is users of the matching HP
laptop with the ALC269-family driver enabled. Its Kconfig selects the
Realtek library and generic HDA LED support. [Driver
configuration](/home/sasha/linux-
cve/sound/hda/codecs/realtek/Kconfig:45) |
| 8.2 | **Record:** The omission takes effect at normal codec probe and
becomes visible during ordinary speaker or microphone mute changes.
There is no timing or error-recovery condition. |
| 8.3 | **Record:** **LOW** system severity, with a concrete functional
consequence: users lose the hardware indication of speaker and
microphone mute state. The documented LED defect concerns visual
feedback. |
| 8.4 | **Record:** The benefit is direct for affected owners, and
regression risk is low. One exact-match entry gains already-used LED
handling while retaining its amplifier setup. Testing of other possible
variants sharing the SSID remains unverified. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the author’s exact-model
hardware result, the verified local defect, an existing fixup with five
local users, maintainer acceptance, and a successful apply check. The
limits are the narrow hardware population, the lack of independent
testing across possible SSID variants, and the absence of a local
hardware rerun.

**9.2 Record:** The checked-out stable rules explicitly include hardware
quirks among eligible user-visible fixes. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — both fixup chains were
traced, and the author verified both LEDs on the exact model. |
| Fixes a real user bug | **PASS** — the existing entry omits control of
two physical indicators. |
| Important enough for stable | **PASS** — a verified hardware quirk
affecting routine mute-state feedback qualifies under the local rules. |
| Small and contained | **PASS** — one table entry, `+1/−1`, in one
driver. |
| No new feature or API | **PASS** — reuses the existing fixup, ALSA
triggers, and LED interfaces. |
| Applies to this tree | **PASS** — the standard upstream diff passes
the local apply check. |

**9.3 Record:** The applicable exception is a hardware-specific audio
codec quirk for an existing ID and driver.

**9.4 Record:** Backport the one-line quirk correction to v7.3.6.

### Verification

- **Phase 1.** Located the commit with a date- and path-limited subject
  search on `origin/master`. Read its full message and trailers with
  `git show` and verified upstream ancestry.
- **Phase 2.** Checked the diff, `--numstat`, and `git diff --check`.
  Read the old and new fixup descriptors and the exact-match
  `SND_PCI_QUIRK` macro.
- **Phase 3.** Blamed the SSID entry and combined descriptor, inspected
  both originating commits, checked release and `HEAD` ancestry with
  `git merge-base --is-ancestor`, and searched path-limited file and
  author history. Cross-checked the maintainers against `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both
  archived messages. Direct web access to lore failed, so stable-list
  and related-patch searches used `lei`. Bugzilla’s HTML was access-
  controlled, but its REST record and comments confirmed the separate
  speaker report. Inspection of `85ef6509bfc1e` and its later boost-
  value correction showed that both concern amplifier properties.
- **Phase 5.** Semcode was unavailable. Traced binding, SSID selection,
  fixup dispatch, the two LED callbacks, mixer writes, and LED
  notifications in the local source. Enumerated all other uses of the
  combined fixup in the quirk table.
- **Phase 6.** Checked `git describe HEAD`, the Makefile version,
  target-file equality with `HEAD`, SSID history, and standard and
  extended-context patch application. All apply checks were read-only.
- **Phase 7.** Read the driver Kconfig and Makefile and the latest 20
  path-limited Realtek subsystem commits.
- **Phase 8.** Cross-checked trigger, affected hardware, and severity
  against the author’s report and the local probe and mixer paths. The
  hardware result is the author’s; I did not build or run the patch
  locally. Other variants sharing this SSID remain unverified.
- **Phase 9.** Compared the verified scope, user impact, test evidence,
  and apply result with the checked-out stable rules.

**YES**

 sound/hda/codecs/realtek/alc269.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 3d2238bf83f4e..3e66dbf960a64 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8138,7 +8138,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8ee4, "HP Bantie A6U", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
 	SND_PCI_QUIRK(0x103c, 0x8ee5, "HP Bantie A6U", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
 	SND_PCI_QUIRK(0x103c, 0x8ee7, "HP Abe A6U", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
-	SND_PCI_QUIRK(0x103c, 0x8f07, "HP Agusta G7KX", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8f07, "HP OmniBook 7 Laptop 14-hg0xxx", ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8f0c, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f0e, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f2d, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0

