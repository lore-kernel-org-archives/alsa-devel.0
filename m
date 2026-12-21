Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DD5606F9EA
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=fnEgc2S8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjJpd04J
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3384C60256;
	Mon, 21 Dec 2026 18:15:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3384C60256
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873331;
	bh=x98XCp1maM+ZDFRw7jseJ7nzY9qKZvlsNvwy4orxp7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=fnEgc2S8Uc2Tgw2UufuBGnoZoov0kj26vf9+P4ImTMyZ/fN+sybGGm1At0Skms4hM
	 VmTMWZh8CmAcrfUrMA/n1guV81kb7DlGKj12YPtNzowYIGKn5EeIzoj7rqZU3wIQHx
	 Cnku8UmafQ57Lv7Xef4k6TYT/Lm5VEFzL+fMLpvE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C8FF7F806C8; Mon, 21 Dec 2026 18:14:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5BD99F806BE;
	Mon, 21 Dec 2026 18:14:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 77C75F8064C; Mon, 21 Dec 2026 18:14:30 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873269;
	b=SORxTZvcsiBLdWlq3IgVWLcs/0Fj62wEEgZXU3T96br+pL7UQLa3lmMIwEXIbCvR+w7d
	 5+9h3v3tFYw06800U/o9qTkOBtzrKUgSPh1LDZ7CcpsYiK9roiOMTuqde83ShGNHOrnnR
	 I/Z7+Uf/6znraHdTn29QJK3+OYk6a0TA+n7jAjeyznFPSAA1ZijEvV9l+YJeIJzJv3QlY
	 gLxh0Vtiavuj4bO1bS++LY7IRkzyOEtjEzL5pEvp0j5utjXZZjX5dttJrs7ktgOboO3eO
	 YmJAD0KJIWuMMTsCfLAsF1HN8bbsjUwcY50yv/IoXNkfouIhdt1Ue7XGO289ZTaau5A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873269;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=x98XCp1maM+ZDFRw7jseJ7nzY9qKZvlsNvwy4orxp7A=;
	b=gNtuZhuctQBpoKGBAhkkb29Dv3U4SuFyB5IwYk5aUe61gfFfulZDrvkOc2L4EaJAAOsJ
	 nrX2JA2lIx7uouglXGBFeZhP6uQKXDqn0DmJLCp3+PCnXysl0iAae7eM3ibPeh1DDgrfR
	 eEM5N7AeKQ6cytuLDzlhd4TbYNTvZ298NNaxD9130d0LbrpiUOUql+Lctim/qdowY6/8z
	 e8UchPQuDhta0fPHR+0d6dzh19uQu1SFPhY0InVBVRp1y46Lm4fTzxta385nONes3nWqf
	 dsrQViCwPw8vt+NAis7FpTV3sFyDfqq8z4CMBYl0zQQub0lMcqxcteaC/m4lEFxOd4w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EjJpd04J;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B92FAF80649
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:14:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B92FAF80649
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EjJpd04J
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3226600BC;
	Mon, 21 Dec 2026 17:14:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8679A1F000E8;
	Mon, 21 Dec 2026 17:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873266;
	bh=xt3QLr3eJKHq4WjkutDgAziibMGq+1RvXBo2mjUoC7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EjJpd04JpyemveoM4FdJpdTe5Fr5WBYAHX2/bAt7FYFBnkr43p+sGRtsVeCnoBlSx
	 kmeL2YdrN/sRI0fw7Iily1JflhFQzQwr+695qEI2XaLdsNIElfdh27x022MWt7zTOz
	 55z1Gw7wJopxvRiRK6fBQqHh6g4S5u7hKVIjBeC81cwEqjTS/3pD1bv/jHUuDneAn1
	 uSPC3Zgml6YfnC2lXI101ngpUPnzosWkm6eDYi0d6QxKxnr3apbnw1zdXPoqq+k9NJ
	 DpFTUawIiE3Apc7w8UFJ9Evek8xjTKDqhaEl9G10eaqk9rlU56IJ2wKS1qPc0TsdNr
	 sJAYiZYgIAtTQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Gon=C3=A7alo=20Miranda?= <me@goncalom.dev>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/conexant: Add quirk for Acer Aspire
 Go 16 mic mute LED
