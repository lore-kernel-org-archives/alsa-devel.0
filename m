Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815DB60730C0
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=diF/Q+wp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAhSKFoa
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 89E9E60347;
	Mon, 21 Dec 2026 18:24:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 89E9E60347
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873850;
	bh=Cfhj4sRwLUt3x9ljnHsqGQgj8m0+kEoObLOthXYPoIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=diF/Q+wpXSGwswDtiKb0VwSX4z0TLWUMxXm3dBcbLx9sWu7TDILkaIa5n0FxKr0ce
	 ApVP8+DIePT4KkI0VR6HT8XvKuawtBWyNQAvSVSV+W7XVvlURDedKEKFVAd5KAa2w2
	 73CAqvkNfcCAUr7alU7IYIwj2YXaN3fiupYWsVgc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B0060F80C98; Mon, 21 Dec 2026 18:21:20 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7676FF80C98;
	Mon, 21 Dec 2026 18:21:20 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 73BB5F80600; Mon, 21 Dec 2026 18:21:16 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873675;
	b=VOwsUzXKaDDUh+RIMsOFKfrXTdy5kc7lu16EEGYH6eLmsLuzV2GvZcNHEMUhW/IZ1X8K
	 d/MaWdtBD9TfAylbRCu+l4pxUt/iiMurbbnhhvqNrjvAi//N436FnqEDT2Z4jOadsNE1x
	 sej4d1ExQpwqQMtGsY9nV267TiLpl8Z4nFdddljhKR53bHYdjyeIC3OdyCucGFLAk+l8i
	 ST3AYAf/k8cmzrP+KYmprSeqXth2cRuUn7UIUHlcYMluViqoLoHa9VhkgTxA93eZobiJI
	 Y8jQOjVKO+uQRq+zZfWrb3HeaQSAvAWWx9Ud+mPSXdG3sdmro51f1ExCCFxVPFE2ciQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873675;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Cfhj4sRwLUt3x9ljnHsqGQgj8m0+kEoObLOthXYPoIk=;
	b=o0DfxCifqIReUfEBVz9fNCc9eTdu7Ddd92s9SZfclGaaLwY6D7RfzkEfs+Drud4CK3eZ
	 4gBHJAsrxefNoPR34tdR8wkFCvCS8CKvgzYPO77Nuam2PLyGYhOG/41LeMy0aPSFRzlly
	 Sd6Z2E7GCvJBFQ4KSuaRWyZ106FAGwY65weo2lFy/5eO67WpgdfvnSWgNgSePKXLO7dqD
	 e17d47wiEOp2svSRoOLiN2xNBP8Ek1B+vJA2B/vl1sZNvBNcbzsChbL/2zTHCVGSPUMZ/
	 Wf2gaBv+zX2yFRtd19ddQny9naHbAtF/dB4DUG4z8UZaruynjJqBqCnrP9fowKkmGoQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KAhSKFoa;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 30423F8053D
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:21:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 30423F8053D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KAhSKFoa
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1F40661F29;
	Mon, 21 Dec 2026 17:21:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9271F000DB;
	Mon, 21 Dec 2026 17:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873671;
	bh=aeXJr/7slYsvoAil+gvghcS+oIM/ZAlMzPv90Vbe+kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KAhSKFoaFwxKOpZFweVZGZ5DQC52POQRW61fwHcgCFhSGnmBC9sHzwaq3WGiL+jM+
	 b44SgE5Pq7pTASTRjBX3MEOBG2tiRsTacK47FoczOpiNhOpVb1PQHQ0ZgjMolylCcn
	 p5rr4+Jr/CoEBByL1Vc50UlRYrpJXIlb3ZZSUPnTGhBla6adst+ZqytuIXM2Ci48O/
	 D0JEb+8cxj5NL+TZcrCCciEg3sTY4zirKpdNKmjRb4hIFOPdFrELjPF3OkzstS7z/r
	 iimhelaM0X2k9gqb9jfPSIoSvaGgW/VL90M10Ih7wiwQyjJ43OyotbRLkDAIa63wyv
	 /GW5nyqgeHScA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lianqin Hu <hulianqin@vivo.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Add iface reset and delay quirk
 for rongyuan GS20
Date: Mon, 21 Dec 2026 11:52:53 -0500
Message-ID: <20261221171316.1184659-258-sashal@kernel.org>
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
Message-ID-Hash: UQURUCPGVUPE7P6LQTFU5CYWTRUYW57G
X-Message-ID-Hash: UQURUCPGVUPE7P6LQTFU5CYWTRUYW57G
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UQURUCPGVUPE7P6LQTFU5CYWTRUYW57G/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Lianqin Hu <hulianqin@vivo.com>

[ Upstream commit 8af4d760f61fefa60d9e397d596f09a7d2c96be4 ]

Setting up the interface when suspended/resuming fails on this card.
Adding a reset and delay quirk will eliminate this problem.

