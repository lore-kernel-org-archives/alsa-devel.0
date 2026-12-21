Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58976076886
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=R0UJ3VC+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ogz/rFxz
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4CC5C6064F;
	Mon, 21 Dec 2026 18:52:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4CC5C6064F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875547;
	bh=etYPrLliRXIeyT91jAi1nGGRHoOGUPoAAZsHKMlaIkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=R0UJ3VC+6rsTxRONl4dp7qSauIYXmHh6qqpHuSoapqldeYj/CQJRKw7OoLdQtc6L/
	 1scibSrtvfQYdYjMguUoWm2CfL4O/Yt3BdqMbxku4Fp9nKa46dsDVEQgf7W2rc349p
	 AJFff45ZHaXFSlw5548z1LMLTiE8GQgZtBm8Te4M=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 64EF1F89940; Mon, 21 Dec 2026 18:41:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 05F94F897C9;
	Mon, 21 Dec 2026 18:41:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D2F60F89925; Mon, 21 Dec 2026 18:41:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874884;
	b=dRqChQf6zQUsP1DosssGz3hkHXH3UGOd67H6SNbzLGMh7iak6v9AW00H8ei/hBO07LCM
	 3NSMwKI+gXYdZ7IyXaLhCtEJK365HsFAWUKtnPxewh2T1euVb7iHhREzu79OoWu5ZQjU5
	 2CRdUbPdXkf7JgYHnjNwkCVUOW7roajH7+HCuuX8b/26xEVIv2pvWQlbqDu4pTG3OfcLO
	 /FONnLGrt0KHvyfz5MFbZd4C2RFUzljtDL+yhbVv6fAUGAkBwUvWs0i8Tul1LEjBst3fJ
	 51Efs4fHurIKRitqSCtfqt2nUQjfaRxhuT9+hxp1DRhzVSjfyb7Q7UzDCDXs/eWRINQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874884;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=etYPrLliRXIeyT91jAi1nGGRHoOGUPoAAZsHKMlaIkg=;
	b=YU0Epy+3MFaTXHCvjlj2wNWmQMEyInacDDzwqD2oblzr+maeLxh+566sq/vshgyHpOOy
	 7HfsKKppv2ItkP1umog59X6BXNvmccg3toOX5hxcSCZr5yLNeKp/RQbWugSKENCxFXlIg
	 m8kOh2Eh/SsufwlE/a4GD/0gD0J22fJb046eh8kEkhnAWMN40n53VLggCwdUDxwpmQ1bT
	 /yYcxKSylRKZJShKhTrZXeyyo/Da3VY3zmXUOIBzIluB+UGi9oKXVig8VMXQJn90cyJNZ
	 ugg1ONKuBI5c87PSzS4K9aLigXs77whdHf2PdgQTvUYgIuhiyvx23t/lK3FxZEbzFGg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b="Ogz/rFxz";
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8AF79F897BE
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:41:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8AF79F897BE
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ogz/rFxz
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A1ECA62392;
	Mon, 21 Dec 2026 17:41:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E8E1F000E8;
	Mon, 21 Dec 2026 17:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874882;
	bh=Mgg1QxDQk52hCqD3xAG9+OIYWJNMD+4P6qgD6+Isjf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ogz/rFxzgk1zKxQp3lwNjodG2420dDs24mGyWBNBNtAj0CEIUJ7XDaMvZzoVfmwMz
	 9yQBLvtyuz468K/54hNmLycpj+73FHUFVz22tyqWNIYfg083Mi6bCmavczYXVjXaC4
	 TkgwqyXSYSTO2h6TiRYUscew0VohZIYbTVTNmLhwXAtycz+4wNtnVnHXUrycd2c7Zz
	 a8bbBKbo7F2zReKUb/ZolzUPIcurs/STHXMEery4vhcWy2PqKHWtrnTwND+cNUOVIW
	 l1Ce+avmzMfsiWhzqGiKt+XJ0TQSqfoA+5vdiyZQztgIFlYTwbov0cDtS+bq1tBe6X
	 ek7FY4YNXMNxw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jurica Vukadin <jura@vukad.in>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: Add mic volume quirk for
 Logitech Brio 100