Date: Mon, 21 Dec 2026 11:49:12 -0500
Message-ID: <20261221171316.1184659-37-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit
Message-ID-Hash: 2RJHQJ6KRDLBIWAG7WNJH7D5BTC3OGNY
X-Message-ID-Hash: 2RJHQJ6KRDLBIWAG7WNJH7D5BTC3OGNY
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2RJHQJ6KRDLBIWAG7WNJH7D5BTC3OGNY/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Gonçalo Miranda <me@goncalom.dev>

[ Upstream commit dbfd3fb74ce4adb7a87da975ba0250b8aa6c571e ]

The Acer Aspire Go 16 (AG16-71P) uses a Conexant SN6180 codec
(subsystem ID 0x1025:0x1937) with the microphone mute LED wired
to GPIO4. Add a quirk entry so the kernel drives the LED in sync
with the microphone mute state.

The fixup reuses the existing cxt_setup_mute_led() helper with
mask 0x10, matching the behavior verified on the hardware.

Signed-off-by: Gonçalo Miranda <me@goncalom.dev>
Link: https://patch.msgid.link/20261012110024.25310-1-me@goncalom.dev
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The commit should be backported to this tree (v7.3.6). It is a standard
hardware quirk: one subsystem-ID entry that reuses a helper the tree
already has, and it applies cleanly.

## Phase 1: Commit message
- **Step 1.1 Record:** subsystem `ALSA: hda/conexant`; verb "Add quirk";
  it makes the mic-mute LED on the Acer Aspire Go 16 (AG16-71P) follow
  the microphone mute state.
- **Step 1.2 Record:** Author SoB from Gonçalo Miranda; `Link:` to
  patch.msgid.link/20261012110024.25310-1-me@goncalom.dev; maintainer
  SoB from Takashi Iwai. There is no Reported-by, Tested-by, Fixes or
  Cc: stable. The author says the 0x10 mask was "verified on the
  hardware".
- **Step 1.3 Record:** The machine has an SN6180 codec, subsystem ID
  0x1025:0x1937, with the mic-mute LED wired to GPIO4. Without a quirk
  the driver never drives that GPIO, so the LED never shows the mute
  state.
- **Step 1.4 Record:** This is not a disguised fix. It is a plain
  hardware quirk, which is an explicit stable exception category.

## Phase 2: Diff analysis
- **Step 2.1 Record:** One file, +13/−0. It adds one enum value, one
  5-line fixup function, one `cxt_fixups[]` entry and one
  `SND_PCI_QUIRK` line. Scope: a single-file, surgical change.
- **Step 2.2 Record:** Before, 0x1025:0x1937 matched no quirk and the
  GPIO4 LED was never driven. After, at PRE_PROBE the fixup calls
  `cxt_setup_mute_led(codec, 0, 0x10)`. That registers only the mic-mute
  LED classdev and sets `gpio_mic_led_mask = 0x10`.
  `cxt_init_gpio_led()` (line 152) then configures the GPIO mask and
  direction.
- **Step 2.3 Record:** Category (h), hardware workaround: a quirk table
  entry.
- **Step 2.4 Record:** The fix is obviously correct. It copies the
  pattern of `cxt_fixup_mute_led_gpio` and
  `cxt_fixup_hp_zbook_mute_led`, and only this one SSID is affected.
  Regression risk is close to zero.

## Phase 3: Git history
- **Step 3.1 Record:** `cxt_setup_mute_led()` came from 56b26497bb4b7
  ("Add quirk for mute LED control on HP ZBook G5", v5.12-rc3), so the
  helper has been in place for a long time.
- **Step 3.2 Record:** There is no Fixes: tag. This is a new-hardware
  quirk, so no single commit introduced a bug.
- **Step 3.3 Record:** Upstream, the patch sits on top of b57f5571a3e88
  (Huawei MateBook 14 SN6140). That commit is not in this tree, but it
  only shows up in the 20-line display context of the diff above. The
  patch's real 3-line context does not depend on it. The patch is
  standalone, not part of a series.
