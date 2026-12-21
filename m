Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC3160CF5FF
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mqn6ZddT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3YmufT5
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2E1986052F;
	Mon, 21 Dec 2026 18:46:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2E1986052F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875172;
	bh=JjSTWOCVwLnAXTyzvHp1PHa1s/5Kcl4IfXerHKVRMBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mqn6ZddTi3zjPKhNuziOGGuCb7jKlHKOnq6Q9ZzRAOPO93lMaF9ElF7ETwMqbJUWq
	 TKTzDuc+e6+Slt2q9MbX4WEGexmANY7wLtXhnnGsTmWm28+6Fji+dhJQJwWq9Idr4u
	 p07waRj4u/7KtrhPDSaXaoJD99H4UH5yhb8r8kxM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8E533F807B5; Mon, 21 Dec 2026 18:36:30 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 27EE8F807B5;
	Mon, 21 Dec 2026 18:36:30 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1532EF806EF; Mon, 21 Dec 2026 18:36:24 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874582;
	b=V30IV9YjDbY+629HaQOANgeBc7ax5k8NhWYl5ZHxe4pqTEgKjXgK5dd0CF2ZZNmJDCLS
	 H1BDNpDz99/E3bvzlIm/JIu9aW1p1WntMe+d//F2vY1Y2soAaQ4p1vewLZ1s37UMg+hol
	 5alAaqPVhyuldEJafhaYfT6RvjXdHW5TvSRcurFDSLD3vq/QIPtEOVQESiDHUV1HCywyF
	 DvbDhMQfCMQZfZkb/MXd8+mLvNqD7e0aIe1aS7aSMvz2KC13t2OUOryazevm2a6wfPW1e
	 Fn18M1h6xVi02aVoST+UKE62N+Ceh2zaulG6s9JnPfiqfHvl3BtnBbgwSjb49jGu3yQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874582;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=JjSTWOCVwLnAXTyzvHp1PHa1s/5Kcl4IfXerHKVRMBc=;
	b=CroMnQV5jjksxeoKP7ZBzewbHfbD22xTLRyso3xo+l1f3o3ZaHOS4sp4KCANfFX0J0xY
	 QOD8iBFtia2TQDb6Y8dM47doOalnwufUlp/WSOsJGpDu5/Pqn4Ln/+ASs0MAdhDtdJZhH
	 otgfK04zJBuEkWNPfhes1wuXbZ0A9EMgckNkC3iAYGf/P0GA31VUdCs4HuLlj6v+9Kh4D
	 mFBnm4M7tlUOGVujeudCbieLmQP10a1Kfq6UhfWqcsxDYxBNy6NsKX1s7ZdALdNvzQpgf
	 Gt+voHB5GDyyIIIbjf1xtAwi4MhYcZD3qvPihEFSeZ1UBHDFhvWT2qVewhB16Qz6jMQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=C3YmufT5;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A44FCF806B6
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:36:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A44FCF806B6
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=C3YmufT5
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 803AB6225D;
	Mon, 21 Dec 2026 17:36:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F191F000E7;
	Mon, 21 Dec 2026 17:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874580;
	bh=9zrRmwMAnRyZ8amXYUmmOS8oKmhR+kEyS9YfytOfKuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C3YmufT5olAvA84+8bCXM25ubmzWjsEKve6+RYt7y6yqeu/KZpBeJXEihqUMu+4VS
	 HBpjeVbzJvEk6CBaklygjxSR3JRHCI5Jk0EIfQejKc3Xtyv9x3/SRZl1kShKg1CzpC
	 LuVupRqM48gZHZ+ZhSfOa0WaCC/CrJREdsGA/1cxNVKldwUuePDC6BTTwNUeCcclrX
	 W1m12WvnnkPSX0bIMiSvS5P/24fK3DYMxb1tqJtH5GMH/O8//3jcqSuKHAycXovEQb
	 aQmtmoNZJjZmGeQz/Wbxk2NjnZC7Dze2dLQ3+MbLvD6Vd4/EQdFwDECVvqOlUoG2E6
	 3vFDKCrCf0LXQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dirk Su <dirk.su@canonical.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda/realtek: Add LED fixup for HP
 ZBook Ultra G1a Laptops
