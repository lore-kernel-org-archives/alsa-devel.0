Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5018060894EB
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=LvUiINlN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwHQKoXS
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id AFA266034E;
	Mon, 21 Dec 2026 18:25:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz AFA266034E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873929;
	bh=dobIAUHMfoRTaUjWpeGo3ohFqRUiALTTnyB/4W2rMow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=LvUiINlNRSZIRSqo+SkDEKKp61CMJ96fAHbTltA279DgErzaD2Ri+NJ6o3vJng9L3
	 9IGsOCVGxh5pWwhjXJGM6yfa7DBcQcEvuz7OOmbPJyfqCXLnXWvukZoctGT29NGi/N
	 IT0U2rGOqwNmVb82NrCSU47kbGHXg91ANOYemXUc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A850CF89633; Mon, 21 Dec 2026 18:22:16 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C6D51F8963E;
	Mon, 21 Dec 2026 18:22:15 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5C95DF8961D; Mon, 21 Dec 2026 18:22:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873727;
	b=gYU3kSOARhqL/IK9lJvtwakDEh4PFAovg7iNYtm7jYz8CSs2Ee6If5KasD/o0ZBGQgM2
	 fChrB1oI3wifjQpUBK+sllYWgmkWaJyu7pWDZiZCp3VUArzp8+WVycuAOAzyNk7ey+YcZ
	 7yEUHpDdtAtTgIjTJfL2yAsU1iWnjQuAJKrJifwx693XYpk762HnoY1GAlkgnhr1YtjjT
	 h0ndHWFbYcnue/BORJoulG/SdxO+eFWdSYxfz7hq6GzLAncmr+KSePsjRWCKiEprvEUe6
	 w7kqw31S84xBOPq9fv/2LW4aU/9PGRtNbDbx2/1UORxAERH5cbsMd0FWC4WI+zYujpw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873727;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dobIAUHMfoRTaUjWpeGo3ohFqRUiALTTnyB/4W2rMow=;
	b=J723rwIwmV4YmapzzWcXlH3omLjQQLQacb1qSYyChPY/3eCyq+nlI42ZARSUxYWOaEdt
	 dvj7YY5H3apCvN1+u6zYhoBIEDxsr22G0tegxrdV6qeFf5E/F0bjMPLBsCLZcekz7h5oJ
	 UAg+lltkQLxJgDZkQDm5W9Cn/PwpKBjZmBtH/gxJ81cMwLcjT1v5ijGparlbykR+U9mJr
	 xRH8MCLmWyHOBnrn0g4pNJrMLg0VhzGNAMRD+/4qMWn6f+Ll7mQuDkbXXMAarbKKNR6Ax
	 LnICrRTwyDVioY73rT2dyyqGnH48Qb3OCMnkNANytNG8MzPl4VWRLqh1F2V1Du8tZ2Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dwHQKoXS;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 14194F8076F
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:22:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 14194F8076F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dwHQKoXS
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D1506234E;
	Mon, 21 Dec 2026 17:22:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6EE1F000D9;
	Mon, 21 Dec 2026 17:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873724;
	bh=TkaEqCEl49eCKN+NtNU6Cf2vs3cKfCfRfGRa9a8WmZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dwHQKoXS4qUqtHbCdHpbUAX2sa05gsjK0vQCsLdKFpZWtISFLuUqNNJ5woXDKBQYA
	 DDia0R2Zv9WRp0gq7Jg9OUYfKLD1VRgZsgfKtCdJJxC/Moi1MY0iej0hgwAtOM4ijV
	 2cPfO7PiD9NP8IuCy+By12Ry5JII/jJZ+92ame7aq5Q/qtBex0Kt1oXsftDiBpKlyP
	 GreEr+gyWuO0Os9T71b/X5nf3ICGzC3ikAVnL9af8gw8Bw1owz9xE4IioNCDchUv6A
	 eHXIfflUwC2Lkqz79Q6hNV+j9LaVUWMPN6W0DOrN5Ec4PVNm9PIB0raHDsWpi0Mht6
	 2sHnxj1bJuVtQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Felipe Pesce <coding@fpesce.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ALSA: hda/cirrus: Control SPDIF out pin on
 MacBookPro 11,1