- **Step 3.4 Record:** The author is a first-time contributor with no
  other `sound/` commits. The patch was applied by the subsystem
  maintainer.
- **Step 3.5 Record:** No prerequisites. `cxt_setup_mute_led`,
  `cxt5066_fixups` and the `cxt_fixups[]` infrastructure all exist
  locally.

## Phase 4: Mailing list
- **Step 4.1 Record:** `b4 dig -a` shows only v2, which is the applied
  version. v2 only moved the quirk line into correct PCI SSID sort
  order, as Takashi asked. Takashi replied "Applied to for-next branch
  now. Thanks." There were no objections and no NAKs.
- **Step 4.2 Record:** Recipients were linux-sound@vger.kernel.org,
  Takashi Iwai and Jaroslav Kysela (the maintainers).
- **Step 4.3 Record:** No external bug report. The author is the
  hardware owner.
- **Step 4.4 Record:** Single patch, no series.
- **Step 4.5 Record:** Could not check. `lei` timed out and lore's
  search returned 403.

## Phase 5: Code semantics
- **Step 5.1 Record:** Adds `cxt_fixup_acer_aspire_go_mute_led()`.
- **Step 5.2 Record:** It is called through `snd_hda_pick_fixup(...,
  cxt5066_fixups, cxt_fixups)` in the probe `default:` branch. The
  SN6180 codec (`HDA_CODEC_ID(0x14f120d1)`) reaches that branch,
  confirmed in the local file.
- **Step 5.3 Record:** It calls `snd_hda_gen_add_micmute_led_cdev()`
  with `cxt_gpio_micmute_update`, and that writes GPIO_DATA on NID 0x01.
- **Step 5.4 Record:** Reached only at codec probe on a machine with
  SSID 1025:1937.
- **Step 5.5 Record:** There are many sibling GPIO mute-LED quirks in
  the same table, all HP machines.

## Phase 6: Local tree
- **Step 6.1 Record:** The tree is v7.3.6. `sound/hda/codecs/conexant.c`
  exists with every symbol the patch uses. 1025:1937 is not already
  present.
- **Step 6.2 Record:** `git apply --check` succeeds; all four hunks
  apply, at offsets of −1, −62 and −66 lines.
- **Step 6.3 Record:** No conexant changes between v7.3 and v7.3.6. No
  existing quirk for this SSID.

## Phase 7: Subsystem
- **Step 7.1 Record:** HDA audio codec driver; PERIPHERAL, affecting
  only this laptop model.
- **Step 7.2 Record:** The file is active and gets regular quirk
  additions (for example 191fe151eb85f, and b84bc6835a6b9 /
  84f01b7c17d32 in mainline).

## Phase 8: Impact and risk
- **Step 8.1 Record:** Only owners of the Acer Aspire Go 16 (AG16-71P).
- **Step 8.2 Record:** Every boot on that machine. Unprivileged users
  cannot trigger anything harmful.
- **Step 8.3 Record:** Without the quirk, the mic-mute LED does not show
  mic mute status. That is a broken privacy indicator, not a crash.
  Severity is LOW to MEDIUM.
- **Step 8.4 Record:** Benefit is moderate, because the hardware works
  correctly for these users. Risk is very low: 13 lines, gated on a
  single SSID, using a helper with five years of history. The trade-off
  favours backporting.

## Phase 9: Synthesis
- **Step 9.1 Record:**
  - **For:** a standard hardware quirk; tested on the hardware; applied
    by the maintainer; trivial and self-contained; applies cleanly here.
  - **Against:** only LED behaviour is affected, and Takashi queued it
    for for-next rather than for-linus.
  - **Unresolved:** whether the stable list ever discussed it.
- **Step 9.2 Record:**
  1. Obviously correct and tested: PASS (copies the existing pattern;
     verified on the hardware).
  2. Fixes a real issue: PASS (the LED does not work on shipping
     hardware).
  3. Important issue: FAIL in the strict sense, since it is not a crash,
     security bug or corruption. The quirk exception covers this.
  4. Small and contained: PASS (+13 lines).
  5. No new features or APIs: PASS (a quirk entry only).
  6. Applies to the local tree: PASS.
