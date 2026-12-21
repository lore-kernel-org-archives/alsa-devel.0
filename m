Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1453E612A711
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=C9Txu254;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYGJVQpK
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6DD34603CE;
	Mon, 21 Dec 2026 18:35:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6DD34603CE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874556;
	bh=f02KTIOZWB0OZc759VCRLJLlJaddgLAumzzy8AXUIlU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=C9Txu2545Yq9LNfVqZdh++UY5VU7FHKk6aSnkcBVyR/Wwdmt+P17T6eck/fezwQJx
	 UwrLPD9/IbSVQ7oW02ze1lomvpl9+JAxVNgftdVUtywyu9aiXtfnUcZahifh53Iet7
	 lHsrivyedraVeUec06hL1Uw/9JP41vA9832kDpL4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1314CF80726; Mon, 21 Dec 2026 18:29:10 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 949C8F806C9;
	Mon, 21 Dec 2026 18:29:10 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 94A6FF80611; Mon, 21 Dec 2026 18:29:04 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874143;
	b=bHlD5rG1WgeaFyQjrid3NiPw1mVRJOz30x7rRBmC00gNmT7TgZem9cAfDgf2YG5V6m8U
	 XGpUPElSdUqIUgbwJZZeEV70l5S2OsLpjqliE/f3+qRhUHItcYCl5zcK5I4iaqlew/CMd
	 Ki6405Ih77t9fl76IwBNbNeMF3dxRO+FVq0XgbWluiujFmD5iOr46loRqqPeHqv/r+CMy
	 5tkcuJ8OB2Uxab3yfGS2O+fdk0maU3szLvWuXR1KO7dkhnhjB/jigkrrIBWC4qo572i6c
	 vgAbZJoW6Mad7e+LBIkzjGkka+SfyLm3mwkb86eUtMTgFoBvmPGKTm8KQ7JvwtOQ/9w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874143;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=f02KTIOZWB0OZc759VCRLJLlJaddgLAumzzy8AXUIlU=;
	b=RyCzzWoGl4RT2TmcKNvCe7WWdHjWfSIQy6GoSkon9P0wtygT4wSabC7Yuh74y7VcDvRj
	 izz+C6k8oZJ+WJgde6CP2RKKOwggKuPE6r7ypmpMc2Q3/Im4K6D4Sshp5wwmYuMI9Ye2v
	 XtcZ3rq9u9KBPd6CnzbN94xVFkMec9BGLvCHSoTkIklwZ8apUOjXtEvD+IpWMAvJDdyjd
	 2DSy9aOnkYUINap5PQFAiK6EiBFOaTmoxi3C/xDYeo+wSE4QbL/9I/ozyvF/cGvHFJad1
	 54llKXbm2mq17vgKmrIWhcgZIEl1U+ysoEOFQuYzrMLeOA+Q1vU5HSgMFEVMDBIdPZA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DYGJVQpK;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2198EF8053D
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:29:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2198EF8053D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DYGJVQpK
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E841C405EB;
	Mon, 21 Dec 2026 17:29:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C03061F000DB;
	Mon, 21 Dec 2026 17:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874140;
	bh=XJcw8BiWhy8uitmMxsqtxws5y7Tl+9HlHeq4Tbtxhdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DYGJVQpKN80inKoYKHWBFFwd76qyBW2xV0Mj5RKi2OJh6nr8D1Bf49AGI9+TMh4Du
	 N1WGkewWtpK2Ui7kf5039A+oNpNRAyGySHp4HlqgYJM11AtFI+7C+Na6mfw5xgNP8R
	 2iNb/JwUCb05xElF6J7ohMh9xsVRlTHCzTL0MCNdiI90DJzQJfml6yK5g8Xcot3aLR
	 q1FhY8YgJ9m8pYhsVJ97kl2tms8Jg0DDA9TS+i5C/MMul0zuaFVOr6MaTL3sFv3JCM
	 wljAeI2Tnf+NqSrUngZjelvxv9/gRHAKrKQsLGbBglLwe687X31wmWHFpJK+yuVQMm
	 sue0FJ1eYjfCw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Johan den Hollander <johan.den.hollander@finalist.nl>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Add GPIO2 low quirk for ASUS
 E5402WHA