Date: Mon, 21 Dec 2026 11:53:22 -0500
Message-ID: <20261221171316.1184659-287-sashal@kernel.org>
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
Message-ID-Hash: 4UKDVDTVQ7QJ6Z3OKSJYSCIMAW7KBP4H
X-Message-ID-Hash: 4UKDVDTVQ7QJ6Z3OKSJYSCIMAW7KBP4H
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4UKDVDTVQ7QJ6Z3OKSJYSCIMAW7KBP4H/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Felipe Pesce <coding@fpesce.com>

[ Upstream commit 94d2c57e3997b94fd3fc9a755fdc6b914c1f2cae ]

The MacBookPro 11,1 (CS4208, codec SSID 0x106b5d00) has the same
combo headphone / mini-TOSLINK jack as the MacBookPro 11,2, but is
missing from cs4208_mac_fixup_tbl, so it only gets the default GPIO0
fixup. As a result the "IEC958 Playback Switch" does not touch the
SPDIF pin (0x21), whose pin control stays at PIN_OUT, and the red
optical light in the jack turns on whenever the codec is powered up,
even with no optical cable plugged in.

Apply the CS4208_MBP11 fixup to this model as well. Tested with
model=mbp11 on a MacBookPro11,1: turning off the IEC958 switch now
clears the pin control and the light stays off across runtime
suspend/resume, while analog headphone, speaker and mic are
unaffected.

Signed-off-by: Felipe Pesce <coding@fpesce.com>
Link: https://patch.msgid.link/20261126-macbookpro11-1-spdif-v1-1-8316370457f8@fpesce.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a one-line hardware quirk for the MacBookPro 11,1 CS4208 codec.
The 7.3.6 tree already has the SPDIF pin-control fixup and simply never
matches this machine, so the optical jack stays forced on.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ALSA hda/cirrus] [Control] [Add the existing
CS4208 MacBookPro 11 SPDIF fixup for MacBookPro 11,1, codec SSID
0x106b5d00.]

**Step 1.2:** Record:
- Author: Felipe Pesce <coding@fpesce.com>
- Signed-off-by: Felipe Pesce; Takashi Iwai <tiwai@suse.de> (HDA
  maintainer, applied the patch)
- Link: https://patch.msgid.link/20261126-macbookpro11-1-spdif-v1-1-
  8316370457f8@fpesce.com
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
  stable tag. Absence of those tags is expected for this review.
- The lore copy of the submission (below the `---` cut) says the SSID
  was read from `/sys/class/sound/hwC1D0/subsystem_id` on a
  MacBookPro11,1 running Debian 6.12. That note is not in the committed
  message.

**Step 1.3:** Record: MacBookPro 11,1 has the same combo headphone /
mini-TOSLINK jack as MacBookPro 11,2 but is missing from
`cs4208_mac_fixup_tbl`, so it only gets the default GPIO0 fixup. Pin
0x21 stays at `PIN_OUT`. The IEC958 Playback Switch does not touch that
pin, and the red optical light turns on whenever the codec is powered,
with no optical cable plugged in. The author tested `model=mbp11` on a
MacBookPro11,1: the switch clears the pin, the light stays off across
runtime suspend/resume, and analog headphone, speaker, and mic still
work. No kernel version range is claimed in the committed text.

**Step 1.4:** Record: This is a direct bug fix, not a hidden cleanup. It
assigns an existing fixup to a model the table skipped.

## Phase 2: Diff analysis

