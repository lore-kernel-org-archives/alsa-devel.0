Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914BC606A645
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=m5Nn3+Yh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ubb3bpgw
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 09F0360965;
	Mon, 21 Dec 2026 19:05:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 09F0360965
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876329;
	bh=+e7d778hG8lDYjo3NXsr6cuepV9q+GlI/ojbdk+34gA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=m5Nn3+Yh6pq8V7y3c+GgXpXUbJRqcvYT4sUU+PWO70+GqehU0wu1KSzeOxO/i48kj
	 I+XaC/9/2d03pZt2N3i8P0dD/ajXti7TFGJhRMx0CE1S6IjOTg7f9eMSmlPEAMqjSK
	 1teSsooQrZCsXV7vlkw931IL2GiN5gA1NpsKIWeY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C779DF89D12; Mon, 21 Dec 2026 18:50:09 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 9763DF89AFD;
	Mon, 21 Dec 2026 18:50:09 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 40CF1F896F9; Mon, 21 Dec 2026 18:50:04 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875401;
	b=KM95rcpWDXBOZra93hOvAADpe2pTmu9mmSKwUpFXH12Jj5iBdRD21zfRO/Ues5u53Vn0
	 t0c5gEaIu88sPd07/W8J/97N528CX0FnsVc2sum19GgAHwRy2xp1KN9g1AW+mBf5ib3+5
	 2M/z2I6zthG/4TNqnUCZxDNmyWaU15RvRhZ1LsGHMSRs+dzf7DyHErbzjWh5bSemnaPPj
	 dQEIzkWE84DvcPdE2rfxidvTKaBKukRJRhBhvxrSdaiijgJDRE18OOV93USmMx9RECk28
	 aZZY6TVQnxcBnf5of6EH3QkCXTdz8nRbOlmEnrjM6IPS2uZwLq3Vf12STFobWSPdaxg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875401;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=+e7d778hG8lDYjo3NXsr6cuepV9q+GlI/ojbdk+34gA=;
	b=MkFgt1MHjtX14xAYmgUUUsiYUTSY0OaAXU9seaw3mcKQg6lYi2ygNyPQaQsoFK3nZxa9
	 ya09UJV4ViypCjallu+m37K8wGDST4cmfVdPwazz/iSj2U/ZQ0n+wC8yYLcVWdbFqmV2q
	 HhpUYmCcotawYAqNKMy2jwXj1EuLjLBjk16ibCgv+tHhs1Jvp6Whaz3XdPyYQV5Q3SYeC
	 /DhCWuGfP2GE630kuYXpq4rDZdRMs10gURLGtyZLztfeR+injIGtZW2QoeczO2kk7JCHO
	 D+V6zT0q8SPKvi/OQGhJS0naLqvOJjLPONi9VK0MCEVg2x4v9q0zVw/eEmr7q6g64tg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ubb3bpgw;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 34464F80603
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:50:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 34464F80603
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ubb3bpgw
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 045F543650;
	Mon, 21 Dec 2026 17:49:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8EA1F000DC;
	Mon, 21 Dec 2026 17:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875398;
	bh=cUykrEmNz0MQRtPpz3M4Gg//pm4XuZxrV/N7s2Khc3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ubb3bpgwSO9q2g+o51JcpBp2u6AdrOejOyXqiGYUCc3G0KdbLSIvTVSDPXwqi/9Aq
	 xSDwU1w59YB5MN6B+098TAGppEs5YIAxJAXo/nygPK9Ait1mG2cb5ip7hk2QhMNiJg
	 v7Qa2GBsvnK/Y4AttrVPU2fDgO3rZa18CvMnKBoW7JmRtkQYCXtyVeArR0bS5SDLwX
	 Ky+Kh+TsSNqbpG+A0Uc1cTzcY5vhORbj6NUcvh/KMRacA0kA4uHlPN56AkmkVfdouR
	 FrNa1A/c4G75DgNzlHZB1uAfu6nvxJU/wzjCQ4F3aEOJu+ygBOrwjnN/2/lkbpBbUd
	 STfQsNHjfMKhw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nika Sommer <nika.sommer@mailbox.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable jack detection on
 Minisforum AI X1