Date: Mon, 21 Dec 2026 11:56:55 -0500
Message-ID: <20261221171316.1184659-500-sashal@kernel.org>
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
Message-ID-Hash: H6PYVJFGPDPGCYNHGOCNA3N7VZGSBKE2
X-Message-ID-Hash: H6PYVJFGPDPGCYNHGOCNA3N7VZGSBKE2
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/H6PYVJFGPDPGCYNHGOCNA3N7VZGSBKE2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit a83a0a662313f85411f6c01d5d117df924817a0c ]

The internal speaker amplifier on the ASUS ExpertCenter AIO E5402WHA
(ALC256, SSID 1043:3500) is enabled via GPIO2 and is active-low.
Driving GPIO2 high, as ALC256_FIXUP_ASUS_AIO_GPIO2 does on the ZN270IE,
keeps the speakers muted. Add a dedicated fixup that drives GPIO2 low
so the internal speakers work.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221938
Tested-by: Johan den Hollander <johan.den.hollander@finalist.nl>
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261013071255.270131-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ALSA: hda/realtek: Add GPIO2 low quirk for ASUS E5402WHA: backport to
7.3.6?

**Recommendation: YES.** This is a hardware quirk that makes the
internal speakers work on one ASUS all-in-one PC. It touches only one
subsystem ID, the reporter tested it on stable kernels, and it applies
cleanly to this tree.

**Local tree:** `git describe HEAD` reports v7.3.6 (VERSION 7,
PATCHLEVEL 3, SUBLEVEL 6). The upstream commit is a83a0a662313f; it
first appeared in v7.4-rc1 (via next-20261013).

## Phase 1: Commit message

- **1.1 Subject:** subsystem `ALSA: hda/realtek`, verb "Add". It adds a
  hardware quirk so the internal speakers on the ASUS E5402WHA (ALC256,
  SSID 1043:3500) produce sound.
- **1.2 Tags:**
  - `Closes:` bugzilla 221938
  - `Tested-by:` Johan den Hollander (the reporter)
  - Author's SoB: Zhang Heng
  - Maintainer's SoB: Takashi Iwai (ALSA maintainer)
  - `Link:` patch.msgid
  - No `Fixes:` or `Cc: stable`, which is expected for this review.
- **1.3 Body:** The speaker amp is enabled through GPIO2 and is active-
  low. The existing `ALC256_FIXUP_ASUS_AIO_GPIO2` (used for the ZN270IE)
  drives GPIO2 high, which keeps the speakers muted. The symptom is no
  sound from the internal speakers.
- **1.4 Hidden fix?** It is not hidden. This is a plain hardware quirk
  that fixes broken speakers.

## Phase 2: Diff

- **2.1 Scope:** one file, `sound/hda/codecs/realtek/alc269.c`, +19/−0.
  It adds:
  - a new function, `alc256_fixup_asus_aio_gpio2_low()`
  - one enum value
  - one `alc269_fixups[]` entry
  - one `SND_PCI_QUIRK` line
- **2.2 Behaviour:**
  - Before: SSID 1043:3500 matched no quirk, so no fixup was picked
    (confirmed by the bugzilla dmesg).
  - After: in PRE_PROBE, GPIO2 (mask 0x04) is set as an output and its
    data bit is cleared.
  - `alc_write_gpio()` (realtek.c:118) then programs mask, dir and data
    at init. Only that SSID takes this path.
- **2.3 Category:** (h) hardware workaround, in the quirk table.
- **2.4 Quality:** It is the same pattern as the existing
  `alc275_fixup_gpio4_off()` next to it, plus an explicit clear of the
  data bit. The regression risk is close to zero, because only a machine
  with PCI SSID 1043:3500 can reach the new code.

## Phase 3: Git history

