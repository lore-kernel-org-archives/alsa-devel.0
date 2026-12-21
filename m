Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40448608ECB7
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=LAPOo/93;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL3Mcd7A
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id ACB4F6028B;
	Mon, 21 Dec 2026 18:27:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz ACB4F6028B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874034;
	bh=XVNWQC1zrL+uHXX+97NiRWteYtdyHGQdnG/XWRcqrzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=LAPOo/935HdpDvGpurQwYvzUj0MajiLpxPBbOuNTqXrpwa4sms82MkrYAb/B6ftkC
	 X6iEvVIkbfrNeoNN2B2PY+JK525mB3tg/lfDqKzEIb4FoYwZLtHh6aLwQ79RSXGkYC
	 Pbp/gytpnQLhQF3LyaV1ge8F9MdSNL3dgYBz7A+I=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D5DB2F8973E; Mon, 21 Dec 2026 18:23:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7FB88F8973C;
	Mon, 21 Dec 2026 18:23:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 934B4F896DA; Mon, 21 Dec 2026 18:22:55 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873773;
	b=C8aSoowc5Pa40D+Fbvvo5dJ5dyjfQAHupQUT3MG+IMW75MMvUEGJ3wB6R2jOYWaAe8JK
	 or3lc/e9wf5BpQCU7RX3Bxb2/8EUmXtPXlNjSCdJ9Fv1M48SG9iMu581RE5+Ete5EA/DF
	 UkmqxryhEY15gBPC43Aa3xCG4s18R3QD64FubqI1+PSuvs7N5ZltrBGcqXU4yJMIAYbKj
	 upGmcASthA2JcKlLHICoIVMjpk2AW6A/B5oM7knVuEOv45EuALOW1tq298OAV3Hx4vhap
	 ElL2Ic6Q0JMjwa4BNV173OGGrS9HIYqh77BzceVB8M7/I4DR28HcY06WJXxM+dS8btg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873773;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=XVNWQC1zrL+uHXX+97NiRWteYtdyHGQdnG/XWRcqrzw=;
	b=Jrpmtz591qhnD6p65H2cQRJli+2AEQ+sGKhINKaSEGhs0P0KhadQAanqlCnoOEjWYlky
	 WM2BGjzfeRi43sGc75lU14pJkY74p2hy+97BBZopJ27bXtfjWahf6U9HWWj3pX1orBGov
	 CF1o8pz8ASrS6ZZNujljplW05UGWqYemykRYtXpkKV0p4QQgpZ6E2UYy5aLoYiykT1jqc
	 pRd4k3xCrzvqM3LepQui4UdQmR33MP9efRcpmC+9DPH4Bw6kQQYHY9CfynWaqfe00yLHf
	 4LdeNjHHR65fcP7SeuYUJT1ykXV9EmfOWQMh8K/StnFRjr0WurUIPioVhEtfu/BuQXQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=AL3Mcd7A;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D85D8F80C07
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:22:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D85D8F80C07
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=AL3Mcd7A
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C01745324;
	Mon, 21 Dec 2026 17:22:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8891F008B5;
	Mon, 21 Dec 2026 17:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873770;
	bh=k2rVCJqVF/jZPEIFacDE57WqZZjMqssbJrcpyHA3tlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AL3Mcd7A2g0+Jv1EBazxbb+XRhlZ3izu2fQHnUP5g6D7jp3q1bciZk1Uq5iH4vP/N
	 lu1l2jaPrf3otJLIgJ8ygZhsUSCKEOfQpSEe64umDC8VDtfV0Ns85EFc7UpSIdcJyw
	 4hXT7idtbyZTfRIPJZHOSJhR71lkXghdXOcplR9CJF8wSgb6FtqmePtHvTn5G+r74U
	 zCJqPC4O7iMK4TyMFbgsqjrxMpevN4iTD+7X4gBCLryLtM0goL8LTR7k0ogiuJwcDn
	 VIBc9qOTSQw5nJrtEsPq83O63HjZmtRp49sdbDr9DvdAUbaU0tg6MaRPq6/+9SabZv
	 iqKEx5UtqbkxQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shahab Ghodsi <shahab16774@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add quirk for ASUS
 ExpertBook B3402FVA
Date: Mon, 21 Dec 2026 11:53:48 -0500
Message-ID: <20261221171316.1184659-313-sashal@kernel.org>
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
Message-ID-Hash: DI2BVCULHX6QYAACHJ6TU2D4IVIWK7DA
X-Message-ID-Hash: DI2BVCULHX6QYAACHJ6TU2D4IVIWK7DA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DI2BVCULHX6QYAACHJ6TU2D4IVIWK7DA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Shahab Ghodsi <shahab16774@gmail.com>

