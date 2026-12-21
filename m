Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26DE6078420
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=fyqBNOZ5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj61HQ38
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BECA5603CF;
	Mon, 21 Dec 2026 18:29:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BECA5603CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874160;
	bh=V0xRJD4d9UEeQGrJMDPKfv3aClVKg8MD2s1GZ5jT1VI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=fyqBNOZ5qNy2q9bfgZWNMZBxX9NVpBXhP662rvlMsnW1KyID+24ZdwvpONHzpsUFA
	 U9FnPYy8QuDtBbg4pN5otHhA0X7vvAtN3ogWs6uoGgA6UBmuRcerTbnUdPcKXOzwv0
	 ezjmKGiXRsMmhdY8qRcf5fvVFT6cGnSv/6F03G38=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 05FC4F807C3; Mon, 21 Dec 2026 18:25:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4B1FFF807DC;
	Mon, 21 Dec 2026 18:25:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 497ECF8076D; Mon, 21 Dec 2026 18:25:27 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873926;
	b=LwDvhwMg/LlFyhmULwNVn61UcSmsZFb+vXocpQgjzibrCJInII6WU29P6sfy9dCEJpFw
	 80oefzelXj+mY5zBy20r00UJJd9oeuQb6RbC51q4HuR/h7Z25s52b3py/JfNHaNA/RsFQ
	 g3mpiIcSKHqCvlwoCeZ1an5dlr6u8Ub4+6Pjc/RL9B4vciB8ijbL6jtuAt452wYEnA4EF
	 OjrzNgtz5XVbeJWrdz9cv0T5/Ox+UOJV86ymDRa/9ivZCLkzHYxTZRHZ69/y75rrfB0iu
	 bvBImXW9VvgfiKf+x0DW+dsZJYW4AEFJiCzawPPyQGwEJ+xTLd/UKZPqjNf642350Uw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873926;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=V0xRJD4d9UEeQGrJMDPKfv3aClVKg8MD2s1GZ5jT1VI=;
	b=VY8zGVWUipuwoUS21xqgVHn2D9uQYxUUfA084yNUMBuFPONXjyZpLKGjSmmA9kAN9VJq
	 abJtsQjisTrzug/bBwhLlcFXrJ41SOZCS1brYWB8mUyR/4Vi3zV57cI1FAC4ljVGmOwTr
	 h1Noaur/PltbR1wwOsy5bPCDAIXQzbyMpOoiXTRXtPIZPtlRL9SHKGDsxdUbm6QL6pnnR
	 L3a9fdkQmzhOJek9TAq0mjGZux/Mwo4aXkpa/CDUJRVH8MPZFC0bfHJZ8UXlCwOOl0CaC
	 cRqpU8kEUCx6XN67Yn9G0sQJ9lG6Pjk6k09Rb69QfXi4uDo9fEn/HhufZ9oV91tAFQQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Wj61HQ38;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EBD4CF8076B
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:25:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EBD4CF8076B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Wj61HQ38
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA342623A3;
	Mon, 21 Dec 2026 17:25:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18391F000DA;
	Mon, 21 Dec 2026 17:25:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873923;
	bh=TB6sHULKE2fP3uNCGrsdhp9q1BAeCCD9iyurxxlpdHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wj61HQ382eJ8DqZM3q7fGe5iMD4/r7333MYCXSodnFibXEqTSelZ+dU6+BOkT51Vl
	 UQCndDSV9mzWkkKPE0y70LRoYoCDiMwUbyzGDdqcr7Yj0tGKQ4ohbFuJTSEIvlsfAm
	 g6HYQkabm1kuVhBAmu4P8WS7W3ur/bu1AkRBJd9eoxCVcqrtyV71ostA+48pTXis2b
	 0Mp9BykMA6XyGk7/ukTa9RP2Mv+XiDFsR04TkzEQxZbkhgvIjHM+Q4fJuUoTr11Jja
	 f4nbWI6hrasru1nHhW67FFwuDtYSkpu2qRUwWOQdaWDqTurKbRhQv55JvOr1kfSwm/
	 LcqZepgqfORuA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Moroz Tymofii <moroztymofii@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/realtek: Enable mute LED on HP
 Pavilion 15-eg2xxx
