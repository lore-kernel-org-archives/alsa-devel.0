Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30C760BBC36
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CD2kneOs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mE98Ffmu
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 084B56031D;
	Mon, 21 Dec 2026 18:23:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 084B56031D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873818;
	bh=cEyq81ltLhdbB9CdxwY1iQcZTO1+oFXEsBOx1SayM0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CD2kneOs+KkogklbsOBEizXOR3inzvJ3emN4EzOfPkK0JRv7Dh9wtrkM1QM+REmTJ
	 6+/j3CjPmcGDJ4OD8b/0i5Epl01uv+l/fbTQI6H0EwZm/Y152LOp7rL61kmw+//brG
	 fO/ga9cpusKUl/KxuzPAeW6hoJv9TYB7BVcT/cWE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 015A3F80858; Mon, 21 Dec 2026 18:21:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 65EC3F80879;
	Mon, 21 Dec 2026 18:21:04 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0458FF80854; Mon, 21 Dec 2026 18:20:59 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873657;
	b=o9jVhk2Esn/hS8qGCYpkMtEXuCNUvd34dnsyca6kZVkO4T5DWvPY9k/Dn7ll/ybZaYNm
	 ZFsSYNqtUubQ8sSyuHrsoRnwx3hHw7fIWAh9QIsvZvaOd2eU+4Y3mw22FTZ+5uou++1TX
	 2sV4I3vGhoNobu/6WTXTAjdh731t6Fy2HQxcB+NM/qkKfwaE6uJgAzCXJcibtdZeaDRvE
	 FArU3rWbJ5xBmdL7XPwt4Nf0vaHsZgW3X8H/pVgtAAzOcRd545sshPSnFGNFCDw5rhtSf
	 M6Q/g4wec4PoM9gZCxlC3U4utE//BmUPtdUsBvf7WROUap1QpQywYLhFnq+03fkqf3A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873657;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cEyq81ltLhdbB9CdxwY1iQcZTO1+oFXEsBOx1SayM0A=;
	b=RHlLvl++LWF1GXYcjTqHEHyVM/6ywqfUk1jOenheVlirsUmRrORrbV2JbD/O9EP9Dtoj
	 AZxrtTJim4nHF0QURD1gCXSxUidRlziwqdUvB0spd+PFIYLN32/k/4StSGQtJF9IywXO6
	 5SFDgpdZH8Yrp69zJAyrDnks4ULShFBbFzg+TP5HgGjkF457qJtcsM/1ATZpGm1KOWKpr
	 IKkiS7JZitqdAiOij3Fh9NBlPkgn5LVuB8mYyPDl71/AegRh+l5Mk/S40MAlTvEku+U8p
	 WNmakMhMJaM9ESV2D0DSESxuuzzBojNkncG1lKZLtuzrrH04Jp6lRcPiBvEpFEEE1TQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mE98Ffmu;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 85CA6F80844
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:20:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 85CA6F80844
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mE98Ffmu
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D919541390;
	Mon, 21 Dec 2026 17:20:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE941F000D9;
	Mon, 21 Dec 2026 17:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873654;
	bh=pQ+fevp3A+oy4tg1RjO8TjHhUnMmy99T6HfOdQ/6vUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mE98Ffmu4E56M+gXkxKNkEkHsUFhp+OhGKOFgKJiQ7dw1UfuYFmQen421YtIJrxq0
	 HoMdNaXgO/dntwqrAIoSGNjt5r+mW9yJO08WJOfkLsExeq+LF2vV8M1dvw4QE5y6rp
	 CkPKtFwPoYeN1IKZ97Rg7jqNX/ExAWstqFRFPD4jtjWvOEvS3XT1z7xDn20bAys0Vz
	 IcYe2LndAuEaMLTZ47+W+WhbQz2wkpIha/4DdLRDXxUWcFasP/aQNrnezTHqJRPE2E
	 rrrDG7ouwl+juiXkO/Re3MLuYZiZ/zruH8LCtOwZQT5nlOGlzdDnUnXjRMjvY/jnd4
	 g9ztSw17I2C6Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Munique Feitoza <muniquefeitoz4@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Fix Mic Capture Volume
 resolution for WebCamera 32e6:9221
Date: Mon, 21 Dec 2026 11:52:44 -0500
Message-ID: <20261221171316.1184659-249-sashal@kernel.org>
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
Message-ID-Hash: 3VJ4UO7ZPGU4HKVUFH47XNIPZSFDRN2T
X-Message-ID-Hash: 3VJ4UO7ZPGU4HKVUFH47XNIPZSFDRN2T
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3VJ4UO7ZPGU4HKVUFH47XNIPZSFDRN2T/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Munique Feitoza <muniquefeitoz4@gmail.com>