Date: Mon, 21 Dec 2026 12:08:33 -0500
Message-ID: <20261221171316.1184659-1198-sashal@kernel.org>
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
Message-ID-Hash: R5ZPKR5D5NMAAHOXLD334PPNHJQLRNRN
X-Message-ID-Hash: R5ZPKR5D5NMAAHOXLD334PPNHJQLRNRN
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/R5ZPKR5D5NMAAHOXLD334PPNHJQLRNRN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Nika Sommer <nika.sommer@mailbox.org>

[ Upstream commit c739a2a548c84b515bb6a04ade8dfe7d1919961e ]

The firmware of the Minisforum AI X1 leaves the headphone jack detector
reset bit asserted on its ALC245 codec. As a result, pin sense on NID 0x21
always reports the jack as absent.

Enable the existing fixup ALC245_FIXUP_MINISFORUM_JACK_DETECT from
commit 6bd8a57c044f ("ALSA: hda/realtek: Enable jack detection on Minisforum AI X1 Pro")
to the Minisforum AI X1, which requires the same workaround.

Tested on a Minisforum AI X1 (AMD Ryzen 7 255),
using NixOS 26.11.20261014.55bfb4d and kernel 7.2.10.

Signed-off-by: Nika Sommer <nika.sommer@mailbox.org>
Link: https://patch.msgid.link/20261019183226.64985-1-nika.sommer@mailbox.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should be backported to the local tree, which is v7.3.6. It adds
one quirk table entry that turns on an existing workaround for one more
machine, so it falls under the hardware-quirk exception.

