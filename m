Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4A660C9C68
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=MtukLodT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6WZkR/w
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A95E76046A;
	Mon, 21 Dec 2026 18:43:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A95E76046A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875049;
	bh=5/lEKROG3A+gKrlvCYqp7b3gykPTtv1EMaIRV8UlYi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=MtukLodTPMYvW1pKlVd7JsI8/wAmG4wr6CWvegRe3I0VHWrTaLYn/rExUUK68+Ct2
	 poLq8n+akd4Uy7106aZhHiw7s5aQVsf3bpb9fpictltGUHXxZgwFczZ5TSINgCu5Iz
	 OvTP8sacmycR9TnBzNh8H4cK102scgUo3akX2n9w=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 40A79F899DC; Mon, 21 Dec 2026 18:35:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BA636F899DF;
	Mon, 21 Dec 2026 18:35:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2233FF80631; Mon, 21 Dec 2026 18:35:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874499;
	b=O/fIptiZQzEzFslHHYoR4GaBIJI5QJlcC+oKB2jOi/WG7RJNfHMlOynqHCp6CrJLfQAa
	 K35mPvX9RACzRUMn9gzfR8noCjQhWV2hV3BCXDTxXPTG6RyR/MxZrMZR+ws57ebt9XvWG
	 QS5M+wVLEDa94dz89w0c+GYVLDUdOkbfmbM/kU2KgMLFAxewo9exIWfgZWZxM9mCgMlVN
	 z1ruKSlbB9uUhnjwtjlQeAEnXJAlPolGK2b9YMi+ohjpwtilD9ULmJrQr4AFWw+WaWx3k
	 4MmHM0f3RCvt3wsCWDkZmOk7CFujXTghYI9BI/tIZqcsDX+7qFKGRP8fGU/05cr1mow==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874499;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5/lEKROG3A+gKrlvCYqp7b3gykPTtv1EMaIRV8UlYi4=;
	b=o1oMLuPk2M3mJ/dK8ulryavA05F+z/qM8W45blUvsjxdmK9y3AQHq0Aah88nqA0r/Frv
	 Ql5MJ13/PqI9rCrSpWYYtNmDCSRLngdS9L2JMm2LDWLYNXfduffOnOC5RviRrHotfqdv/
	 zaeCY99fgERtwGYfByHRK2Y5cXbsIgrDq/9JV6wm0oz25lZ2xcLLLe7QzmQoRIkK0rFEf
	 n/m8cSK6xMGMB7bS75UtG/nJ2szSTMmzgfHsITRTfyY9A9lKtaKx9ii0mcmbwZ4l7eb67
	 YTLlA9I9pDppHPNeJc399+wOsonZCSojpqvh1kZ8lsWNa+1X45FRQtMKXrOzUK2I0Og==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b="U6WZkR/w";
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 13655F80C6E
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:34:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 13655F80C6E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=U6WZkR/w
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D9FC62510;
	Mon, 21 Dec 2026 17:34:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4A211F000DD;
	Mon, 21 Dec 2026 17:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874496;
	bh=rfK3kyihjFnTNY890MImydN9ZqON9bzSGyV1Vzu40Os=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U6WZkR/w5/XIJ7HZzQQx8OBQx4HH/tk1TUd91Z21uCn1kgacQeUHGsdSpAHRUjeDq
	 0gCqO1G1/FgbEkaGppUycC1hCPBitm4mifCazf8QB8Y2n3xnmdh4VGIGd+HXF1aWu+
	 mpAB5zK3ZtAHzkuwP9YKDDpNmpmYEOaDO2Gi5PjHCw19q0zrI54nBiLaQCmjaf1iVH
	 sAuVNUDrdj1D9Xin4FWExwfZqXunO5v3rSkO18uotQ98GDBb5TnGSlnXiODuT4YAMH
	 DQM3QPETG05BwB1BdAkpIHJea03lPqvXhLFmnUth1+lxZLqDlYjYCgDO5degH7u0C1
	 yM2X8kwH6UI1w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Denis Yakovlev <mfthesun@vivaldi.net>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable bass speakers on HONOR
 MagicBook Pro 16 2024
Date: Mon, 21 Dec 2026 12:00:16 -0500
Message-ID: <20261221171316.1184659-701-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 7J3UX3O6UUE7ONNBTPFAE4IOI3VRNRPZ
X-Message-ID-Hash: 7J3UX3O6UUE7ONNBTPFAE4IOI3VRNRPZ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7J3UX3O6UUE7ONNBTPFAE4IOI3VRNRPZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Denis Yakovlev <mfthesun@vivaldi.net>

[ Upstream commit 1e3e378d63be4e5887f5753c00562dcbcebf00aa ]