- **3.1:** The neighbouring GPIO2 quirk for the ZN270IE comes from
  eeed4cd15ae0a ("Fix speaker support for Asus AiO ZN270IE", 2018). The
  file was split into `sound/hda/codecs/realtek/` by aeeb85f26c3bb,
  which this tree already has. The new device was simply never covered;
  this is not a regression.
- **3.2:** No `Fixes:` tag; not applicable.
- **3.3:** Recent churn in the file is all other quirks (8eb707581c179,
  a2c365819b99d, 99ccb7bc18e87 and others). The patch is standalone, not
  part of a series.
- **3.4:** Zhang Heng is a regular contributor of Realtek HDA quirks.
  Takashi Iwai, the maintainer, applied it.
- **3.5:** No dependencies. It uses only `struct alc_spec` `gpio_*`
  fields and `HDA_FIXUP_FUNC`, both present here. `git apply --check`
  succeeds with offsets only (−34 to −39 lines).

## Phase 4: Mailing list and bug report

- **4.1:** `b4 dig -a` shows v1 and v2, both posted on 2026-10-13; the
  applied version is v2. Takashi's only reply was "Applied to for-next
  branch. Thanks." There were no objections or NAKs.
- **4.2:** `b4 dig -w`: the patch went to tiwai@suse.com, linux-sound,
  LKML and the reporter.
- **4.3:** Bugzilla 221938, "no sound from internal speakers on ASUS
  ExpertCenter AIO E5402WHA (ALC256, 1043:3500)":
  - The reporter's kernel was **7.1.9-arch1**; they had been using a
    `patch=` firmware workaround.
  - They tested the fixup on **7.2.3** with the module rebuilt and the
    workaround removed. It "works", and the codec shows GPIO2 enable=1,
    dir=1, data=0.
  - So the bug affects real users on stable-series kernels.
- **4.4:** It is a single patch with no series.
- **4.5:** I did not search the stable mailing list. Given the evidence
  above, it would not change the verdict.

## Phase 5: Code semantics

- **5.1:** One new function, `alc256_fixup_asus_aio_gpio2_low`.
- **5.2:** It is reached only through `alc269_fixups[]`, which runs at
  codec probe when the SSID matches 1043:3500.
- **5.3:** It only modifies `spec->gpio_mask/dir/data`.
  `alc_write_gpio()` then calls `snd_hda_codec_set_gpio()`.
- **5.4:** It runs on every boot of this one machine. It cannot be
  reached on any other device.
- **5.5:** Similar active-low GPIO handling already exists in
  `alc275_fixup_gpio4_off`.

## Phase 6: Local tree

- **6.1:** `ALC256_FIXUP_ASUS_AIO_GPIO2` (line 4218), the fixup entry
  (5546), the ZN270IE quirk (8078), and the 0x3391/0x3501 neighbours
  (8087–8088) are all present. Nothing currently matches 0x1043:0x3500,
  and there is no vendor-wide 0x1043 entry.
- **6.2:** It applies cleanly.
- **6.3:** No earlier fix for this device exists in this tree.

## Phase 7: Subsystem

HDA Realtek codec driver. It is important (widely used) but this change
is peripheral to it. The file is very active, with routine quirk
additions that regularly go to stable.

## Phase 8: Impact and risk

- **Affected:** owners of the ASUS E5402WHA.
- **Trigger:** every boot.
- **Failure without the fix:** internal speakers are silent. That is a
  total loss of a hardware function: MEDIUM-HIGH for those users.
- **Risk:** very low; 19 lines, all behind an SSID match.

## Phase 9: Synthesis

**For backporting:**
- It is a hardware quirk, which stable rules explicitly allow.
- It was reported on and tested against stable-series kernels.
- The maintainer applied it.
- It applies cleanly and only affects one SSID.

**Against:** nothing substantive. Takashi queued it for for-next rather
than for-linus, but that is routine for quirks.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (Tested-by from the reporter)
2. Fixes a real bug: PASS (bugzilla 221938)
3. Important issue: PASS (a hardware quirk that makes speakers work,
   which is the exception category)
4. Small and contained: PASS (+19 lines)
5. No new features or APIs: PASS
6. Applies to the local tree: PASS