[ Upstream commit ea6e108b09b91c1686494ff77a6b750a574640fe ]

The WebCamera (32e6:9221) reports Mic Capture Volume with range 0..6144
(0..24 dB) and resolution 1, triggering:

  Warning! Unlikely big volume step count (=6144), linear volume or
  wrong cval->res?
  [5] FU [Mic Capture Volume] ch = 1, val = 0/6144/1

Add QUIRK_FLAG_MIC_RES_384 for 0x32e6:0x9221 so the mixer uses a 384
resolution step (16 steps of 1.5 dB across 0..24 dB).

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
Link: https://patch.msgid.link/20261201183231.34279-1-muniquefeitoz4@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The WebCamera 32e6:9221 quirk belongs in this 7.3.6 tree. The mixer
already knows how to fix this class of bogus mic volume, and this device
is simply missing from the table.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ALSA usb-audio] [Fix] Mic Capture Volume
resolution for WebCamera 32e6:9221. The subject is an explicit fix for
one USB audio device.

**Step 1.2:** Record: Tags present:
- Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com> (author)
- Link: https://patch.msgid.link/20261201183231.34279-1-
  muniquefeitoz4@gmail.com
- Signed-off-by: Takashi Iwai <tiwai@suse.de> (ALSA maintainer, applied
  the patch)
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
  stable. Absence of Fixes: and Cc: stable is expected for this review
  and is not a negative signal.

**Step 1.3:** Record: The webcam reports Mic Capture Volume as 0..6144
(0..24 dB) with resolution 1. On probe the driver logs `Warning!
Unlikely big volume step count (=6144)` and `[5] FU [Mic Capture Volume]
ch = 1, val = 0/6144/1`. The fix adds `QUIRK_FLAG_MIC_RES_384` so the
control uses a 384-unit step: 6144/384 = 16 steps of 1.5 dB. No kernel
version range is stated. Root cause, as written by the author, is a
bogus descriptor resolution.

**Step 1.4:** Record: This is a direct bug fix, not a hidden one. It is
also a device quirk, which stable rules treat as a real hardware
workaround.

## Phase 2: Diff analysis

**Step 2.1:** Record: `sound/usb/quirks.c`, +2/−0. One new `DEVICE_FLG`
entry in `quirk_flags_table[]`. Single-file, surgical. No function body
changes.

**Step 2.2:** Record: Before, 32e6:9221 matches no device entry, so
`quirk_flags` stays clear and `volume_control_quirks()` leaves
`cval->res` at the descriptor value 1. After, probe sets
`QUIRK_FLAG_MIC_RES_384`. When the control name is `Mic Capture Volume`,
`volume_control_quirks()` sets `cval->res = 384`. That runs from
`get_min_max_with_quirks()` before `check_insane_volume_range()`.

**Step 2.3:** Record: Hardware quirk. USB audio volume units are 1/256
dB, so range 6144 is 24 dB and resolution 1 is 6144 steps. With `min ==
0` and `max > 0`, `check_insane_volume_range()` uses threshold 384 and
warns. Resolution 384 yields 16 steps and stays under that threshold.
The same flag is already used for other webcams in this file.

**Step 2.4:** Record: Obviously correct and minimal.
`snd_usb_init_quirk_flags_table()` does a linear ID match and returns on
the first hit, so this entry cannot change any other device. Regression
risk is limited to this VID:PID. The 384 step matches the reported range
exactly (6144/384 = 16) and matches the existing webcam workaround.

## Phase 3: Git history

**Step 3.1:** Record: The buggy behavior is a missing table entry, not a
logic error in old lines. The mechanism it depends on is
`QUIRK_FLAG_MIC_RES_384`, added by `d6e6b9218ced5` ("ALSA: usb-audio:
Make mic volume workarounds globally applicable", Takashi Iwai,
2024-11-05). `check_insane_volume_range()` and the warning text come
from `52dc4b190a31d` (2026-03-04). Both are ancestors of tag `v7.3.6`.

**Step 3.2:** Record: No Fixes: tag. Not applicable. The descriptor bug
is device firmware behavior; the kernel side has had the workaround flag
since 2024.

