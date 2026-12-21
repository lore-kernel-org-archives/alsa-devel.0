Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C162F608FD15
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=r0k8Wobr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W15VIm2F
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id AB11060867;
	Mon, 21 Dec 2026 19:00:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz AB11060867
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876065;
	bh=lDMFFCVDz0ugLRp0qzjsegyXRqa/WtvaRkl4SNJcBoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=r0k8Wobrqe0LwSoAm1OD+cl4ckbQoh32cIw7VU8m1VkmsX732CbeJbgXUX/Q4fTK2
	 7hb1XGoVFRz+Gq5b1H+2FB2v+UfyF0lyg/criEIEMt/uBSZS48Ss7Ft25WT+ChBrte
	 TPXdd7neE4FGFHJx8rhboRt+hr3drrZmxlgGLI0Y=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4D2D9F89C4B; Mon, 21 Dec 2026 18:47:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 03D2AF80C81;
	Mon, 21 Dec 2026 18:47:08 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D6B40F89A4C; Mon, 21 Dec 2026 18:47:03 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875222;
	b=OGcDSja08Le3+Vi2KpHXvva8RODvELaSbuBXaj0asYAIa3OsfDUb3xl75oajGnhYlq8R
	 n4FN/BeORSWDlmyVV3/kZvX5c+8qUTNvxoDkhme/Bxv/2Q903Kt+EelACW2w+r/llxPgG
	 es/v7jBSVC2QGy/ZC1Q8nwqYdVA9b04n4akPSf37mHvG1nuIMd/cA9Dbpjsyjr1DGWBgI
	 xl697E4jgXw7G7kPG+XXXvfOeC3akc1C6g5JODHiTmXUzChIOoPrkLe4zxFlbJnfL0yFe
	 kAK1Ip1kIZPYSNt/cL3Bwi78Mt2yJLBgZpRi9CoiCyodGknzbhinS/aj5tSS2SqDQfA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875222;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=lDMFFCVDz0ugLRp0qzjsegyXRqa/WtvaRkl4SNJcBoU=;
	b=eThDjMEReDg8KSB+HaXQx8ZBnQqm1hHfmAGO7mf8iRFpKkH2VXHzrAUeS22cHWbfocFf
	 ImDorjLMxsFaWj7nE5GMvgwgWgq/ZEiPELTRCKDY/5s3o2xD7fw5uxQ6YNLOv4sBnRmYU
	 epVmThAarpXxLdKz3w6PE9iHvJ4mQzgp902Y1Uvg1OK3knEhLo4q+g6dGTm3vOicpOUq8
	 pL81WF6TkbkJVbgeJ6WMyw1/ulaAAU3axE/CkuIqEa2mbVwBnR0l3hpiDOgdHYYcjOThu
	 m9S3ISlN/HDfZ/VSGPff1Mi4+bRpLXDtYcAqjtbEghI7eNuFXB3qNfa1IDcwXL5wmkA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=W15VIm2F;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 96B53F89A47
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:47:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 96B53F89A47
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=W15VIm2F
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C3594010D;
	Mon, 21 Dec 2026 17:46:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3FA1F00AE9;
	Mon, 21 Dec 2026 17:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875219;
	bh=vkFZxBIsEHKMY5UH/bd0UXu5CLVA7wwrjAJ91l7lr+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W15VIm2FFOfq4g3VfFuxzVEEAqVUA2bleKwTeosMxV09pCfD7NRiSE2t8BmeRd2y9
	 tbuiX/hh+0jobN/5ho5hyiFCAv6THwa6BtpOb+9yF7y409V7q3hlxq4rgJwavhLJK/
	 7O44BopJdadpkozDrLYyr0J4D7fDuk75c0prs5EDZ5GDyYPs0dakjYvfdU4sAdPxXF
	 AmeKM0JAlVENRro4GTpnNAflHSUYd69jJbebrROlNxcYznImDk1t5fJ8dyKSEJQucx
	 v1mbZUe53Umz6XjPA6pdczPQ5oZ0vOXVNMVVwpodsHmQQnaVTBFFJsbQXcoSX2uyKp
	 so34wjsT+elQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sven Jans <skbotnl@disroot.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: cs35l41: Support HP OmniBook 7
 Laptop 16-bh0xxx