[ Upstream commit 9a8b6b459e3a0e677cec7c0cab18602b6f3bba45 ]

The ASUS ExpertBook B3402FVA (PCI SSID 1043:1e03) uses an ALC256
codec. Headphone output is extremely quiet and distorted, with only
the loudest parts audible. The BIOS does not enable the headphone
depop circuit.

Reuse ALC256_FIXUP_ASUS_HPE, which sets COEF 0x0f to 0x7778 to
enable the headphone depop circuit. This fixup is already used for
the ASUS TM420 and B1400CEPE.

The COEF write was verified manually with hda-verb on this machine;
headphones become loud and clear. The chained pin change on 0x19 was
also applied manually; the headset microphone worked before and after,
and audio playback was unaffected.

Closes: https://github.com/thesofproject/linux/issues/5996
Signed-off-by: Shahab Ghodsi <shahab16774@gmail.com>
Link: https://patch.msgid.link/20261022090149.304576-1-shahab16774@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a one-line hardware quirk for an existing driver, and it applies
cleanly to this tree (v7.3.6). It should be backported.

**Phase 1: Commit message**
- Step 1.1 Record: subsystem `ALSA: hda/realtek`. Verb "Add quirk".
  Purpose: enable the headphone depop circuit on the ASUS ExpertBook
  B3402FVA (PCI SSID 1043:1e03, ALC256).
- Step 1.2 Record: `Closes:` points to
  github.com/thesofproject/linux/issues/5996, a user bug report. `Link:`
  is the patch.msgid.link submission. SoBs are from the author (Shahab
  Ghodsi) and the subsystem maintainer (Takashi Iwai). There are no
  Fixes:, Reported-by:, Tested-by: or Cc: stable tags.
- Step 1.3 Record: headphone output is "extremely quiet and distorted,
  with only the loudest parts audible" because the BIOS leaves the depop
  circuit off. The author tested it on the machine with hda-verb: the
  COEF write made the headphones loud and clear, and the chained pin
  change to 0x19 left the headset mic working.
- Step 1.4 Record: not a disguised fix. It is an explicit hardware quirk
  for a broken device.

**Phase 2: Diff**
- Step 2.1 Record: one line added to `alc269_fixup_tbl[]` in
  `sound/hda/codecs/realtek/alc269.c`. No code logic changes.
- Step 2.2 Record: before, SSID 1043:1e03 matched no entry, so
  headphones stayed in the broken state. After, it picks
  `ALC256_FIXUP_ASUS_HPE`.
- Step 2.3 Record: category (h), hardware workaround through a quirk
  table entry.
- Step 2.4 Record: the fix is obviously correct. Only machines with this
  exact SSID are affected. The fixup it reuses is already in production
  use for the TM420 and the B1400CEPE.

**Phase 3: Git history**
- Step 3.1 Record: the fixup has been in the tree since ef9ce66fab959
  ("Enable headphone for ASUS TM420"). 5de3b9430221b (B1400CEPE) added
  the second user. 6014e9021b28e moved the file to `sound/hda/codecs/`.
- Step 3.2 Record: no Fixes: tag. It is an enablement quirk, not a
  regression fix.
- Step 3.3 Record: the patch is standalone. Recent file history is other
  independent quirk additions.
- Step 3.4 Record: the author is an outside contributor. Takashi Iwai,
  the subsystem maintainer, applied it.
- Step 3.5 Record: needs only `ALC256_FIXUP_ASUS_HPE` and its chain
  target `ALC294_FIXUP_ASUS_HEADSET_MIC` → `ALC269_FIXUP_HEADSET_MIC`.
  All of these exist in this tree.

**Phase 4: Mailing list**
- Step 4.1 Record: `b4 dig` found the single v1 submission at
  20261022090149.304576-1-shahab16774@gmail.com. The only reply is
  Takashi Iwai's "Applied now. Thanks." There were no objections and no
  later revisions.
- Step 4.2 Record: the subsystem maintainer handled and applied it.
- Step 4.3 Record: I did not fetch the SOF GitHub issue. The commit
  message itself describes the symptom and the on-hardware test.
- Step 4.4 Record: not part of a series.
- Step 4.5 Record: I did not search the stable list. Nothing suggests it
  was considered and rejected.