**Step 3.3:** Record: Recent `sound/usb/quirks.c` history is a stream of
per-device quirk lines. `658109ba39303` ("ALSA: usb-audio: Add mic
resolution quirk for Logitech Webcam C200") is already in `v7.3.6` and
describes the same warning and a "uselessly fine-grained mixer control",
with `Cc: stable@vger.kernel.org`. This webcam patch is a single
standalone patch, not "patch X/Y".

**Step 3.4:** Record: Munique Feitoza has this one `sound/usb` commit.
Takashi Iwai, the sound maintainer, applied it.

**Step 3.5:** Record: No prerequisite commit. `volume_control_quirks()`
in `v7.3.6` already does `cval->res = 384` for `QUIRK_FLAG_MIC_RES_384`
when the control is named `Mic Capture Volume`. The new line only sets
that existing flag.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig` found one revision, submitted 2026-12-01:
https://patch.msgid.link/20261201183231.34279-1-
muniquefeitoz4@gmail.com. Takashi Iwai replied on 2026-12-02
(`87wlpsxev0.wl-tiwai@suse.de`): "Applied now. Thanks." No NAK, no
requested changes, no stable nomination in the thread.

**Step 4.2:** Record: Original recipients were Jaroslav Kysela, Takashi
Iwai, linux-sound@vger.kernel.org, and linux-kernel@vger.kernel.org. The
sound maintainer both received and applied it.

**Step 4.3:** Record: No separate bugzilla or syzbot report. The bug
report is the probe warning quoted in the patch. Impact is users of this
webcam: a warning on mixer build and a 6144-step mic volume control.

**Step 4.4:** Record: Standalone v1. No companion patches.

**Step 4.5:** Record: The patch thread has no stable discussion. A lore
stable search was blocked by the site's bot check (Anubis), so a prior
stable-list thread was not confirmed.

## Phase 5: Code paths

**Step 5.1:** Record: No function is modified. The data change is
consumed by `snd_usb_init_quirk_flags_table()` and
`volume_control_quirks()`.

**Step 5.2:** Record: `snd_usb_init_quirk_flags()` in `sound/usb/card.c`
calls `snd_usb_init_quirk_flags_table()` while the USB audio device is
created. `volume_control_quirks()` is called from
`get_min_max_with_quirks()` when a `kctl` is passed. Call sites:
`__build_feature_ctl()` (`mixer.c:2020`) and `mixer.c:1549`. That is
device enumeration, not a syscall hot path.

**Step 5.3:** Record: The flag path sets `chip->quirk_flags` and later
assigns `cval->res`. It does not allocate, lock, or touch other devices.

**Step 5.4:** Record: Plugging in 32e6:9221 reaches mixer construction,
the warning, and the volume control. Any user of that webcam hits it. It
is not a privilege boundary.

**Step 5.5:** Record: `v7.3.6` already has 13 `QUIRK_FLAG_MIC_RES_384`
uses in `sound/usb/quirks.c` (Logitech webcams and others) plus
`QUIRK_FLAG_MIC_RES_16` entries such as the NexiGo N930W. This is the
same pattern, not a new mechanism.

## Phase 6: This tree

**Step 6.1:** Record: This checkout is Linux 7.3.6 (`Makefile` VERSION
7, PATCHLEVEL 3, SUBLEVEL 6; `git describe` is
`v7.3.6-9106-gd1461b6bd0c5b`; tag `v7.3.6` is "Linux 7.3.6",
2026-11-23). In tag `v7.3.6`, `QUIRK_FLAG_MIC_RES_384` and the warning
exist, and `0x32e6` does not appear anywhere under `sound/`. The bug is
present in this tree.

**Step 6.2:** Record: Clean apply. In `v7.3.6`, `DEVICE_FLG(0x32bb,
0x0004, /* HiBy FC4 */)` is immediately followed by `DEVICE_FLG(0x3302,
0x17c2, /* TTGK Technology USB-C Audio */)`, which is the insertion
point. The flag macro and the mixer handler match what the patch uses.

**Step 6.3:** Record: No existing entry for 32e6:9221 in `v7.3.6`. No
other fix for this ID.

## Phase 7: Subsystem

**Step 7.1:** Record: ALSA USB audio (`sound/usb`). The subsystem is
important; this change is device-specific.

**Step 7.2:** Record: `quirks.c` is actively extended with small device
entries. The workaround flag itself has been stable since 2024.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. Only USB ID 32e6:9221.

**Step 8.2:** Record: Trigger is probing the webcam's mixer (plug-in or
driver bind). It is reliable, not a rare race. Any user of that camera
hits it. It is not exploitable by an unprivileged process on a machine
without the device.

**Step 8.3:** Record: Failure mode is a kernel warning plus a mic
capture control with 6144 steps instead of 16, so the volume control is
effectively unusable. The control is still registered:
`check_insane_volume_range()` only changes the log, and
`snd_usb_mixer_add_control()` still runs. Severity for affected users is
MEDIUM (broken mixer control and a warning), not a panic or data
corruption.

**Step 8.4:** Record: Benefit is real for owners of this camera and
matches quirks already shipped in 7.3.6. Risk is very low: two lines,
existing flag, exact ID match, maintainer applied the only submitted
revision unchanged. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** Record: For: real probe warning, unusable mic volume
granularity, existing tested quirk mechanism, two-line device ID, clean
fit on 7.3.6, maintainer applied it, same class as the C200 quirk
already in this tree. Against: one device, no crash or corruption, no
separate Tested-by, no explicit stable nomination. Unresolved: stable-
list search was blocked by the lore bot check; the patch thread itself
contains no such discussion.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. Same flag and control name as
   existing webcam entries; maintainer applied v1 unchanged. The author
   reported the live warning. There is no separate Tested-by.
2. Fixes a real bug that affects users? PASS. Quoted probe warning and a
   6144-step Mic Capture Volume on 32e6:9221.
3. Important issue? PASS as a hardware quirk that makes the mic volume
   control usable. It is not a crash, deadlock, or corruption bug.
4. Small and contained? PASS. +2 lines in one table.
5. No new features or APIs? PASS. Reuses `QUIRK_FLAG_MIC_RES_384`.
6. Can apply to this tree? PASS. Flag, handler, and insertion anchors
   are in `v7.3.6`; the device ID is not.

**Step 9.3:** Record: Hardware quirk for a broken USB audio descriptor.
That category is appropriate for stable.

**Step 9.4:** This 7.3.6 tree already implements the 384-step mic
workaround and warns on this exact descriptor. Adding 32e6:9221 fixes
that camera without changing any other device.

## Verification

- [Phase 1] Commit message tags: author SOB, Link to msgid
  `20261201183231.34279-1-muniquefeitoz4@gmail.com`, Takashi Iwai SOB.
  No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, or Cc: stable.
- [Phase 2] Diff is two lines in `quirk_flags_table[]`:
  `DEVICE_FLG(0x32e6, 0x9221, QUIRK_FLAG_MIC_RES_384)`.
- [Phase 2] `volume_control_quirks()` (`mixer.c`) sets `cval->res = 384`
  only for the control name `Mic Capture Volume`.
- [Phase 2] `check_insane_volume_range()` warns when `steps > 384` for a
  `min == 0 < max` range; 6144/1 trips it, 6144/384 does not. The
  control is still added afterward.
- [Phase 2] `snd_usb_init_quirk_flags_table()` matches one USB ID and
  returns.
- [Phase 3] `git merge-base --is-ancestor d6e6b9218ced5 v7.3.6` and
  `52dc4b190a31d v7.3.6` both succeeded. `0x32e6` is absent from the
  parent of the quirk commit and from tag `v7.3.6`.
- [Phase 3] C200 quirk `658109ba39303` is in `v7.3.6` history and its
  message describes the same warning, calls the control uselessly fine-
  grained, and has `Cc: stable@vger.kernel.org`.
- [Phase 4] `b4 dig -c 30a396ee7444d1` and `-a`: single v1. `-w`:
  Kysela, Iwai, linux-sound, linux-kernel. Mbox reply from Iwai:
  "Applied now. Thanks."
- [Phase 4] WebFetch of lore returned 403. Stable-list curl hit an
  Anubis challenge, so a stable-list thread was not confirmed.
  UNVERIFIED: any stable@ discussion outside the saved patch mbox.
- [Phase 5] Call path: `card.c` quirk init at device create;
  `volume_control_quirks()` from `get_min_max_with_quirks()` in
  `__build_feature_ctl()` and at `mixer.c:1549`.
- [Phase 6] `git describe`: `v7.3.6-9106-gd1461b6bd0c5b`. Makefile:
  7.3.6. Tag date 2026-11-23. In `v7.3.6`, HiBy FC4 (`0x32bb:0x0004`) is
  directly followed by TTGK (`0x3302:0x17c2`), and
  `volume_control_quirks()` already assigns `cval->res = 384`.
- [Phase 8] Failure mode verified in code: `usb_audio_warn` plus a
  6144-step mixer control. Not an oops.

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 9e79f833122b2..16de668b98756 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2760,6 +2760,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 	DEVICE_FLG(0x32bb, 0x0004, /* HiBy FC4 */
 		   QUIRK_FLAG_DSD_RAW),
+	DEVICE_FLG(0x32e6, 0x9221, /* WebCamera */
+		   QUIRK_FLAG_MIC_RES_384),
 	DEVICE_FLG(0x3302, 0x17c2, /* TTGK Technology USB-C Audio */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x3302, 0x39c3, /* NiceHCK Octave */
-- 
2.53.0

