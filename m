Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E0B61A5DBB
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mXrmiS5o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBAQSM6h
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9E5D2605B3;
	Mon, 21 Dec 2026 18:48:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9E5D2605B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875345;
	bh=Nhaoz6JGmWLKEoX8fblrHSYYdItT4HlgrdOFYRq1CVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mXrmiS5oTWd1cxTIM4icZkQPln1Gy2IvukwEeXZLFB1rTRbJKATegG7Sfol5LqeXU
	 Q21Ais/Mb4UNpIdWSpmJV71kBPAXLSBFvt34sXBiH4Rj1CACIyw0CmfTMf7RNM1xMe
	 lLobisCPGyKfcZFHiHDK1bPepU7SYypN/7SIdJaE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A25B3F896AA; Mon, 21 Dec 2026 18:38:02 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 67313F8962D;
	Mon, 21 Dec 2026 18:38:02 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 93C7BF89622; Mon, 21 Dec 2026 18:37:56 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874675;
	b=Wp5ig3GlfOUrJiGVRuPfS243S7fu02Y/WVJ23Juu2syPrcejl+Kawl4Pzg0mDlnt/4H2
	 rDZrtipe75dYirLoEmnApwpAz56DrwEKFq8AFI/6ZA1meNtu4X/kUpFh6aZmLmdXQ/KNv
	 YovJ3lOVEYGznXxlzQpMQG+dX4L6fAU1SuJN563JR90KLm9z9vGmXCgaMdINBVbjvn4T8
	 A8aAiBfMTZMnRMj+g7iAciiCaMEU9RYJ2yHLHSLXGgS1N7mrQ2gqhFZhix5wst3qYLVLN
	 qnurkNFt4jblK5c66bzV9nSu8a9vz/EPbMR2dnN2T3xl4lHQX4IqpzGpBNEqkP/5Czg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874675;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Nhaoz6JGmWLKEoX8fblrHSYYdItT4HlgrdOFYRq1CVg=;
	b=mNz1kZX9fcqSjzWrBlRiY4jbiyMJhyhRqsQXK3wtotJO/VWOvNoGth2LzCBUVDJgtIJL
	 8RwF9So0375PMvCkhEQfqXnTXXE1aDtN7G4wi4gBAHn3zNLxagkfRKnOrR5PbSDuYhP28
	 aAtGrCiXcROvkB3VCHScTMVvJcDr1EfIjJ7pQWU12w1RceT/WGGWU3mGDycmyMZAMcf/z
	 2+TG0k23BPtbIQ1LG2u0YHEVPtwlFB5qmtGtXw3NuGgtK+Ctq87K2icO8RLMMCpma3z5z
	 OA3qAAvGn6rdca01XNvkfPlU7h6BPte9IUdrlTDyqENLPPCFFacHBsckKDDS0sZDRRw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DBAQSM6h;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8D1E9F80C0B
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:37:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8D1E9F80C0B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DBAQSM6h
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC68E625B3;
	Mon, 21 Dec 2026 17:37:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718721F000DD;
	Mon, 21 Dec 2026 17:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874673;
	bh=MLsYFLUIj42ZfxEvBcEjpFirTeJu7cW0M4vXef0/5Lk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DBAQSM6huPs2nN+7+ndgCW+8VJ3rcBXCb3Er+USFQHB9GJItszN2VUo5ZPHfcoqH9
	 zOIi+ZyHs4H+/KdstxEIVbJrJYMQq+sI9IvYWEvslUJWKlkY1BEUCXbX9Sso3BMuIz
	 PWmjtfkHAN7UWhWXFfFN7kHcNv1vzEXVGNHcDFzUwT4iF9ymAFwQmXQ1mFX9jMJg9O
	 juUc5QwwrXU2ib843KGxw7I/+SG6CaBd+iXZaSBrOACTNDiaznr+Cpqi/W6f0alXMu
	 ozp6l3MhTOCrFKLrCddCpuuqBA4ktSlefQZs6nRxgzSVCO3LIgaX20sgqbb4zpLj9l
	 ONlh1sU8tQiag==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: amd: yc: Add DMI quirk for MSI Alpha 17
 C7VF
Date: Mon, 21 Dec 2026 12:01:54 -0500
Message-ID: <20261221171316.1184659-799-sashal@kernel.org>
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
Message-ID-Hash: FILUTVZ72SYPIS6TBH542LS36GFZBFBR
X-Message-ID-Hash: FILUTVZ72SYPIS6TBH542LS36GFZBFBR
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FILUTVZ72SYPIS6TBH542LS36GFZBFBR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit fcea06d4598ed7072dc201bd659a2f253a514fb6 ]

The DMIC does not work on the MSI Alpha 17 C7VF because the ACP6x
machine driver lacks a matching DMI quirk. Add the DMI entry so the
driver binds correctly and the DMIC is functional.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222112
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261016124030.664895-1-zhangheng@kylinos.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: ASoC: amd: yc: Add DMI quirk for MSI Alpha 17 C7VF
(upstream fcea06d4598ed)

### Phase 1: Commit message
- **1.1** Subsystem `ASoC: amd: yc`. Verb "Add". The patch adds a DMI
  quirk so the internal digital microphone (DMIC) works on the MSI Alpha
  17 C7VF.
- **1.2** Tags:
  - `Closes:` bugzilla.kernel.org #222112, a user-filed report.
  - Author Zhang Heng (Kylin), with a Signed-off-by.
  - Applied by Mark Brown, the ASoC maintainer.
  - `Link:` to patch.msgid.
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable tags (missing
    Fixes:/Cc: stable is expected for these candidates).