Date: Mon, 21 Dec 2026 12:03:51 -0500
Message-ID: <20261221171316.1184659-916-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit
Message-ID-Hash: IRQET44QFFLBQOQG5AHZGMK5TT3KQWF3
X-Message-ID-Hash: IRQET44QFFLBQOQG5AHZGMK5TT3KQWF3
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/IRQET44QFFLBQOQG5AHZGMK5TT3KQWF3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jurica Vukadin <jura@vukad.in>

[ Upstream commit a46d9d8ed0e85e348075ab84bddd2388c28c5057 ]

Like several other Logitech webcams, Brio 100 reports a 6144 step
volume resolution:

usb 5-3: new high-speed USB device number 4 using xhci_hcd
usb 5-3: New USB device found, idVendor=046d, idProduct=094c, bcdDevice=99.14
usb 5-3: New USB device strings: Mfr=0, Product=2, SerialNumber=1
usb 5-3: Product: Brio 100
usb 5-3: SerialNumber: 2349LZ51Y668
usb 5-3: Warning! Unlikely big volume step count (=6144), linear volume or wrong cval->res?
usb 5-3: [5] FU [Mic Capture Volume] ch = 1, val = 1536/7680/1

Signed-off-by: Jurica Vukadin <jura@vukad.in>
Link: https://patch.msgid.link/20261015201820.10278-1-jura@vukad.in
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should go to 7.3.y. It adds two lines to an existing hardware quirk
table for a Logitech webcam, using a flag that the tree already has and
that eight sibling Logitech webcams already carry.

## Phase 1: Commit message forensics
- **1.1** Subsystem is `ALSA: usb-audio`. The verb is "Add" and the
  intent is to give the Brio 100 (046d:094c) the same mic-volume
  resolution quirk as other Logitech webcams.
- **1.2** Tags: author's Signed-off-by (Jurica Vukadin), Link to
  patch.msgid.link/20261015201820.10278-1-jura@vukad.in, and Signed-off-
  by from the maintainer, Takashi Iwai. There is no Reported-by, Tested-
  by or Fixes tag.
- **1.3** The bug: the device reports Mic Capture Volume as range
  1536..7680 with a resolution of 1. That is 6144 steps, so probe prints
  "Warning! Unlikely big volume step count (=6144)" and users get an
  unusably fine mic volume control. The dmesg in the message comes from
  real hardware.
- **1.4** This is a hardware quirk in an exception category, not a
  hidden fix.

## Phase 2: Diff analysis
- **2.1** `sound/usb/quirks.c`, +2/-0. It adds one `DEVICE_FLG` entry to
  `quirk_flags_table[]`. Single-file and surgical.
- **2.2** Before: 046d:094c only matches the Logitech `VENDOR_FLG` entry
  (`QUIRK_FLAG_CTL_MSG_DELAY_1M`). After: it matches the device entry,
  which sets `CTL_MSG_DELAY_1M | MIC_RES_384`.
- **2.3** Hardware workaround. `snd_usb_init_quirk_flags_table()`
  returns on the first match, so a device entry hides the vendor entry.
  The new entry therefore repeats `CTL_MSG_DELAY_1M` and loses nothing.
  `volume_control_quirks()` in `mixer.c` then sets `cval->res = 384` for
  the "Mic Capture Volume" control only.
- **2.4** Obviously correct, and identical to the neighbouring entries
  (C200, C500, C600, C210, C270, C310, C510, C525, Quickcam Fusion). It
  cannot affect any other device.

## Phase 3: Git history
- **3.1** The quirk table and `QUIRK_FLAG_MIC_RES_384` exist in this
  tree: `usbaudio.h:325`, `mixer.c:1097`. The flag is older than this
  tree (exact version not checked), so this is pure device enablement.
- **3.2** No Fixes tag.
- **3.3** It is standalone. A sibling commit, 658109ba39303 "Add mic
  resolution quirk for Logitech Webcam C200" (upstream 874323b68c93c,
  Cc: stable), is already in 7.3.y and fixes the same 1536/7680/1
  symptom.
- **3.4** The author is an outside contributor; the commit went through
  the ALSA maintainer.