usb 1-1: New USB device found, idVendor=1237, idProduct=17b8
usb 1-1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
usb 1-1: Product: GS20
usb 1-1: Manufacturer: rongyuan
usb 1-1: SerialNumber: 20250228

Signed-off-by: Lianqin Hu <hulianqin@vivo.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/TYUPR06MB62171DFA33D7E17FD3F73D24D29F2@TYUPR06MB6217.apcprd06.prod.outlook.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a two-line USB audio quirk entry for an existing driver. It
applies cleanly to v7.3.6 and should be backported.

## Phase 1: Commit message

- **1.1 Subject:** the subsystem is `ALSA: usb-audio`. The verb is
  "Add", which is the usual wording for a quirk entry. It adds an
  interface reset and delay quirk for the rongyuan GS20 (USB 1237:17b8).
  Record: hardware quirk.
- **1.2 Tags:** Signed-off-by Lianqin Hu (vivo) and Signed-off-by
  Takashi Iwai (ALSA maintainer). There is a Link: to patch.msgid.link.
  There are no Fixes:, Reported-by:, Tested-by: or Cc: stable tags,
  which is expected.
- **1.3 Body:** setting up the interface fails on this card across
  suspend/resume, and the quirk is said to fix it. The commit includes
  the device's enumeration log (Mfr "rongyuan", Product "GS20").
- **1.4 Hidden fix?** Not hidden. It is a plain device-specific
  workaround for broken hardware behaviour.

## Phase 2: Diff analysis

- **2.1 Inventory:** `sound/usb/quirks.c`, +2/-0, one new entry in the
  `quirk_flags_table[]` data table. No code changes.
- **2.2 Flow change:**
  - Before: the device 1237:17b8 matched no quirk and got default
    handling.
  - After: `chip->quirk_flags` gets `QUIRK_FLAG_FORCE_IFACE_RESET |
    QUIRK_FLAG_IFACE_DELAY` for this device only.
- **2.3 Mechanism:** this is a hardware workaround. In the local tree:
  - `IFACE_DELAY` adds `msleep(50)` after `usb_set_interface`
    (`sound/usb/endpoint.c:947`, `sound/usb/clock.c:659`).
  - `FORCE_IFACE_RESET` sets `need_prepare` and `iface_ref->need_setup`
    when an output endpoint stops (`sound/usb/endpoint.c:1711`), so the
    interface is set up again on restart.
- **2.4 Quality:** obviously correct. It is gated on one VID:PID, so
  nothing changes for any other device. The same flag pair is already
  used by about 20 other entries in this file, for example the HUAWEI
  USB-C HEADSET entry right next to it. Regression risk is close to
  zero.

## Phase 3: Git history

- **3.1 Blame:** not applicable, since no existing lines change. Both
  flags and the table already exist in this tree
  (`sound/usb/usbaudio.h:313` and `:322`).
- **3.2 Fixes: tag:** none. This is a quirk addition, not a regression
  fix.
- **3.3 File history:** the surrounding commits in mainline are
  independent device quirk additions. The patch is standalone and was
  not part of a series.
- **3.4 Author:** Lianqin Hu has a steady record of identical "iface
  reset and delay" quirk patches in mainline:
  - 9575766a682f5 (HUAWEI)
  - b5e24d6377f90 (Generic USB Headphone)
  - 8c63f59dcf474 (JKY Q2A)
  - later ones for RYDZ devices, among others

  All of these went through Takashi Iwai.
- **3.5 Dependencies:** none. The flags and table format are already in
  v7.3.6.

## Phase 4: Mailing list

- **4.1 Discussion:** `b4 dig` found the single v1 posting from
  2026-10-12. Takashi Iwai replied "Applied to for-next branch. Thanks."
  There were no objections and no other revisions.
- **4.2 Recipients:** Jaroslav Kysela, Takashi Iwai, linux-sound and
  LKML, so the right maintainers saw it.
- **4.3 Bug report:** the only report is the reporter's own description.
  There are no external links.
- **4.4 Series:** none. It is a single patch.
- **4.5 Stable discussion:** a lore subject search for "rongyuan GS20"
  matched only the 7.4-rc1 sound pull request and a reply to it. There
  was no stable discussion.

## Phase 5: Code semantics

- **5.1 Functions:** none are modified. Only table data changes.
- **5.2–5.4 Reach:** the flags are used in the endpoint set-interface
  and stop paths, which run during PCM prepare and stream restart. That
  includes resume, which is when this device fails. The path is
  reachable by any user playing audio on the device.
- **5.5 Similar patterns:** about 20 entries in the local `quirks.c`
  already use the same `FORCE_IFACE_RESET | IFACE_DELAY` pair.

## Phase 6: Local tree