Date: Mon, 21 Dec 2026 12:06:59 -0500
Message-ID: <20261221171316.1184659-1104-sashal@kernel.org>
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
Message-ID-Hash: TDQ7WH43QCPVCZ7QI4Q6DP3KERSDND5M
X-Message-ID-Hash: TDQ7WH43QCPVCZ7QI4Q6DP3KERSDND5M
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TDQ7WH43QCPVCZ7QI4Q6DP3KERSDND5M/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Sven Jans <skbotnl@disroot.org>

[ Upstream commit e72cc359a603d57ff3dd257404c551cb473f968e ]

The laptop has a malformed _DSD which causes the cirrus,dev-index
property to fail to parse, so it needs to be supported using the
configuration table.

Signed-off-by: Sven Jans <skbotnl@disroot.org>
Link: https://patch.msgid.link/20260824142209.4945-1-skbotnl@disroot.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I couldn't delete one scratch directory, `/tmp/e72-chain`: the safety
check blocked it because it was the shell's working directory at the
time. It only holds a copy of `cs35l41_hda_property.c` and five patch
files, so you can remove it yourself.

## Verdict: YES for v7.3.6, but only together with the two later commits
that correct this laptop's boost value

The commit (upstream e72cc359a603d, in v7.4-rc1) adds a quirk-table
entry that makes the speaker amplifiers work on one HP laptop. As
committed, it sets the amplifier's peak boost current limit to 4500 mA,
which the chip vendor (Cirrus) later called wrong. Two later upstream
commits lower it, first to 4000 and then to 3500 mA. Neither has a
Fixes: tag, so a Fixes: scan won't pull them in. They need to be queued
explicitly in this order:

1. e72cc359a603d (this commit)
2. 85ef6509bfc1e ("Add support for HP OmniBook 7 14-hg0xxx", context
   only)
3. fd86c06ad6147 ("Add support for HP OmniBook 7 Laptop 16-ay0xxx",
   context only)