- **3.5** No dependencies. `git apply --check` of upstream a46d9d8ed0e85
  succeeds on v7.3.6.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` finds one revision only (v1, 2026-10-15). Takashi
  replied "Applied to for-next branch. Thanks." There were no
  objections.
- **4.2** Sent to Takashi Iwai with linux-sound@vger.kernel.org on Cc.
- **4.3** There is no separate bug report; the dmesg in the commit is
  the reporter's own.
- **4.4** Single patch, not part of a series.
- **4.5** My `lei` query of the stable list was badly scoped and
  returned unrelated x86 threads, so stable-list discussion is
  unverified.

## Phase 5: Semantic analysis
- `snd_usb_init_quirk_flags_table()` runs once per device at USB audio
  probe. `volume_control_quirks()` runs when mixer controls are built,
  and only changes the control named "Mic Capture Volume".
- The trigger is plugging in a Brio 100, which any user can do. Eight
  sibling Logitech entries with the same flags are visible in the table.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6. Without this entry the Brio 100 gets res=1
  and 6144 steps here.
- **6.2** The patch applies cleanly; only the line offset differs
  (around line 2281 locally, 2509 upstream).
- **6.3** 0x094c does not appear anywhere in `quirks.c` or `mixer.c`, so
  the device is not covered another way.

## Phase 7: Subsystem
USB audio. The impact is peripheral but on popular consumer hardware,
and the quirk table is updated often and is routinely backported.

## Phase 8: Impact and risk
- **8.1** Only owners of the Logitech Brio 100.
- **8.2** Every time the device is probed.
- **8.3** No crash or data loss. The probe warning appears and the mic
  gain control is nearly useless (6144 tiny steps). Severity is LOW to
  MEDIUM, a usability problem with real hardware.
- **8.4** Risk is near zero: a table entry that matches one VID:PID,
  with flags already proven on eight siblings. The benefit is a correct
  mic control for a current-model webcam.

## Phase 9: Synthesis
- **For:** a quirk for a real device with real dmesg evidence, two
  lines, applies cleanly, uses existing infrastructure. The C200 quirk
  for the same symptom was explicitly marked for stable and is already
  in 7.3.y.
- **Against:** no crash or corruption, and the maintainer put it in for-
  next rather than for-linus.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Fixes a real bug: PASS (dmesg from the reporter's hardware).
  3. Important: PASS through the hardware-quirk exception.
  4. Small: PASS (+2).
  5. No new features or APIs: PASS.
  6. Applies here: PASS.
- **Exception category:** hardware quirk for a device whose driver
  already exists.

## Verification
- [Phase 1] Read upstream a46d9d8ed0e85 in origin/master: tags as
  listed; first contained in next-20261016.
- [Phase 2] Confirmed `snd_usb_init_quirk_flags_table()` returns on the
  first match and that `VENDOR_FLG(0x046d)` carries only
  `CTL_MSG_DELAY_1M`, so the new entry keeps it.
- [Phase 2] Confirmed `volume_control_quirks()` in `mixer.c` sets
  `cval->res = 384` only for "Mic Capture Volume".
- [Phase 3] `git log -- sound/usb/quirks.c`: sibling 658109ba39303 (C200
  quirk, upstream Cc: stable) is in v7.3.6.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6
  succeeds.
- [Phase 4] `b4 dig -a`: v1 only. Thread mbox: Takashi's "Applied to
  for-next branch", no objections.
- [Phase 6] `git describe HEAD` = v7.3.6; `QUIRK_FLAG_MIC_RES_384` is
  defined and used; 0x094c is absent.
- UNVERIFIED: stable-list discussion (`lei` query mis-scoped). Impact on
  PipeWire/PulseAudio is taken from the commit message and similar
  commits, not tested.

The lore download is still in `/tmp/brio100`: a safety check blocked my
`rm -r` on it, so you can delete it yourself.

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 7f5e2cd9c1786..c7ab7284ae5dd 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2447,6 +2447,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_CTL_MSG_DELAY_1M),
 	DEVICE_FLG(0x046d, 0x08ca, /* Logitech Quickcam Fusion */
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_MIC_RES_384),
+	DEVICE_FLG(0x046d, 0x094c, /* Logitech Brio 100 */
+		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_MIC_RES_384),
 	DEVICE_FLG(0x046d, 0x0991, /* Logitech QuickCam Pro */
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_IGNORE_CTL_ERROR |
 		   QUIRK_FLAG_MIC_RES_384),
-- 
2.53.0