The HONOR MagicBook Pro 16 2024 (DRA-XX, board M1020, ALC256, SSID
1ee7:204e) has two tweeters and four woofers. The BIOS only configures
the tweeter pin 0x1b; the woofer pin 0x14 is left at 0x411111f0, so the
woofers stay silent.

Pin 0x14 can only be connected to DAC 0x02, while the parser puts the
tweeters on DAC 0x03, which turns the second speaker pair into channels
3/4 that a stereo stream never reaches (and SOF on Meteor Lake only
exposes a 2-channel HDA analog PCM). Configure 0x14 as an internal
speaker and restrict 0x1b to DAC 0x02, so both speaker pairs play the
stereo stream with a shared volume control, as on Windows.

Tested on DRA-XX with SOF (sof-hda-generic-2ch.tplg): woofers and
tweeters play together, headphone auto-mute and the DMICs keep
working.

Assisted-by: LLM
Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
Link: https://patch.msgid.link/20260927210455.13938-1-mfthesun@vivaldi.net
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "ALSA: hda/realtek: Enable bass speakers on HONOR MagicBook Pro
16 2024" go to 7.3.y?

**Recommendation: YES for this tree (v7.3.6), taken together with its
upstream follow-up 5cc1749b5f154.** This is a hardware quirk: a new SSID
entry for one laptop (1ee7:204e) that makes its second speaker pair
work. Only that machine is affected, the commit was tested on real
hardware, and all four hunks apply here with minor enum-context fuzz.

## Phase 1: Commit message
- **1.1 Subject.** `ALSA: hda/realtek:`, verb "Enable". It turns on the
  second speaker pair on the HONOR DRA-XX (ALC256), which the BIOS
  leaves unconfigured.
  Record: [ALSA hda/realtek] [Enable] [quirk that turns on the silent
  woofer/tweeter pair]
- **1.2 Tags.**
  - Assisted-by: LLM
  - SoB by the author (Denis Yakovlev) and the maintainer (Takashi Iwai)
  - Link: to patch.msgid
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable.
  Record: author plus maintainer SoB only; no tags of note.
- **1.3 Body.** The BIOS leaves pin 0x14 at 0x411111f0 (unconnected), so
  one speaker pair is silent. The commit sets 0x14 to an internal
  speaker and restricts 0x1b to DAC 0x02. It was tested on DRA-XX with
  SOF.
  Record: [silent speaker pair on a specific laptop] [symptom: missing
  audio from 2 of 6 speakers] [no version info] [BIOS pin
  misconfiguration]
- **1.4 Hidden fix?** Not hidden. It is a plain hardware quirk.
  Record: hardware-quirk category.

## Phase 2: Diff
- **2.1 Inventory.** One file, +27 lines:
  - a new `alc256_fixup_honor_dra_xx_share_dac()`
  - two enum entries
  - two fixup table entries
  - one `SND_PCI_QUIRK` line

  Record: single-file, surgical, data-only plus a 5-line fixup function.
- **2.2 Code flow.** Before, SSID 1ee7:204e matched no quirk and the
  BIOS pin config was used as-is. After, pin 0x14 becomes 0x90170111
  and, at PRE_PROBE, the connection list of 0x1b is overridden to DAC
  0x02.
- **2.3 Category.** (h) hardware workaround: a pin-config table entry
  plus an SSID quirk entry.
- **2.4 Quality.**
  - The same pattern exists right next to it
    (`alc285_fixup_speaker2_to_dac1`, `alc294_fixup_bass_speaker_15`).
  - Regression risk is limited to this one SSID.
  - The later upstream follow-up 5cc1749b5f154 found the 0x1b DAC
    override unnecessary ("the override changes nothing", routing
    identical). It also says the speaker roles in the comment were
    swapped. So part of this commit is superfluous, but the follow-up
    does not describe it as harmful.

## Phase 3: Git history
- **3.1 Blame.** The neighbouring sibling quirk for HONOR MRB-XXX M1020
  (d9448dca42354) has been in the tree since v7.1-rc1. The code this
  commit hooks into already exists here.
- **3.2 Fixes: tag.** None to follow. Two later upstream commits carry
  `Fixes: 1e3e378d63be`, both in v7.4-rc1:
  - af53cdc10cdea "Enable headset mic on HONOR MagicBook Pro 16 2024"
  - 5cc1749b5f154 "Drop unneeded DAC override for HONOR MagicBook Pro 16
    2024"
- **3.3 File history.** 7.3.y is actively taking comparable realtek
  quirks, for example 33aae36d6e6f6 "Enable bass speakers on Alienware
  m17 R3" and 99ccb7bc18e87 "Fix speakers on ASUS ExpertBook PM3606CHA".
  This commit is standalone.
- **3.4 Author.** An end user and the hardware owner, who also wrote
  both follow-ups. The patch was applied by the subsystem maintainer.