4. e0f6c0c60adc7 ("Override malformed _DSD properties for various
   laptops", sets 4000 mA)
5. 2aa774d278af7 ("Correct Boost values for several laptops with
   overridden ACPI", sets 3500 mA)

All five only add or change table rows, and they apply cleanly in that
order on v7.3.6.

## Phase 1: Commit message
- **1.1** Subsystem `ALSA: hda: cs35l41`. Verb "Support". It adds a
  quirk entry for the HP OmniBook 7 Laptop 16-bh0xxx (subsystem ID
  103C8E60).
- **1.2** Tags: author Sven Jans; Link to the v3 submission
  (20260824142209.4945-1-skbotnl@disroot.org); merged by Takashi Iwai,
  the ALSA maintainer. No Reported-by, Tested-by or Fixes.
- **1.3** The laptop's ACPI `_DSD` is malformed, so reading `cirrus,dev-
  index` fails and the amplifier driver won't probe. The fix supplies
  the configuration from the driver's table instead.
- **1.4** This is not a disguised fix. It is a plain hardware quirk.

## Phase 2: Diff
- **2.1** One file, two lines added: one row in `cs35l41_config_table[]`
  and one in `cs35l41_prop_model_table[]`.
- **2.2** Before: `cs35l41_add_dsd_properties()` finds no match and
  probing falls back to reading the broken `_DSD`, which fails with
  -EINVAL ("Platform not supported"). After: the table matches HID
  CSC3551 with subsystem ID 103C8E60, `generic_dsd_config()` supplies
  the settings, and the amplifiers probe.
- **2.3** Category (h): hardware quirk table entry.
- **2.4** The match is limited to this one subsystem ID. The weak point
  is the data itself: `boost_peak_milliamp = 4500` becomes `bst_ipk`.
  Cirrus's Stefan Binding said on v1 "I don't think some of the values
  in the table are correct either", and upstream corrected the value
  twice (to 4000, then 3500).

## Phase 3: Git history
- **3.1** The table and the property path have been in the tree for a
  long time. The newest commit to this file in v7.3.6 is 6485da8579e2b.
  103C8E60 is absent from v7.3.6.
- **3.2** There is no Fixes: tag. The bug is in the laptop firmware, not
  in a kernel commit.
- **3.3** In mainline after this commit: 85ef6509bfc1e and fd86c06ad6147
  (other OmniBook rows), e0f6c0c60adc7 (overrides for 10 HP laptops,
  including 103C8E60 at 4000 mA) and 2aa774d278af7 (103C8E60 at 3500 mA,
  in v7.4-rc5). None of these is in v7.3.6.
- **3.4** The author is an outside contributor and owner of the affected
  laptop. Cirrus wrote the corrections.
- **3.5** The commit applies on its own (`git apply --check` passes,
  hunk 2 at offset -30). The corrections need it, plus the two OmniBook
  rows as context.

## Phase 4: Mailing list
- **4.1** Versions v1 (2026-05-06), v2 (2026-07-09), v3 (2026-08-17) and
  a v3 resend (2026-08-24); the resend is the applied version. Cirrus
  confirmed the firmware is malformed. On v3 they said they were
  "awaiting confirmation of the correct settings". On 2026-10-16 Takashi
  took the patch for 7.4-rc1 after a long wait: "If this is really
  breaking something, let me know. We'll fix up again before 7.4
  release." The author then said that, as far as he remembers, the
  Windows driver uses 3850 mA, while his malformed `_DSD` specifies
  4500.
- **4.2** Cirrus (Stefan Binding) and Takashi were both on the thread.
- **4.3** Multiple users have this laptop and hit the bug: the author
  (bugzilla 221479), Yufan Kuang (a duplicate patch), and Jon Harrison
  on 7.2.5 ("Failed property cirrus,dev-index: -22 … Platform not
  supported … speakers only play through the Realtek fallback and are
  very quiet").
- **4.4** The commit is standalone. The value corrections came in
  e0f6c0c60adc7 and 2aa774d278af7.
- **4.5** None of the five commits is in `~/stable-queue` (queue-7.3 or
  releases/7.3.*). I found no stable discussion.

## Phase 5: Code
- **5.1–5.3** Call path: `cs35l41_hda_read_acpi()` →
  `cs35l41_add_dsd_properties()` → `generic_dsd_config()`, which sets
  `hw_cfg->bst_ipk`. `cs35l41_boost_config()` accepts 1600–4500 mA, so
  4500 is accepted.
- **5.4** It runs at device probe, and only on machines with this
  subsystem ID.
- **5.5** The same pattern (malformed HP `_DSD` overridden from the
  table) applies to the 10 laptops in e0f6c0c60adc7.

## Phase 6: This tree (v7.3.6)
- **6.1** The file and driver path exist. Without the entry, these
  laptops get no amplifier audio in this tree.
- **6.2** The commit applies cleanly, and the five-commit chain applies
  cleanly on v7.3.6's copy of the file, ending with 103C8E60 at 3500 mA.
- **6.3** No other fix for 103C8E60 is in the tree.

## Phase 7: Subsystem
- **7.1** HDA side-codec driver (cs35l41). Peripheral importance, but
  these amplifiers are on many current HP and ASUS laptops.
- **7.2** The quirk table changes often.

## Phase 8: Impact and risk
- **8.1** Only owners of the OmniBook 7 16-bh0xxx are affected.
- **8.2** It triggers on every boot of those machines.
- **8.3** Internal speakers are near-useless: only the quiet Realtek
  path plays. Severity medium; nothing crashes.
- **8.4** Benefit: working speakers on a current laptop. Risk: the table
  entry itself is very low risk, but the 4500 mA value is one Cirrus
  called wrong. I could not confirm whether that value can harm the
  hardware, and the author reported no problems at full volume. Taking
  the corrections removes the concern.

## Phase 9: Decision
- **9.1** For: a quirk that makes existing hardware work, several
  affected users, two lines, maintainer-merged, applies cleanly.
  Against: the committed boost value is wrong by the vendor's later
  finding, and the corrections lack Fixes: tags.
- **9.2** Stable rules:
  1. Correct: PASS for the code; the value is wrong on its own and fixed
     by the follow-ups.
  2. Real bug: PASS.
  3. Important: PASS, as a hardware quirk exception.
  4. Small: PASS (2 lines).
  5. No new feature: PASS.
  6. Applies: PASS.
- **9.3** Exception category: hardware quirk.
- **9.4** YES, with the follow-ups listed at the top. If it is queued
  alone, v7.3.y would ship a 4500 mA peak current limit that Cirrus has
  since replaced with 3500.

## Verification
- [Phase 1] Read the full message with `git show e72cc359a603d`: only
  author, Link and Takashi's SoB tags.
- [Phase 2] Read the diff: two rows added for 103C8E60, boost 4500 mA.
- [Phase 3] `git describe HEAD` gives v7.3.6. 103C8E60 is not in HEAD.
  `git merge-base --is-ancestor` shows e72cc359a603d, 85ef6509bfc1e,
  fd86c06ad6147, e0f6c0c60adc7 and 2aa774d278af7 are all absent from
  HEAD.
- [Phase 3] `git show e0f6c0c60adc7`: 103C8E60 goes from 4500 to 4000.
  `git show 2aa774d278af7`: 103C8E60 goes from 4000 to 3500, described
  as "incorrect Peak Boost values".
- [Phase 3] `git log 6485da8579e2b..origin/master` on the file lists
  every mainline change after v7.3.6.
- [Phase 4] `b4 dig -a` and `-w`, plus `lei q` on the author and the
  duplicate patch: read every reply from Cirrus, Takashi, the author and
  the users quoted above.
- [Phase 4] grep of `~/stable-queue` queue-7.3 and releases/7.3.*: none
  of the five commits is there.
- [Phase 5] `cs35l41_hda.c:1938` calls `cs35l41_add_dsd_properties()`
  before parsing `_DSD`. `cs35l41_hda_property.c:353` sets `bst_ipk`.
  `cs35l41-lib.c:1034` checks the 1600–4500 range.
- [Phase 6] `git apply --check` of the candidate on v7.3.6 passes. The
  five-commit chain applied in sequence to v7.3.6's file succeeds and
  ends at 3500 mA for 103C8E60.
- Unverified: whether 4500 mA actually risks harming this laptop's
  hardware. No upstream message says it does.
- Unverified: bugzilla 221479 and 221185 were not opened.

**YES**

 sound/hda/codecs/side-codecs/cs35l41_hda_property.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
index 272421d1bc8bf..5c390ffbe74c9 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
@@ -85,6 +85,7 @@ static const struct cs35l41_config cs35l41_config_table[] = {
 	{ "103C8C51", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDD", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDE", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
+	{ "103C8E60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
 	{ "104312AF", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 1, 2, 0, 1000, 4500, 24 },
 	{ "10431433", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
 	{ "10431463", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
@@ -541,6 +542,7 @@ static const struct cs35l41_prop_model cs35l41_prop_model_table[] = {
 	{ "CSC3551", "103C8C6A", hp_i2c_int_2amp_dual_spkid },
 	{ "CSC3551", "103C8CDD", generic_dsd_config },
 	{ "CSC3551", "103C8CDE", generic_dsd_config },
+	{ "CSC3551", "103C8E60", generic_dsd_config },
 	{ "CSC3551", "104312AF", generic_dsd_config },
 	{ "CSC3551", "10431433", generic_dsd_config },
 	{ "CSC3551", "10431463", generic_dsd_config },
-- 
2.53.0