**Phase 5: Code semantics**
- Steps 5.1–5.5 Record: no functions change, only table data. The quirk
  table is read once at codec probe by the HDA fixup-pick code, and only
  a matching subsystem ID applies it. Same pattern as dozens of
  neighbouring ASUS entries.

**Phase 6: Local tree**
- Step 6.1 Record: the tree is v7.3.6. The file, the fixup (line 6423)
  and both existing users (0x1982 at line 8021, 0x1d4e at line 8050) are
  present. 0x1043/0x1e03 has no entry, so no duplicate SSID conflict.
- Step 6.2 Record: `git apply --check` of upstream 9a8b6b459e3a0
  succeeds: "Hunk #1 succeeded at 8052 (offset -171 lines)".
- Step 6.3 Record: no other fix for this machine is present.

**Phase 7: Subsystem**
- Step 7.1 Record: ALSA HDA Realtek codec driver. Peripheral
  criticality, but very widely used on laptops.
- Step 7.2 Record: very active. Quirk additions are routinely taken into
  stable.

**Phase 8: Impact and risk**
- Step 8.1 Record: affects only owners of the ASUS ExpertBook B3402FVA.
- Step 8.2 Record: triggered every time headphones are used on that
  laptop.
- Step 8.3 Record: headphone audio is effectively unusable. Severity
  MEDIUM, but a real broken-hardware problem.
- Step 8.4 Record: high benefit for affected users. Risk is close to
  zero: one table line, matched by exact SSID, reusing an existing
  fixup.

**Phase 9: Synthesis**
- Step 9.1 Record:
  - For: a hardware quirk class that stable explicitly accepts, tested
    on real hardware, applied by the maintainer, one line, clean apply,
    all dependencies present.
  - Against: none.
- Step 9.2 Record:
  1. Obviously correct and tested: PASS (one line; hardware-verified
     with hda-verb).
  2. Fixes a real bug: PASS (user report, broken headphones).
  3. Important issue: PASS under the quirk exception (device unusable
     without it).
  4. Small and contained: PASS (+1 line).
  5. No new features or APIs: PASS.
  6. Applies to the local tree: PASS.
- Step 9.3 Record: hardware quirk/workaround exception (HDA codec
  quirk).
- Step 9.4 Record: YES.

**Verification**
- [Phase 1] `git show 9a8b6b459e3a0`: confirmed the tags and body.
  Upstream it is in v7.4-rc1 (`git describe --contains` gives
  v7.4-rc1~7^2~19).
- [Phase 2] The diff is a single `SND_PCI_QUIRK(0x1043, 0x1e03, …,
  ALC256_FIXUP_ASUS_HPE)` line.
- [Phase 3] `git log -S ALC256_FIXUP_ASUS_HPE`: introduced by
  ef9ce66fab959, extended by 5de3b9430221b, moved by 6014e9021b28e.
- [Phase 3] Read the local fixup definition (COEF 0x0f = 0x7778, chained
  to ALC294_FIXUP_ASUS_HEADSET_MIC, which sets pin 0x19 = 0x01a1103c).
- [Phase 4] `b4 dig -a`: only v1 exists. `b4 dig -m`: the thread holds
  the patch plus Takashi Iwai's "Applied now. Thanks."
- [Phase 6] `git describe HEAD` gives v7.3.6. grep shows no existing
  1043:1e03 entry. `git apply --check` is clean.
- UNVERIFIED: I did not read the SOF GitHub issue #5996. The decision
  relies on the commit message's description and the maintainer's
  acceptance.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 847919b62d328..0f72a19ed1c3e 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8210,6 +8210,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1043, 0x1df3, "ASUS UM5606WA", ALC294_FIXUP_BASS_SPEAKER_15),
 	SND_PCI_QUIRK(0x1043, 0x1264, "ASUS UM5606KA", ALC294_FIXUP_BASS_SPEAKER_15),
 	SND_PCI_QUIRK(0x1043, 0x1e02, "ASUS UX3402ZA", ALC245_FIXUP_CS35L41_SPI_2),
+	SND_PCI_QUIRK(0x1043, 0x1e03, "ASUS ExpertBook B3402FVA", ALC256_FIXUP_ASUS_HPE),
 	SND_PCI_QUIRK(0x1043, 0x1e10, "ASUS VivoBook X507UAR", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1e3e, "ASUS VivoBook M515DA/X515DAP", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1e11, "ASUS Zephyrus G15", ALC289_FIXUP_ASUS_GA502),
-- 
2.53.0