**What it fixes:** on the Minisforum AI X1 (PCI subsystem 1f4c:b022),
the firmware leaves the ALC245 codec's headphone-jack-detect reset bit
set. The kernel then always sees the headphone jack as empty, so
plugging in headphones does not switch audio away from the speakers. The
patch adds that subsystem ID to the quirk table so the existing fixup
`ALC245_FIXUP_MINISFORUM_JACK_DETECT` clears the bit at codec init. The
fixup came in with 6bd8a57c044f ("ALSA: hda/realtek: Enable jack
detection on Minisforum AI X1 Pro"), and that commit is in v7.3, so it
is in this tree.

## Phase 1: Commit message
- **1.1** Record: subsystem `ALSA: hda/realtek`; verb "Enable"; adds the
  Minisforum AI X1 to an existing jack-detect quirk.
- **1.2** Record: Signed-off-by from the author (Nika Sommer) and the
  ALSA maintainer (Takashi Iwai); Link to the patch.msgid; no Fixes:,
  Reported-by: or Tested-by: tags, but the body says it was tested on
  the real hardware.
- **1.3** Record: the bug is the jack-detect reset bit left set by
  firmware. The symptom is that pin sense on NID 0x21 always reports the
  jack as absent, so headphones are never detected.
- **1.4** Record: this is a hardware quirk that fixes broken behaviour
  on a specific machine.

## Phase 2: Diff
- **2.1** Record: one file, +1 line, in the `alc269_fixup_tbl[]` quirk
  table.
- **2.2** Record: before, 1f4c:b022 matched no quirk and jack detection
  stayed broken. After, it matches the same fixup as the AI X1 Pro
  (1f4c:b020).
- **2.3** Record: category (h), a hardware workaround (quirk table
  entry).
- **2.4** Record: obviously correct. It only affects machines with
  subsystem 1f4c:b022. The fixup clears a single bit (BIT(15) of
  coefficient 0x4a) at init and keeps the other bits.

## Phase 3: Git history
- **3.1** Record: the fixup function
  `alc245_fixup_minisforum_jack_detect()` is at
  `sound/hda/codecs/realtek/alc269.c:1456`. Its table entry is at line
  7085 and the AI X1 Pro quirk at 8542.
- **3.2** Record: there is no Fixes: tag. The only dependency is
  6bd8a57c044fa, and `git merge-base --is-ancestor` confirms it is in
  HEAD and in v7.3 (not in v7.2).
- **3.3** Record: this is a standalone one-line patch. 1f4c:b022 is not
  already in the table in this tree.
- **3.4** Record: the author is a first-time contributor and the
  maintainer applied the patch.
- **3.5** Record: the only prerequisite, the fixup enum and function, is
  present.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig -a` found a single version (v1), posted
  2026-10-19. Takashi Iwai replied "Applied now. Thanks." with no
  objections.
- **4.2** Record: the patch was sent to the ALSA maintainers (perex,
  tiwai) and linux-sound.
- **4.3–4.5** Record: there is no separate bug report and I did not
  search the stable list. A quirk addition like this does not need
  either.

## Phase 5: Code reach
- Record: the table is used by the standard HDA fixup selection when the
  codec probes. ALC245 (0x10ec0245) is handled by this driver
  (`alc269.c:9535`). The change only takes effect on machines with this
  subsystem ID. It is the same pattern as the AI X1 Pro entry.

## Phase 6: Local tree
- **6.1** Record: `git describe` gives v7.3.6, and the fixup code is
  present.
- **6.2** Record: `git apply --check` applies cleanly at a −162 line
  offset.
- **6.3** Record: there is no existing entry for b022.

## Phase 7: Subsystem
- Record: HDA Realtek codec quirks, a peripheral driver area that is
  very active and gets a steady stream of quirk additions.

## Phase 8: Impact and risk
- Record: it affects Minisforum AI X1 owners, every boot, with no
  special trigger. Failure mode is broken headphone detection, MEDIUM
  severity. Benefit is a working headphone jack on real hardware; risk
  is close to zero (one table line for one subsystem ID).

## Phase 9: Synthesis
- **For:** it is a hardware quirk exception, a one-line fix tested on
  the hardware, uses a fixup already in this tree, applies cleanly, and
  the maintainer applied it.
- **Against:** none.
- **Stable rules:**
  1. Obviously correct and tested: PASS
  2. Fixes a real bug: PASS
  3. Important issue: PASS (quirk exception)
  4. Small: PASS (+1 line)
  5. No new features: PASS
  6. Applies to this tree: PASS

**Verification:**
- [Phase 1] Read the full upstream commit c739a2a548c84 with `git show`.
- [Phase 2] The diff is a single `SND_PCI_QUIRK` line.
- [Phase 3] `grep` found the fixup enum, table entry and function in the
  tree. `git merge-base --is-ancestor` showed 6bd8a57c044fa is in HEAD
  and v7.3 but not v7.2, and that c739a2a548c84 is not yet in HEAD.
- [Phase 4] `b4 dig -a` found a single v1. `b4 mbox` showed the
  maintainer reply "Applied now."
- [Phase 5] ALC245 codec ID is handled by `alc269.c`.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds
  with an offset. `grep` finds no existing b022 entry.
- UNVERIFIED: I did not search the stable list (step 4.5) and did not
  compile. A compile is not needed for a single table entry that uses an
  existing enum value.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index f5a7114675405..2bafd01b29d9b 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8711,6 +8711,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1ee7, 0x2081, "HONOR MRB-XXX M1020", ALC256_FIXUP_HONOR_MRB_XXX_M1020_AUDIO),
 	SND_PCI_QUIRK(0x1f4c, 0xb020, "Minisforum AI X1 Pro",
 		      ALC245_FIXUP_MINISFORUM_JACK_DETECT),
+	SND_PCI_QUIRK(0x1f4c, 0xb022, "Minisforum AI X1", ALC245_FIXUP_MINISFORUM_JACK_DETECT),
 	SND_PCI_QUIRK(0x1f4c, 0xe001, "Minisforum V3 (SE)",
 		      ALC245_FIXUP_MINISFORUM_V3_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1f66, 0x0105, "Ayaneo Portable Game Player", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0