- **1.3** Bug: the laptop's internal microphone does not work, because
  the ACP6x machine driver only binds through a DMI match on this
  machine. Symptom: no internal mic.
- **1.4** This is a hardware quirk addition, not a hidden fix.

### Phase 2: Diff
- **2.1** One file, +7/-0, one new entry in the `yc_acp_quirk_table[]`
  initializer.
- **2.2** Before: `dmi_first_match()` finds nothing for this machine. If
  ACPI does not set the driver data either, `acp6x_probe()` returns
  -ENODEV. After: the entry sets `acp6x_card` as driver data and the
  card registers.
- **2.3** Category (h): DMI quirk table entry.
- **2.4** The change is obviously correct. It is the same shape as the
  dozens of entries around it, and the same as the sibling "Bravo 15
  C7VF" entry. It only takes effect when both the board vendor and the
  product name match. Regression risk is close to zero.

### Phase 3: Git history
- **3.1** The quirk table and probe logic have been in the tree since
  v5.x. The neighbouring MSI entries come from c6dce23ec993f (Bravo 15
  C7VF, v6.8) and 0e60d96616640 (Bravo 15 C7VE, in this tree).
- **3.2** No Fixes: tag. This is a quirk addition.
- **3.3** The file sees steady quirk additions, and many are already in
  7.3.y (b2249e3dd6050, d0cb7a7b2a490, d395e1b62d969, …). The patch is
  standalone.
- **3.4** The same author also wrote the sibling quirks 5195b34346115
  (Crosshair A17), 9080b18ad561a and dfab155ecc7b2. None of them is a
  prerequisite.
- **3.5** No dependencies. `git apply --check` of the upstream patch on
  v7.3.6 succeeds cleanly. The context in the shown diff includes the
  Crosshair A17 entry, which this tree lacks, but that is outside the
  3-line patch context.

### Phase 4: Mailing list
- **4.1** `b4 dig -a`: a single v1 posted on 2026-10-16. A b4-ty
  "applied" reply from the maintainer was found. No NAKs were seen.
- **4.2** Applied by Mark Brown, the ASoC maintainer.
- **4.3** The bug is in bugzilla #222112. I did not fetch it
  (UNVERIFIED), and the verdict does not depend on it.
- **4.4/4.5** Standalone single patch. No stable-specific discussion was
  checked.

### Phase 5: Semantics
- **5.1–5.4** `acp6x_probe()` calls
  `dmi_first_match(yc_acp_quirk_table)` (line 979). If it gets a match,
  it sets driver data and calls `devm_snd_soc_register_card()`. If not,
  and ACPI did not provide a card, it returns -ENODEV. This runs once at
  platform device probe.
- **5.5** There is no existing "Alpha" entry, so no substring match
  already covers this machine. The same pattern is used for many other
  MSI Ryzen 7000-series laptops.

### Phase 6: Local tree
- **6.1** The tree is v7.3.6. The table and probe code are present.
- **6.2** The patch applies cleanly (verified).
- **6.3** The quirk is not already here.

### Phase 7: Subsystem
The AMD ACP6x (Yellow Carp/Rembrandt) audio machine driver is a
peripheral, laptop-specific driver. It is under active maintenance,
mostly through quirk additions.

### Phase 8: Impact and risk
- **Affected users:** owners of the MSI Alpha 17 C7VF.
- **Trigger:** every boot on that laptop.
- **Failure:** the internal mic does not work at all. That is a
  functional hardware failure with medium severity.
- **Benefit:** high for the affected users.
- **Risk:** essentially zero. The change is a 7-line data-only table
  entry matched on an exact vendor and product name.

### Phase 9: Synthesis
- **For:** this is a standard hardware quirk (an exception category), it
  has a user bug report, the maintainer applied it, it applies cleanly,
  and similar entries are routinely backported to 7.3.y.
- **Against:** none.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (bugzilla report).
  3. Important: PASS, under the hardware-quirk exception (a broken mic).
  4. Small: PASS (+7 lines).
  5. No new API: PASS.
  6. Applies: PASS.

### Verification
- [Phase 1] Read the upstream commit fcea06d4598ed. Tags are Closes:
  bugzilla 222112 and the SoBs of Zhang Heng and Mark Brown.
- [Phase 2] The diff adds one DMI entry to `yc_acp_quirk_table`, +7
  lines.
- [Phase 3] `git blame` shows the adjacent MSI entries come from
  c6dce23ec993f (v6.8) and 0e60d96616640 (in tree). `git log` shows
  frequent quirk additions to this file in 7.3.y.
- [Phase 3] 5195b34346115 and cadc502ad7ec4 are not in the tree, and
  neither is needed.
- [Phase 4] `b4 dig -c fcea06d4598ed -a` found a single v1 with a b4-ty
  applied reply.
- [Phase 5] Read `acp6x_probe()`. The DMI match decides whether the card
  registers when ACPI does not provide it.
- [Phase 5] `grep` finds no existing "Alpha" or matching entry in the
  table.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` of the
  upstream patch: clean.
- UNVERIFIED: the contents of bugzilla #222112 (not fetched).

This is a trivial, data-only DMI quirk that makes the internal mic work
on an existing laptop supported by an existing driver. It falls in the
hardware-quirk exception and applies cleanly to this tree.

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 81124d0a0e5aa..4a5a05877ce67 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -535,6 +535,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Bravo 15 C7VF"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Alpha 17 C7VF"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