**Exception category:** hardware quirk (audio codec quirk).

## Verification
- [Phase 1] Read the commit message of a83a0a662313f with `git show`;
  the tags are as listed above.
- [Phase 2] Read `alc_setup_gpio`, `alc_write_gpio` and
  `alc_fixup_gpio4` in realtek.c (lines 91–163). Confirmed the existing
  GPIO2 fixup drives the line high and the new one leaves it low.
- [Phase 3] `git log -S"ASUS ZN270IE"` gives eeed4cd15ae0a as the origin
  of the existing quirk. `git blame` shows the gpio4_off helper dates
  from 2018.
- [Phase 3] `git merge-base --is-ancestor`: the commit is in v7.4-rc1.
- [Phase 4] `b4 dig -a` found v1 and v2; `-w` gave the recipients; `-m`
  saved the thread, where the maintainer's only reply is "Applied to
  for-next".
- [Phase 4] Bugzilla REST API: the report is from 7.1.9, and the
  reporter tested on 7.2.3 with GPIO2 data=0 and working speakers.
- [Phase 6] `git describe HEAD` gives v7.3.6. `grep` found all the
  context present and no existing 1043:3500 entry. `git apply --check`
  applies cleanly with offsets.
- UNVERIFIED: whether any other ASUS model shares SSID 1043:3500.
  Upstream maps that SSID to this model only.
- UNVERIFIED: I did not search lore/stable for prior requests to
  backport this.

**YES**

 sound/hda/codecs/realtek/alc269.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2c03c9eeee4bb..99d7c514281cc 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2828,6 +2828,19 @@ static void alc275_fixup_gpio4_off(struct hda_codec *codec,
 	}
 }
 
+static void alc256_fixup_asus_aio_gpio2_low(struct hda_codec *codec,
+					    const struct hda_fixup *fix,
+					    int action)
+{
+	struct alc_spec *spec = codec->spec;
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE) {
+		spec->gpio_mask |= 0x04;
+		spec->gpio_dir |= 0x04;
+		spec->gpio_data &= ~0x04;
+	}
+}
+
 /* Quirk for Thinkpad X1 7th and 8th Gen
  * The following fixed routing needed
  * DAC1 (NID 0x02) -> Speaker (NID 0x14); some eq applied secretly
@@ -4274,6 +4287,7 @@ enum {
 	ALC256_FIXUP_ASUS_HEADSET_MODE,
 	ALC256_FIXUP_ASUS_MIC,
 	ALC256_FIXUP_ASUS_AIO_GPIO2,
+	ALC256_FIXUP_ASUS_AIO_GPIO2_LOW,
 	ALC233_FIXUP_ASUS_MIC_NO_PRESENCE,
 	ALC233_FIXUP_EAPD_COEF_AND_MIC_NO_PRESENCE,
 	ALC233_FIXUP_LENOVO_MULTI_CODECS,
@@ -5608,6 +5622,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		/* Set up GPIO2 for the speaker amp */
 		.v.func = alc_fixup_gpio4,
 	},
+	[ALC256_FIXUP_ASUS_AIO_GPIO2_LOW] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc256_fixup_asus_aio_gpio2_low,
+	},
 	[ALC233_FIXUP_ASUS_MIC_NO_PRESENCE] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -8162,6 +8180,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1043, 0x31e1, "ASUS B5605CCA", ALC294_FIXUP_ASUS_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1043, 0x31f1, "ASUS B3605CCA", ALC294_FIXUP_ASUS_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1043, 0x3391, "ASUS PM3606CKA", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x1043, 0x3500, "ASUS E5402WHA", ALC256_FIXUP_ASUS_AIO_GPIO2_LOW),
 	SND_PCI_QUIRK(0x1043, 0x3501, "ASUS PM3606CHA", ALC256_FIXUP_ASUS_SPEAKER_COEFS),
 	SND_PCI_QUIRK(0x1043, 0x3601, "ASUS PM5406CGA", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x1043, 0x3611, "ASUS PM5606CGA", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0