- **3.5 Dependencies.** None. `snd_hda_override_conn_list()` exists in
  `include/sound/hda_codec.h:372`.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` found a single revision (v1) at
  https://patch.msgid.link/20260927210455.13938-1-mfthesun@vivaldi.net.
  Takashi replied "Applied to for-next branch now." There was no other
  review, no objections and no stable nomination.
  - The note below the cut says it was tested on the DRA-XX "applied to
    the Ubuntu 7.0.0-34 kernel sources". That is an older base than 7.3,
    so it is good evidence it works on older code.
- **4.2 Reviewers.** Only Takashi, the maintainer, who applied it.
- **4.3 Bug report.** There is no separate report; the author is the
  affected user.
- **4.4 Related patches.** The two follow-ups were each applied by
  Takashi with no further discussion. Under the follow-up's cut: "Not
  tested with the legacy HDA driver."
- **4.5 Stable list.** A lei search found no HONOR or DRA_XX specific
  threads on stable@.

## Phase 5: Semantics
- **5.1** New function `alc256_fixup_honor_dra_xx_share_dac()`.
- **5.2** Called only through the fixup chain at codec probe, and only
  when the PCI SSID is 1ee7:204e.
- **5.3** It calls only `snd_hda_override_conn_list()`.
- **5.4** Reached at driver probe on that one laptop model. It is not
  reachable on any other hardware.
- **5.5** The same DAC-override pattern is used in sibling fixups in
  this file.

## Phase 6: This tree
- **6.1** The tree is v7.3.6. `alc269.c` has the HONOR MRB quirk and the
  ALC256 infrastructure, and no existing entry for 0x204e.
- **6.2** A plain `git apply --check` fails on the enum hunk. The 7.3
  tree has an extra entry `ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED`
  next to the context line. With `-C1` all four hunks apply at the right
  spots. This is trivial context fuzz.
- **6.3** No related fix is present. 5cc1749b5f154 and af53cdc10cdea are
  absent here; both depend on this commit and both carry a Fixes: tag
  pointing at it.

## Phase 7: Subsystem
Sound / HDA realtek. The subsystem is IMPORTANT, but this change is
device-specific. The file is very active, with steady quirk additions in
7.3.y.

## Phase 8: Impact and risk
- **8.1 Who is affected:** owners of the HONOR MagicBook Pro 16 2024
  only.
- **8.2 Trigger:** every boot on that laptop.
- **8.3 Severity:** MEDIUM. Two of the six speakers are silent. Nothing
  crashes, but this is the kind of hardware enablement quirks exist for.
- **8.4 Benefit vs risk:** moderate benefit, near-zero risk (SSID-gated,
  data-only).

## Phase 9: Synthesis
**For backporting:**
- It is a hardware quirk, a category stable routinely takes.
- It is SSID-gated, with zero effect on other machines.
- It was tested on real hardware with a 7.0-based kernel.
- It was applied by the maintainer, and similar quirks are in 7.3.y
  already.

**Against:**
- The DAC-override half was later declared unneeded upstream
  (5cc1749b5f154).
- Takashi applied it via for-next rather than for-linus.

**Unresolved:** whether the override affects suspend/resume. The follow-
up only says that "without it they also keep working after
suspend/resume".

**Stable rules checklist:**
1. Obviously correct and tested: PASS (hardware test, standard pattern).
2. Real bug: PASS (silent speakers).
3. Important issue: PASS for the quirk exception (hardware enablement),
   not a crash.
4. Small and contained: PASS (+27 lines, one file).
5. No new features or APIs: PASS (quirk table entry).
6. Applies to this tree: PASS with trivial context fuzz.

**Exception category:** hardware quirk / workaround.

**Decision:** YES. It should travel with 5cc1749b5f154, which removes
the needless override and corrects the pin comment. af53cdc10cdea
(headset mic) is an optional extra. Both carry Fixes: tags pointing at
this commit and both sit in the same v7.4-rc1 window.

## Verification
- [Phase 1] Read the full upstream commit 1e3e378d63be: no Fixes:,
  Reported-by: or Tested-by: tags; Assisted-by: LLM.
- [Phase 2] Diff: +27 lines in `sound/hda/codecs/realtek/alc269.c`; one
  fixup func, two enums, two fixup entries, one SSID line.
- [Phase 3] `git describe` and Makefile: the local tree is v7.3.6.
- [Phase 3] `git merge-base --is-ancestor`: 1e3e378d63be, af53cdc10cdea
  and 5cc1749b5f154 are all in v7.4-rc1 and none is in this tree.
- [Phase 3] `git show 5cc1749b5f154`: it drops the DAC override as a no-
  op and fixes the comment, with `Fixes: 1e3e378d63be`.
- [Phase 3] `git show af53cdc10cdea`: it adds headset mic pin 0x19 and
  headset mode, with `Fixes: 1e3e378d63be`.
- [Phase 3] d9448dca42354 (sibling HONOR MRB quirk) dates from v7.1-rc1
  and is present here.
- [Phase 3] `git log -- alc269.c`: comparable quirks (33aae36d6e6f6,
  99ccb7bc18e87) are in this tree.
- [Phase 4] `b4 dig -a`: single v1 revision.
- [Phase 4] lei fetch of all three threads: the only replies are
  Takashi's "Applied to for-next".
- [Phase 4] Below-the-cut note: tested on Ubuntu 7.0.0-34 sources on
  DRA-XX hardware.
- [Phase 4] lei search of stable@: no HONOR or DRA_XX threads.
- [Phase 5] `snd_hda_override_conn_list` declared at
  `include/sound/hda_codec.h:372`.
- [Phase 6] `grep 0x204e`: no existing quirk in this tree.
- [Phase 6] `git apply --check`: the enum hunk fails at default context;
  with `-C1` all four hunks apply.
- UNVERIFIED: whether the 0x1b DAC override causes any suspend/resume
  difference. The follow-up's wording is ambiguous, which is one more
  reason to ship 5cc1749b5f154 alongside it.
- UNVERIFIED: behaviour with the legacy HDA driver as opposed to SOF;
  neither patch was tested that way.

**YES**

 sound/hda/codecs/realtek/alc269.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index e3e6f1ec3cd15..a0e0405d713d3 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2771,6 +2771,17 @@ static void alc294_fixup_bass_speaker_15(struct hda_codec *codec,
 	}
 }
 
+/* route Speaker (0x1b) to DAC 0x02, the only DAC reachable from Bass Speaker (0x14) */
+static void alc256_fixup_honor_dra_xx_share_dac(struct hda_codec *codec,
+						const struct hda_fixup *fix, int action)
+{
+	if (action == HDA_FIXUP_ACT_PRE_PROBE) {
+		static const hda_nid_t conn[] = { 0x02 };
+
+		snd_hda_override_conn_list(codec, 0x1b, ARRAY_SIZE(conn), conn);
+	}
+}
+
 /* Hook to update amp GPIO4 for automute */
 static void alc280_hp_gpio4_automute_hook(struct hda_codec *codec,
 					  struct hda_jack_callback *jack)
@@ -4482,6 +4493,8 @@ enum {
 	ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED,
 	ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED,
 	ALC256_FIXUP_HONOR_MRB_XXX_M1020_AUDIO,
+	ALC256_FIXUP_HONOR_DRA_XX_SPEAKERS,
+	ALC256_FIXUP_HONOR_DRA_XX_SHARE_DAC,
 	ALC245_FIXUP_HP_ENVY_X360_15_FH0XXX,
 	ALC287_FIXUP_ACER_MICMUTE_LED,
 	ALC274_FIXUP_HP_89E9_GPIO,
@@ -7266,6 +7279,19 @@ static const struct hda_fixup alc269_fixups[] = {
 			{ }
 		}
 	},
+	[ALC256_FIXUP_HONOR_DRA_XX_SPEAKERS] = {
+		.type = HDA_FIXUP_PINS,
+		.v.pins = (const struct hda_pintbl[]) {
+			{ 0x14, 0x90170111 }, /* bass speakers */
+			{ }
+		},
+		.chained = true,
+		.chain_id = ALC256_FIXUP_HONOR_DRA_XX_SHARE_DAC
+	},
+	[ALC256_FIXUP_HONOR_DRA_XX_SHARE_DAC] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc256_fixup_honor_dra_xx_share_dac,
+	},
 	[ALC245_FIXUP_HP_ENVY_X360_15_FH0XXX] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cs35l41_fixup_i2c_two,
@@ -8596,6 +8622,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1e50, 0x7007, "Positivo DN50E", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
 	SND_PCI_QUIRK(0x1e50, 0x7036, "Acer Gadget E10 ETBook", ALC233_FIXUP_WUJIE_SPEAKERS),
 	SND_PCI_QUIRK(0x1e50, 0x7038, "Positivo DN140", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
+	SND_PCI_QUIRK(0x1ee7, 0x204e, "HONOR DRA-XX M1020", ALC256_FIXUP_HONOR_DRA_XX_SPEAKERS),
 	SND_PCI_QUIRK(0x1ee7, 0x2078, "HONOR BRB-X M1010", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1ee7, 0x2081, "HONOR MRB-XXX M1020", ALC256_FIXUP_HONOR_MRB_XXX_M1020_AUDIO),
 	SND_PCI_QUIRK(0x1f4c, 0xb020, "Minisforum AI X1 Pro",
-- 
2.53.0