Date: Mon, 21 Dec 2026 11:55:06 -0500
Message-ID: <20261221171316.1184659-391-sashal@kernel.org>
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
Message-ID-Hash: WX2QVKE4PB3ENA4FMME3F6RHPKHM2SKS
X-Message-ID-Hash: WX2QVKE4PB3ENA4FMME3F6RHPKHM2SKS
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WX2QVKE4PB3ENA4FMME3F6RHPKHM2SKS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Moroz Tymofii <moroztymofii@gmail.com>

[ Upstream commit a4ef328ce3b3ab1bf63c6350e890f13b9b25e3f1 ]

The HP Pavilion 15-eg2xxx (103c:89f6) uses GPIO bit 4
for its speaker mute LED.

Enable the existing ALC287 GPIO LED fixup for this system.

Tested on Linux 7.3-rc7 without an hda_model override.
The F5 LED follows speaker mute/unmute correctly, and
audio playback works normally.

Signed-off-by: Moroz Tymofii <moroztymofii@gmail.com>
Link: https://patch.msgid.link/20261019164725.10666-1-moroztymofii@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Verdict: YES. This adds one line to the Realtek quirk table in this
v7.3.6 tree, so the speaker-mute LED works on the HP Pavilion 15-eg2xxx.
The fixup it uses already exists here, and the patch applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `ALSA: hda/realtek`. The verb is "Enable".
  It turns on the speaker-mute LED on the HP Pavilion 15-eg2xxx (PCI
  subsystem ID 103c:89f6).
- **1.2 Tags.**
  - Signed-off-by: Moroz Tymofii (author).
  - Link:
    patch.msgid.link/20261019164725.10666-1-moroztymofii@gmail.com.
  - Signed-off-by: Takashi Iwai (the ALSA maintainer).
  - There is no Fixes:, Reported-by:, Tested-by: or Cc: stable tag. That
    is expected for these candidates.
- **1.3 Body.** The machine drives its speaker-mute LED from codec GPIO
  bit 4. The patch reuses the existing ALC287 GPIO LED fixup. The author
  tested it on 7.3-rc7 without an `hda_model` override: the F5 LED
  follows mute and unmute, and playback still works. Without the patch,
  the mute LED on this laptop never lights.
- **1.4 Hidden bug fix?** No. It is a plain hardware quirk entry, which
  is an accepted stable category.

## Phase 2: Diff

- **2.1 Inventory.** One file, `sound/hda/codecs/realtek/alc269.c`,
  gains one line (+1/-0) in the `alc269_fixup_tbl[]` data table. No
  function changes.
- **2.2 Flow.** Before: 103c:89f6 matches no entry, so no LED fixup is
  applied. After: it matches `ALC287_FIXUP_HP_GPIO_LED`.
- **2.3 Category.** Hardware quirk (h). The fixup calls
  `alc287_fixup_hp_gpio_led()`, which is `alc_fixup_hp_gpio_led(codec,
  action, 0x10, 0)`. Mask 0x10 is GPIO bit 4, with no mic-mute LED. That
  matches the commit message exactly.
- **2.4 Quality.** Obviously correct. Only the device whose subsystem ID
  is 103c:89f6 is affected.

## Phase 3: Git history

- **3.1 Blame.** The neighbouring entry 103c:898a ("HP Pavilion
  15-eg100") uses the same fixup and comes from aeeb85f26c3bbe (2025-07,
  the codec directory reorganisation). The table and the fixup have been
  in this tree for many releases.
- **3.2 Fixes: tag.** None, so there is nothing to follow.
- **3.3 File history.** Recent changes to the file are all similar quirk
  additions, for example 40ce3ee67f232 and 8eb707581c179. The patch has
  no prerequisites and is standalone.
- **3.4 Author.** An occasional contributor. The maintainer, Takashi
  Iwai, applied the patch.
- **3.5 Dependencies.** None. `ALC287_FIXUP_HP_GPIO_LED` is defined at
  `alc269.c:6440` and the helper at `alc269.c:1440`.

## Phase 4: Mailing list

- **4.1 Thread.** `lei q` on the message-id found two messages: the
  [PATCH] (v1 only) and Takashi Iwai's reply "Applied now. Thanks."
  There were no objections and no further revisions.
- **4.2 Reviewer.** Applied by the subsystem maintainer.
- **4.3 Bug report.** None beyond the author's own testing on the
  hardware.
- **4.4 Series.** It is a single patch, not part of a series.
- **4.5 Stable discussion.** None found.

## Phase 5: Code semantics