- **6.1 Code present:** the tree is v7.3.6, and the infrastructure is
  present. There is no existing 1237:17b8 entry (grep found none). The
  upstream commit 8af4d760f61fe landed for 7.4-rc1 (`next-20261012`) and
  is not an ancestor of HEAD.
- **6.2 Apply:** `git apply --check` succeeds, at offset -246 lines with
  no fuzz. The context lines (Audioengine D1, HUAWEI, Jieli) are
  identical to the local tree.
- **6.3 Related fixes:** none are present for this device.

## Phase 7: Subsystem

- **7.1:** USB audio is a common driver; its impact here is limited to
  people who own this device.
- **7.2:** the quirk table is very active, with frequent quirk additions
  that routinely go to stable.

## Phase 8: Impact and risk

- **8.1 Who is affected:** only owners of the rongyuan GS20.
- **8.2 Trigger:** suspend and resume, or restarting a stream, with the
  device attached. This is common for that hardware.
- **8.3 Failure mode:** interface setup fails, so audio stops working
  after resume. Severity is MEDIUM: a functional hardware failure, not a
  crash.
- **8.4 Risk and benefit:**
  - Benefit is moderate: it makes a real device work across suspend.
  - Risk is negligible: two data lines that only match this VID:PID.

## Phase 9: Synthesis

**9.1 Evidence.**
- For backporting:
  - It is a hardware quirk exception.
  - It is two lines and data-only.
  - The flags already exist in this tree.
  - It applies cleanly.
  - The maintainer applied it.
  - The author has many identical quirk patches already in mainline.
- Against backporting: no independent Tested-by, and it went to for-next
  rather than for-linus.
- Unresolved: none of significance.

**9.2 Stable rules checklist.**
1. Obviously correct: PASS. Same pattern as about 20 existing entries;
   the author tested on the device.
2. Real bug: PASS. Interface setup fails on suspend/resume.
3. Important: PASS under the quirk exception, because the device's audio
   is broken.
4. Small: PASS, +2 lines.
5. No new features or APIs: PASS. Only existing flags are used.
6. Applies to the local tree: PASS. Clean apply, offset only.

**9.3 Exception category:** hardware quirk for an existing driver (USB
audio quirk table).

**9.4 Decision:** backport. It is a device-specific workaround of
exactly the kind stable takes routinely, it has essentially no
regression risk, and it applies to v7.3.6 without changes.

## Verification

- [Phase 1] Parsed tags: two SoBs (author, then maintainer Takashi Iwai)
  and a Link:. No Reported-by, Tested-by or Fixes.
- [Phase 2] Diff: one table entry, `DEVICE_FLG(0x1237, 0x17b8, ...)`,
  with `FORCE_IFACE_RESET | IFACE_DELAY`.
- [Phase 2] Flag consumers in the local tree: `sound/usb/endpoint.c:947`
  (`msleep(50)` after set_interface), `sound/usb/clock.c:659`, and
  `sound/usb/endpoint.c:1711` (forces re-setup on stop).
- [Phase 3] Upstream commit is 8af4d760f61fe (`git describe --contains`
  gives next-20261012~98^2~1). `git merge-base --is-ancestor` confirms
  it is not in HEAD.
- [Phase 3] Author history: 15 `sound/usb` commits by Lianqin Hu in
  mainline, mostly the same quirk type.
- [Phase 3] Sibling quirks (9575766a682f5, b5e24d6377f90, 8c63f59dcf474,
  19eadf550ba51) are ancestors of HEAD, so they were in mainline before
  v7.3.
- [Phase 4] `b4 dig -c`: found the single v1 at the patch.msgid.link URL
  above.
- [Phase 4] `b4 dig -a`: only v1 exists.
- [Phase 4] `b4 dig -w`: Kysela, Iwai, linux-sound and LKML were on Cc.
- [Phase 4] Thread mbox: Takashi Iwai replied "Applied to for-next
  branch". No objections.
- [Phase 4] `lei` lore search: only hits are the 7.4-rc1 sound pull
  request and a reply to it. No stable discussion.
- [Phase 6] `git describe HEAD` gives v7.3.6.
- [Phase 6] grep: no 0x1237/17b8/rongyuan entry in `sound/usb/quirks.c`.
- [Phase 6] `git apply --check`: succeeds, hunk at offset -246.
- [Phase 6] Both flags are defined at `sound/usb/usbaudio.h:313` and
  `:322`, and about 20 table entries already use them.
- UNVERIFIED: how the device behaves without the quirk, beyond the
  author's description. No independent tester or bug report was found.

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c9657a4a9fd9e..b16d510463cba 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2584,6 +2584,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x1101, 0x0003, /* Audioengine D1 */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
+	DEVICE_FLG(0x1237, 0x17b8, /* rongyuan GS20 */
+		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x12d1, 0x3a07, /* HUAWEI USB-C HEADSET */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE | QUIRK_FLAG_MIXER_CAPTURE_MIN_MUTE |
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
-- 
2.53.0