Date: Mon, 21 Dec 2026 12:01:02 -0500
Message-ID: <20261221171316.1184659-747-sashal@kernel.org>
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
Message-ID-Hash: 2KWKW3XFY5OGGAC4XUAGKVW2ZWBOOXVS
X-Message-ID-Hash: 2KWKW3XFY5OGGAC4XUAGKVW2ZWBOOXVS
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2KWKW3XFY5OGGAC4XUAGKVW2ZWBOOXVS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Dirk Su <dirk.su@canonical.com>

[ Upstream commit 029266e696205a85ec0de3ed823ada03055d0f99 ]

The HP ZBook Ultra G1a laptops requires specific LED control method
ALC285_FIXUP_HP_GPIO_LED to work

Signed-off-by: Dirk Su <dirk.su@canonical.com>
Link: https://patch.msgid.link/20261119060604.31205-1-dirk.su@canonical.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `029266e696205` to **Linux v7.3.6**. The HP
ZBook Ultra G1a 14 needs a GPIO fixup for its mute indicators. This tree
already implements that fixup but lacks the model’s subsystem ID,
`103c:900c`. The one-line patch applies cleanly. A compiled before-and-
after test confirmed that the new ID selects the intended fixup and that
every existing table ID retains its previous result. Physical LED
operation remains unverified. [Original
submission](https://lore.kernel.org/linux-
sound/20261119060604.31205-1-dirk.su@canonical.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem** `ALSA: hda/realtek`. **Verb** `Add`. The subject
proposes an LED fixup for HP ZBook Ultra G1a laptops. |
| 1.2 | The complete trailers are `Signed-off-by: Dirk Su
<dirk.su@canonical.com>`, `Link:
https://patch.msgid.link/20261119060604.31205-1-dirk.su@canonical.com`,
and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There are no
reporter, tester, reviewer, acknowledgement, `Fixes:`, or stable
trailers. |
| 1.3 | Dirk Su reports that the laptop requires
`ALC285_FIXUP_HP_GPIO_LED` for LED operation. The body gives no affected
release, reproduction procedure, or hardware test result. The driver
identifies the two indicators as playback mute and microphone mute. |
| 1.4 | This is a hardware correction expressed as an addition. The
missing piece is the board-to-fixup mapping. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `sound/hda/codecs/realtek/alc269.c` changes by **+1/−0**. The
sole hunk adds a row to `alc269_fixup_tbl[]`. No function changes. |
| 2.2 | Before the patch, `103c:900c` has no exact entry in this table.
Probe can proceed to pin-based and vendor fallbacks. After the patch,
normal subsystem-ID matching selects `ALC285_FIXUP_HP_GPIO_LED` before
those fallbacks. |
| 2.3 | The bug is missing hardware identification. The existing GPIO
callback uses mask `0x04` for playback mute and `0x01` for microphone
mute. |
| 2.4 | The row appears between two ASUS entries. The driver scans
linearly and checks the vendor and masked device ID, so that placement
works. `SND_PCI_QUIRK` supplies the full `0xffff` device mask. The
lookup test confirmed the new match and preserved existing results. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the adjacent ASUS rows to `aeeb85f26c3bb`, the
Realtek driver split. A missing board ID has no line to blame. The
underlying HP callback dates to `f5a88b0accc24` in v5.7, and
`3e0650ab26e20` added the microphone mask in v5.8. Both are ancestors of
the target. The first release used on this ZBook is unknown. |
| 3.2 | There is no `Fixes:` target to follow. Neither helper commit
identifies a regression on this model. |
| 3.3 | The target file’s recent history includes HP ENVY LED fixes
`40ce3ee67f232` and `8eb707581c179`. They address other subsystem IDs.
The candidate stands alone. |
| 3.4 | Dirk Su has authored several HP Realtek LED fixes in this tree,
including `6efb1897209ab` and `7ba81e4c3aa0c`. `MAINTAINERS` lists
Takashi Iwai, the final signatory, as a sound maintainer. |
| 3.5 | The enum value, callback, GPIO helper, LED registration
functions, and quirk lookup all exist in v7.3.6. No prerequisite
backport was identified. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the original patch by patch ID. `-a` found one
revision, v1, dated November 19, 2026. The retrieved thread contains the
submission and Iwai’s reply, “Applied now. Thanks.” It contains no
objection, change request, test report, or stable nomination.
[Submission](https://lore.kernel.org/linux-
sound/20261119060604.31205-1-dirk.su@canonical.com/) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87wlq9uhtz.wl-tiwai@suse.de/)
|
| 4.2 | `b4 dig -w` confirmed that sound maintainers Jaroslav Kysela and
Takashi Iwai, Realtek’s Kailang Yang, `linux-sound`, and `linux-kernel`
were recipients. Iwai is the only respondent in the retrieved thread. |
| 4.3 | The commit link leads to the submission. The archive search
found no independent LED failure report or affected-user count for this
ID. |
| 4.4 | The original mail is a single, unnumbered patch. The author-and-
model search found that submission alone. |
| 4.5 | The stable archive returned no match for the patch subject or
exact ID. Its model-name hit concerned a camera-driver deadlock.
[Stable-list message](https://lore.kernel.org/stable/b32202c1-b377-40f0-
8cfb-5b51ec461f38@gmx.de/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The changed object is `alc269_fixup_tbl[]`. Its consumer is
`alc269_probe()`, and the selected callback is
`alc285_fixup_hp_gpio_led()`. |
| 5.2 | The HDA driver’s probe operation calls `alc269_probe()`. That
function passes the table to `snd_hda_pick_fixup()` during codec
initialization. |
| 5.3 | At `HDA_FIXUP_ACT_PRE_PROBE`, `alc_fixup_hp_gpio_led()`
configures the GPIO masks and registers both LED callbacks. When
brightness changes, those callbacks update the codec GPIO data. |
| 5.4 | The quirk selection happens at probe. A user with write access
to the relevant ALSA mixer control can exercise the indicator through an
ordinary mute change. The control-write and LED-notification paths are
present in the target. |
| 5.5 | The target already selects this same fixup for the HP ZBook
Power 14 G12 (`103c:8d01`) and HP EliteBook 840 G6 (`103c:854d`), among
others. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | At the start, `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. The Makefile confirmed `7.3.6`. The shared checkout
moved during review, so I pinned verification to that initial commit.
Its sound tree contains the driver and helper and has no `0x900c` board
entry. |
| 6.2 | `git apply --check --verbose` succeeded against the pinned
source at line 7945, with a −222-line offset. No patch adjustment is
needed. |
| 6.3 | The target has a generic HP fallback,
`ALC269_FIXUP_HP_MUTE_LED`, which looks for a DMI string and configures
a VREF mute LED. It is a different mechanism from the two-GPIO fixup
requested for this board. I found no equivalent model-specific fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this change. It affects board-specific
behavior in the ALSA Realtek HDA codec driver. |
| 7.2 | The last 20 changes to the target’s Realtek codec directory show
active maintenance, including model-specific fixes for mute LEDs,
microphones, and speakers. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users of the matching HP board with
`CONFIG_SND_HDA_CODEC_ALC269` enabled. Its selected Realtek library
enables generic HDA LED support. |
| 8.2 | The driver makes the selection on normal probe. Mute changes
then exercise the indicators. This requires ordinary access to the
relevant audio control and has no timing-dependent trigger. |
| 8.3 | **LOW severity.** The reported failure concerns the physical
mute-state indicators. The available evidence establishes no failure of
audio muting itself. |
| 8.4 | **Direct benefit for the affected model, very low regression
risk.** The patch supplies the board’s missing mapping, reuses an
established callback, and passed an exact-ID lookup test. The remaining
uncertainty is whether both physical LEDs follow their mute states on
this laptop. |

### Phase 9 — Stable criteria and decision

**9.1 Record:** The author identifies a concrete hardware requirement,
the maintainer accepted the patch, the required code exists locally, and
the exact mapping passes a before-and-after test. The limitations are
the narrow affected population and lack of independent on-device
confirmation.

**9.2 Record:**

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** for the table change |
Compiled lookup tests passed with verbose quirk names both enabled and
disabled. On-device behavior is unverified. |
| Fixes a real user-facing bug | **PASS** | The author identifies this
board’s LED requirement, and v7.3.6 lacks its mapping. |
| Important issue under the stable rules | **PASS** | The local rules
explicitly include hardware quirks and device IDs. The operational
severity is low. |
| Small and contained | **PASS** | One initializer, one file, +1/−0. |
| No new feature or API | **PASS** | The row selects an existing fixup
through an existing driver interface. |
| Applies to the local tree | **PASS** | The original patch applied
cleanly to a copy of the pinned source. |

**9.3 Record:** This qualifies under the model-specific hardware quirk
and device-ID exceptions. [Stable rules at v7.3.6](https://git.kernel.or
g/pub/scm/linux/kernel/git/stable/linux.git/tree/Documentation/process/s
table-kernel-rules.rst?h=v7.3.6)

**9.4 Record:** Backport the original one-line change to the reviewed
tree.

### Verification

- **Phase 1:** Located the subject with a path-limited `git log`. `git
  show` confirmed the author, body, complete trailers, and commit
  `029266e696205`.
- **Phase 2:** `git show --numstat --patch` confirmed the single
  initializer. Read `_SND_PCI_QUIRK_ID`, `hda_quirk_match()`, and both
  lookup loops to verify the exact mask and scan order.
- **Phase 3:** Used line-limited `git blame`, path-limited file and
  author logs, historical diffs, and `git merge-base --is-ancestor`. The
  initial historical path lookup missed the intermediate filename. The
  split diff identified `sound/hda/codecs/realtek.c`, and the older
  `sound/pci/hda/patch_realtek.c` history confirmed the callback
  lineage.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both
  messages. Direct web and HTML requests failed. The lore mailbox
  interface returned the thread and the model, author, and stable
  searches. A separate Launchpad search was blocked, so independent bug-
  tracker coverage is unverified.
- **Phase 5:** Semcode was unavailable. Used source searches and
  function bodies to trace codec binding, fixup selection, GPIO setup,
  mixer notifications, and LED writes. Corrected an initial generic-code
  path lookup to `sound/hda/codecs/generic.c`. Checked existing HP
  entries using the identical callback.
- **Phase 6:** Checked the initial tag, SHA, and Makefile. Rechecked the
  target by immutable SHA after the checkout moved. Searched its sound
  tree and file history for the ID and model. Dry-ran and applied the
  original diff to a temporary copy of that revision.
- **Phase 7:** Read the `SOUND` entry in `MAINTAINERS`, the Realtek
  Kconfig and Makefile, and the last 20 path-limited subsystem commits.
- **Phase 8:** Compiled the target’s original and patched tables with
  its quirk macros and lookup code. Both test configurations confirmed
  that `103c:900c` gains the intended fixup, every existing table ID
  keeps its previous lookup value, and `103c:900d` and `1043:900c` do
  not match. Physical wiring, LED polarity on this unit, and affected-
  user count remain unverified.
- **Phase 9:** Checked the target’s `Documentation/process/stable-
  kernel-rules.rst` and confirmed the candidate is reachable from the
  local mainline ref. The recommendation rests on the identified
  hardware requirement, existing implementation, and verified
  applicability.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2c92b235d609a..3d2238bf83f4e 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8160,6 +8160,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1043, 0x1024, "ASUS Zephyrus G14 2025", ALC285_FIXUP_ASUS_GA403U_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1032, "ASUS VivoBook X513EA", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1034, "ASUS GU605C", ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1),
+	SND_PCI_QUIRK(0x103c, 0x900c, "HP ZBook Ultra G1a 14", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x1043, 0x103e, "ASUS X540SA", ALC256_FIXUP_ASUS_MIC),
 	SND_PCI_QUIRK(0x1043, 0x103f, "ASUS TX300", ALC282_FIXUP_ASUS_TX300),
 	SND_PCI_QUIRK(0x1043, 0x1044, "ASUS GA403UM", ALC285_FIXUP_ASUS_GA403U_HEADSET_MIC),
-- 
2.53.0