- **5.1–5.3** No function changes. The table is used by the realtek
  codec probe (`snd_hda_pick_fixup`) when it matches the PCI subsystem
  ID.
- **5.4** The entry only takes effect on hardware with subsystem ID
  103c:89f6.
- **5.5** At least 14 other machines in this tree use
  `ALC287_FIXUP_HP_GPIO_LED`, including HP Pavilion siblings 0x8987,
  0x898a, 0x8a0e and 0x8a0f.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6. 0x89f6 is not in the table yet, and the
  fixup exists.
- **6.2** The context lines (0x898a through 0x8a36) match the tree
  exactly at lines 7668–7688. It will apply cleanly.
- **6.3** No other fix for this machine is in the tree.

## Phase 7: Subsystem

- **7.1** HDA Realtek codec driver. It is a widely used laptop audio
  driver, but this change is peripheral and touches a single machine.
- **7.2** Very active, with a steady flow of quirk additions that
  routinely go to stable.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Owners of the HP Pavilion 15-eg2xxx.
- **8.2 Trigger.** Every boot on that machine.
- **8.3 Severity.** LOW to MEDIUM. The hardware mute indicator doesn't
  work, which is a functional hardware-enablement problem.
- **8.4 Risk–benefit.** The risk is essentially zero (one data-table
  line limited to one subsystem ID, tested on real hardware). The
  benefit is a working mute LED for that model. The trade-off clearly
  favours backporting.

## Phase 9: Synthesis

- **Evidence for:** a standard hardware quirk entry, tested on the
  actual machine, applied by the maintainer, a one-liner that applies
  cleanly, and the fixup already exists here.
- **Evidence against:** the problem is cosmetic or functional rather
  than a crash.
- **Unresolved questions:** none that matter.

**Stable rules checklist:**

| Rule | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Author tested on the hardware
|
| 2. Fixes a real bug | PASS | Mute LED does not work on this model |
| 3. Important issue | PASS | Falls under the hardware-quirk exception |
| 4. Small and contained | PASS | One line |
| 5. No new features or APIs | PASS | Reuses an existing fixup |
| 6. Applies to the local tree | PASS | Context matches exactly |

**Exception category:** hardware quirk (HDA codec quirk table entry).

## Verification

- [Phase 1] Read all tags: author SoB, Link, maintainer (Takashi Iwai)
  SoB. No Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Read `alc287_fixup_hp_gpio_led()` at `alc269.c:1440`: it
  calls `alc_fixup_hp_gpio_led(codec, action, 0x10, 0)`. 0x10 is GPIO
  bit 4, matching the commit message.
- [Phase 2] Confirmed `[ALC287_FIXUP_HP_GPIO_LED]` is defined at
  `alc269.c:6440`.
- [Phase 3] `git blame` on line 7668 (0x898a): aeeb85f26c3bbe (2025-07),
  the same fixup on a sibling Pavilion.
- [Phase 3] `git log` on the file: recent history is all quirk
  additions, so no prerequisites.
- [Phase 4] `lei q` on the message-id: two messages, the v1 patch and
  Takashi's "Applied now". No objections and no other revisions.
- [Phase 5] `grep -c` found 14 lines using `ALC287_FIXUP_HP_GPIO_LED)`
  in this tree.
- [Phase 6] `git describe HEAD`: v7.3.6.
- [Phase 6] `grep 0x89f6`: not present.
- [Phase 6] Context lines 7665–7692 match the diff context exactly, so
  it applies cleanly.
- [Phase 6] `git log master --grep=15-eg2xxx -- alc269.c`: no result, so
  this commit is not on the local master branch.
- UNVERIFIED: whether other 15-eg2xxx variants use different subsystem
  IDs. It doesn't matter for this decision.

The patch is a one-line quirk-table entry: it reuses an existing fixup,
the author tested it on real hardware, it applies cleanly to this tree,
and quirks like this are standard stable material.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 8c53c523fac98..f5a7114675405 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7831,6 +7831,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x89d3, "HP EliteBook 645 G9 (MB 89D2)", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x89da, "HP Spectre x360 14t-ea100", ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX),
 	SND_PCI_QUIRK(0x103c, 0x89e7, "HP Elite x2 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x89f6, "HP Pavilion 15-eg2xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a05, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a06, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a0e, "HP Pavilion Laptop 15-eh2xxx", ALC287_FIXUP_HP_GPIO_LED),
-- 
2.53.0