- **Step 9.3 Record:** Exception category: hardware quirk for an
  existing driver.
- **Step 9.4 Record:** YES.

## Verification
- [Phase 1] Read the upstream commit dbfd3fb74ce4a and its tags: author
  and maintainer SoBs and a Link only.
- [Phase 2] Read `cxt_setup_mute_led()` and `cxt_init_gpio_led()` in the
  local file: a mic-mute-only setup works with `mute == 0`.
- [Phase 3] `git blame`: the helper is from 56b26497bb4b7 (v5.12-rc3).
  `git log v7.3..HEAD -- conexant.c` is empty. b57f5571a3e88 (MateBook
  14) is the upstream predecessor and is not in this tree.
- [Phase 4] `b4 dig -a`: only v2. `b4 dig -w`: the maintainers and
  linux-sound were recipients. Read the saved mbox: Takashi applied it
  to for-next with no objections.
- [Phase 5] Probe code: SN6180 (0x14f120d1) goes through `default:` to
  `cxt5066_fixups`.
- [Phase 6] `git describe`: v7.3.6. `git format-patch -1 dbfd3fb74ce4a |
  git apply --check`: all four hunks apply cleanly with offsets.
- **Unverified:** stable-list discussion (`lei` timed out, lore search
  returned 403). Whether the LED misbehaves in practice on the AG16-71P
  beyond the author's own report.

**YES**

 sound/hda/codecs/conexant.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 91cbd728372f1..a141c94eee13b 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -302,6 +302,7 @@ enum {
 	CXT_FIXUP_HP_SPECTRE,
 	CXT_FIXUP_HP_GATE_MIC,
 	CXT_FIXUP_MUTE_LED_GPIO,
+	CXT_FIXUP_ACER_ASPIRE_GO_MUTE_LED,
 	CXT_FIXUP_HP_ELITEONE_OUT_DIS,
 	CXT_FIXUP_HP_ZBOOK_MUTE_LED,
 	CXT_FIXUP_HEADSET_MIC,
@@ -809,6 +810,13 @@ static void cxt_fixup_hp_zbook_mute_led(struct hda_codec *codec,
 		cxt_setup_mute_led(codec, 0x10, 0x20);
 }
 
+static void cxt_fixup_acer_aspire_go_mute_led(struct hda_codec *codec,
+					      const struct hda_fixup *fix, int action)
+{
+	if (action == HDA_FIXUP_ACT_PRE_PROBE)
+		cxt_setup_mute_led(codec, 0, 0x10);
+}
+
 static void cxt_fixup_hp_a_u(struct hda_codec *codec,
 			     const struct hda_fixup *fix, int action)
 {
@@ -1069,6 +1077,10 @@ static const struct hda_fixup cxt_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_mute_led_gpio,
 	},
+	[CXT_FIXUP_ACER_ASPIRE_GO_MUTE_LED] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cxt_fixup_acer_aspire_go_mute_led,
+	},
 	[CXT_FIXUP_HP_ELITEONE_OUT_DIS] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_update_pinctl,
@@ -1178,6 +1190,7 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK(0x1025, 0x054c, "Acer Aspire 3830TG", CXT_FIXUP_ASPIRE_DMIC),
 	SND_PCI_QUIRK(0x1025, 0x054f, "Acer Aspire 4830T", CXT_FIXUP_ASPIRE_DMIC),
 	SND_PCI_QUIRK(0x1025, 0x136d, "Acer Swift SF314", CXT_FIXUP_ACER_SWIFT_HP),
+	SND_PCI_QUIRK(0x1025, 0x1937, "Acer Aspire Go 16", CXT_FIXUP_ACER_ASPIRE_GO_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8079, "HP EliteBook 840 G3", CXT_FIXUP_HP_DOCK),
 	SND_PCI_QUIRK(0x103c, 0x807C, "HP EliteBook 820 G3", CXT_FIXUP_HP_DOCK),
 	SND_PCI_QUIRK(0x103c, 0x80FD, "HP ProBook 640 G2", CXT_FIXUP_HP_DOCK),
-- 
2.53.0