**Step 2.1:** Record: `sound/hda/codecs/cirrus/cs420x.c`, +1/−0. One new
`SND_PCI_QUIRK` line in `cs4208_mac_fixup_tbl`. No function body
changes. Single-file, surgical.

**Step 2.2:** Record: Before, Apple CS4208 codecs whose codec SSID is
0x106b5d00 miss every entry in `cs4208_mac_fixup_tbl`.
`cs4208_fixup_mac()` then falls through to `CS4208_GPIO0`. After, that
SSID selects `CS4208_MBP11`, which runs `cs4208_fixup_spdif_switch()`
and then chains to the same `CS4208_GPIO0` fixup. The new path is codec
probe / control build on that one machine.

**Step 2.3:** Record: [Hardware quirk] `CS4208_MBP11` replaces the
IEC958 Playback Switch put callback with `cs4208_spdif_sw_put()`, which
sets digital-out pin 0 (`spec->gen.autocfg.dig_out_pins[0]`, pin 0x21 on
this codec) to `PIN_OUT` or 0. Without the hook the pin control stays
`PIN_OUT`, so the optical transmitter stays enabled. The same hook has
been used for MacBookPro 11,2 since 2013 (`0c52db8cca7b0`, "ALSA: hda -
Control SPDIF out pin on MacBookPro 11,2").

**Step 2.4:** Record: The change is obviously correct.
`SND_PCI_QUIRK(0x106b, 0x5d00, ...)` matches subvendor/subdevice with
mask `0xffff` (`include/sound/core.h`). It is consulted only from
`cs4208_fixup_mac()` after the Apple vendor match. Other machines keep
their current entries. `CS4208_MBP11` chains to `CS4208_GPIO0`, which is
the fallback this model already uses, so GPIO EAPD setup does not
change. `cs4208_fixup_spdif_switch()` returns without touching the mixer
if there is no digital-out pin or no IEC958 control. Regression risk is
low and confined to this SSID.

## Phase 3: Git history

**Step 3.1:** Record: The SPDIF switch hook and the MacBookPro 11,2
entry were introduced by `0c52db8cca7b0` (Takashi Iwai, 2013-11-11) in
`sound/pci/hda/patch_cirrus.c`. That behavior is in this tree. The
missing 11,1 row is the original gap, not a recent regression.

**Step 3.2:** Record: No Fixes: tag. Not applicable. The mechanism being
reused is the 2013 MacBookPro 11,2 fix, which cites bugzilla 64401 for
that model.

**Step 3.3:** Record: Recent commits on this file are other machine
quirks (MacBookAir 7,2, iMac 16,1, MacPro 6,1), a GPIO helper cleanup,
and the cs420x/cs421x split. None of them add 0x5d00. This patch is
standalone, not "patch X/Y". `git log v7.3.6..HEAD --
sound/hda/codecs/cirrus/cs420x.c` shows this change as the only delta to
the file since Linux 7.3.6.

**Step 3.4:** Record: Felipe Pesce has this one ALSA change. Takashi
Iwai, the HDA maintainer, committed the upstream patch the day after it
was posted.

**Step 3.5:** Record: No prerequisite commit.
`v7.3.6:sound/hda/codecs/cirrus/cs420x.c` already contains
`CS4208_MBP11`, `cs4208_fixup_spdif_switch()`, `cs4208_spdif_sw_put()`,
and `cs4208_mac_fixup_tbl`. The new line inserts directly above the
existing 0x5e00 MacBookPro 11,2 entry. It applies standalone.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -c 94d2c57e3997` matched a single
revision: https://patch.msgid.link/20261126-macbookpro11-1-spdif-v1-1-
8316370457f8@fpesce.com (2026-11-26, v1 only). Takashi Iwai replied on
2026-11-27: "Applied now. Thanks." (https://lore.kernel.org/linux-
sound/87cxrqmb5z.wl-tiwai@suse.de/). No NAK, no requested changes, no
stable nomination in the thread.

**Step 4.2:** Record: Recipients were Takashi Iwai, Jaroslav Kysela,
linux-sound, and linux-kernel. The HDA maintainer applied it.

**Step 4.3:** Record: There is no separate bugzilla or syzbot report for
11,1. The report is the patch itself, with a hardware test on a
MacBookPro11,1. Severity is a stuck SPDIF pin and a red optical LED that
turns on with the codec, including across runtime suspend/resume until
the switch is hooked.

**Step 4.4:** Record: One patch, not a series. No dependent patches.

**Step 4.5:** Record: A stable-lore search for this 11,1 patch returned
no thread. The same class of fix was backported before: "ALSA: hda -
Apply SPDIF pin ctl to MacBookPro 12,1" was added to the 3.14, 4.1, and
4.2 stable trees in 2015. That is the same `CS4208_MBP11` table entry
for another model that had been left out.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: No function is modified. The data change is
`cs4208_mac_fixup_tbl`. The behavior it selects is `cs4208_fixup_mac()`
→ `cs4208_fixup_spdif_switch()` → `cs4208_spdif_sw_put()`, chained to
`cs4208_fixup_gpio0()`.

**Step 5.2:** Record: `cs4208_probe()` calls `snd_hda_pick_fixup()` with
`cs4208_fixup_tbl`. Apple vendor 0x106b selects `CS4208_MAC_AUTO`, whose
function is `cs4208_fixup_mac()`, which matches `cs4208_mac_fixup_tbl`.
`cs4208_probe()` is called from `cs_codec_probe()` when the vendor nid
is `CS4208_VENDOR_NID` (codec id 0x10134208). The driver is bound with
`module_hda_codec_driver()`. This runs at HDA codec probe, which is the
normal path when this laptop's audio device is present.

**Step 5.3:** Record: The selected put callback calls
`snd_hda_set_pin_ctl_cache()` on the first digital-out pin, then the
original IEC958 put. The build-time hook uses
`snd_hda_find_mixer_ctl(codec, "IEC958 Playback Switch")` and bails out
if the control or the pin is missing.

**Step 5.4:** Record: Reachable when a CS4208 with codec SSID
0x106b:0x5d00 is probed, and again when userspace toggles IEC958
Playback Switch. Not a universal syscall path. It is the normal audio
path on that laptop.

**Step 5.5:** Record: The same `CS4208_MBP11` value is already used for
MacBookPro 11,2 (0x5e00), MacBookPro 12,1 (0x7b00), and iMac 16,1
(0x7f00). This adds the missing sibling. No second copy of this SSID
exists elsewhere under `sound/`.

## Phase 6: This tree

**Step 6.1:** Record: This checkout is Linux 7.3.6 (`Makefile`
VERSION/PATCHLEVEL/SUBLEVEL; `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`). In
`v7.3.6:sound/hda/codecs/cirrus/cs420x.c`, `cs4208_mac_fixup_tbl` has
MacBookPro 11,2 and does not have 0x5d00. `git grep 0x5d00 v7.3.6 --
sound/hda/codecs/cirrus/cs420x.c` finds nothing. The bug is present. The
fixup it depends on has been in-tree since 2013. Upstream `94d2c57e3997`
is not an ancestor of `v7.3.6` or of `HEAD`.

**Step 6.2:** Record: Clean apply. The 7.3.6 table has the same
surrounding entries (0x5e00 immediately below the insertion point). One
line, no context drift in the functions the entry calls.

**Step 6.3:** Record: No other fix for SSID 0x106b5d00 is in v7.3.6. The
file's only change after the 7.3.6 tag is this quirk line.

## Phase 7: Subsystem context

**Step 7.1:** Record: [ALSA HDA, Cirrus CS420x codec driver] [PERIPHERAL
to IMPORTANT]. It is a specific codec driver, but it is the built-in
audio device on these Macs, and stable has historically taken this exact
quirk class.

**Step 7.2:** Record: The Cirrus HDA directory is still receiving
machine-specific fixes (jack detect, Mac quirks). The CS4208 Mac table
is mature; the 11,1 gap has sat next to the 11,2 entry since the fixup
was added.

## Phase 8: Impact and risk

**Step 8.1:** Record: Platform-specific. Users of MacBookPro 11,1 with
the CS4208 codec SSID 0x106b5d00. Every other machine's quirk id is
unchanged.

**Step 8.2:** Record: Triggers whenever that codec is powered up
(optical transmitter left enabled) and whenever the user toggles IEC958
Playback Switch (control has no effect on pin 0x21). Ordinary laptop
use, not a race and not limited to an error path. An unprivileged user
with access to the sound device can toggle the control; they cannot
currently turn the pin off.

**Step 8.3:** Record: Failure mode is wrong audio-jack behavior: SPDIF
pin stuck at `PIN_OUT`, red optical light on with no cable, IEC958
switch ineffective, including across runtime suspend/resume. Not a
panic, data corruption, or privilege escalation. Severity is MEDIUM as a
functional hardware bug. Local `Documentation/process/stable-kernel-
rules.rst` lists a hardware quirk alongside oops, hang, corruption, and
security issues as a stable-worthy bug.

**Step 8.4:** Record: Benefit is real for owners of this machine and
matches prior stable backports of the same fixup. Risk is very low: one
table line, existing callback, same GPIO chain the machine already uses,
maintainer-applied, tested on the hardware. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real, hardware-tested jack bug; one line; reuses a
fixup that has been in stable trees for the sibling models; HDA
maintainer applied v1 with no comments; 7.3.6 has the infrastructure and
lacks the SSID; historical stable backports of "apply SPDIF pin ctl" to
another Mac. Against: narrow user population, no crash or security
impact, no separate multi-user bug tracker entry. Unresolved: no second
independent source in-tree for the 0x106b5d00 ↔ MacBookPro11,1 mapping
beyond the author's sysfs/DMI reading and on-device test. That report is
specific and was enough for the maintainer to apply it.

**Step 9.2:**
1. Obviously correct and tested? PASS. One existing quirk id; author
   tested on the laptop; Takashi Iwai applied it.
2. Fixes a real bug that affects users? PASS. SPDIF pin and optical LED
   are wrong on this model.
3. Important issue? PASS as a hardware quirk (the stable rules name that
   category explicitly). Severity of the symptom itself is MEDIUM, not a
   crash.
4. Small and contained? PASS. +1 line in one table.
5. No new features or APIs? PASS. No new control, model name, or ioctl.
   It selects an existing fixup.
6. Can apply to this tree? PASS. v7.3.6 has `cs4208_mac_fixup_tbl` and
   `CS4208_MBP11` and does not have 0x5d00.

**Step 9.3:** Record: Audio codec hardware quirk. Same category as the
existing `SND_PCI_QUIRK` rows in this table.

**Step 9.4:** The MacBookPro 11,1 gap is still in this 7.3.6 tree, the
fix is the same one-line table entry stable has taken for the other
CS4208 Macs, and it does not depend on anything this tree lacks.

Verification:
- [Phase 1] Parsed the commit body: missing `cs4208_mac_fixup_tbl`
  entry, pin 0x21 stuck at `PIN_OUT`, red optical light, IEC958 switch
  ineffective; tested with `model=mbp11`.
- [Phase 1] Tags: SOB Felipe Pesce and Takashi Iwai; Link to msgid
  `20261126-macbookpro11-1-spdif-v1-1-8316370457f8@fpesce.com`. No
  Fixes/Reported-by/Cc stable.
- [Phase 2] Diff is one added `SND_PCI_QUIRK(0x106b, 0x5d00, "MacBookPro
  11,1", CS4208_MBP11)` in `cs4208_mac_fixup_tbl`.
- [Phase 2] Read `cs4208_fixup_mac()`, `cs4208_fixups[CS4208_MBP11]`,
  `cs4208_fixup_spdif_switch()`, and `cs4208_spdif_sw_put()` in
  `sound/hda/codecs/cirrus/cs420x.c`. MBP11 chains to GPIO0 and hooks
  the IEC958 put to `snd_hda_set_pin_ctl_cache()`.
- [Phase 2] `SND_PCI_QUIRK` in `include/sound/core.h` matches
  subvendor/subdevice with mask `0xffff`.
- [Phase 3] `0c52db8cca7b0` (2013-11-11) introduced the SPDIF pin
  control for MacBookPro 11,2 and cites bugzilla 64401.
- [Phase 3] `git log v7.3.6..HEAD -- sound/hda/codecs/cirrus/cs420x.c`
  lists only this quirk change.
- [Phase 3] `git log --author='Felipe Pesce' -- sound/hda` shows only
  this commit.
- [Phase 4] `b4 dig -c 94d2c57e3997` found v1 only at the msgid above.
  `b4 dig -a` shows no v2. `b4 dig -w` lists Iwai, Kysela, linux-sound,
  linux-kernel.
- [Phase 4] Fetched Takashi's reply: "Applied now. Thanks." No NAK.
- [Phase 4] Lore patch trailer: SSID read on a MacBookPro11,1 on Debian
  6.12.
- [Phase 4] Stable lore search found the 2015 stable picks of the
  MacBookPro 12,1 SPDIF pin-control quirk, not a thread for this 11,1
  patch.
- [Phase 5] `cs_codec_probe()` calls `cs4208_probe()` for CS4208; probe
  picks `cs4208_fixup_tbl`; Apple ids go through `cs4208_fixup_mac()`
  into `cs4208_mac_fixup_tbl`.
- [Phase 5] `git grep` under `sound/` found 0x5d00 for this codec only
  on the new quirk line.
- [Phase 6] `Makefile` is 7.3.6. `git describe HEAD` is
  `v7.3.6-9106-gd1461b6bd0c5b`. `git show
  v7.3.6:sound/hda/codecs/cirrus/cs420x.c` has `CS4208_MBP11` and the
  0x5e00 row and no 0x5d00 row. `git merge-base --is-ancestor
  94d2c57e3997 v7.3.6` is false.
- [Phase 7] `git log --oneline -15 -- sound/hda/codecs/cirrus/` shows
  ongoing machine-quirk work in this driver.
- [Phase 8] Failure mode taken from the commit message and from
  `cs4208_spdif_sw_put()`: pin control stuck at `PIN_OUT`. Not a crash
  path.
- UNVERIFIED: Did not open bugzilla 64401; only the 2013 commit
  message's citation was checked. Did not independently confirm Apple's
  SSID assignment outside the author's on-device report.

**YES**

 sound/hda/codecs/cirrus/cs420x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/cs420x.c
index 85c2ecf46d383..160c4e10714e8 100644
--- a/sound/hda/codecs/cirrus/cs420x.c
+++ b/sound/hda/codecs/cirrus/cs420x.c
@@ -576,6 +576,7 @@ static const struct hda_quirk cs4208_fixup_tbl[] = {
 
 /* codec SSID matching */
 static const struct hda_quirk cs4208_mac_fixup_tbl[] = {
+	SND_PCI_QUIRK(0x106b, 0x5d00, "MacBookPro 11,1", CS4208_MBP11),
 	SND_PCI_QUIRK(0x106b, 0x5e00, "MacBookPro 11,2", CS4208_MBP11),
 	SND_PCI_QUIRK(0x106b, 0x6c00, "MacMini 7,1", CS4208_MACMINI),
 	SND_PCI_QUIRK(0x106b, 0x7100, "MacBookAir 6,1", CS4208_MBA6),
-- 
2.53.0

