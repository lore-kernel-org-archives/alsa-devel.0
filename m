Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD65606EB08
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=t25CQ0Hh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMJ+awSZ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A628060258;
	Mon, 21 Dec 2026 18:16:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A628060258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873418;
	bh=6tqJYcEycT3Zmx1r0P/2/3nst6a6SHLp7afqu1FuTI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=t25CQ0Hh1FFg4fKgBK3APxGtpp0neWlEZIuo7VdSqKZ6xjQ8teE5zMjP4DYQtowJf
	 dF6qBV1A5Wwy24rIUMjitO17wWF4+UZUOC1nLYtQMCogDV2odMeWElK2JFNhc7fvoW
	 WWhHBufCbwBDlh/oNU0Y/qjY8xdPwvrKYr4wVniQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 637B4F80737; Mon, 21 Dec 2026 18:15:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 28FCCF8072C;
	Mon, 21 Dec 2026 18:15:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 40633F80654; Mon, 21 Dec 2026 18:15:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873323;
	b=mQQM30j26pO/DJopqZ6m8Qe0X71zad90FJvkPJcJcJi7LviYYCYlBZq4Hnqzyr2JQ4MK
	 0Y0t+DgrisFHrMmsce2/Ic4WW+p0CBOOKfWtElXJViOFCsJHXP9fROetQgh5Oc90DtHjM
	 bjM9lLGVa4a1VqiSm540KJ/jUuZAMpIiONsIRpcuCnStmmJlWDLR9nT8GasCRHsqoIziR
	 yQKxW7rjEcjS4aAeeV0D9pPthvgvjQ9u/mhgUP/TmAKCiJaulGtbopM4kntcQNx2nZ+Fx
	 EMdr+s9GZzGvgqfd7CNptPCsZ95UuWNq6H56ej8wR2hGIjQp8fUSUnV6SZvEgx5fIrw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873323;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=6tqJYcEycT3Zmx1r0P/2/3nst6a6SHLp7afqu1FuTI0=;
	b=C1yqHblaOuA+UFjr57uyCG/Hlo1qwSgEIu5q+JTm2fNJ485WKMLkvapo9vdcooXuayjk
	 ain3LHe79Xr9rtfzBC88xH0NjoPeOP22KL+PgKx3ly0pq6fEhoIK4bBu8hRjNEKdCWNwz
	 5Eg+4Wv32lRHuG3umTF/FOnBmeNyyjAfdC/hDd1G7rQLZC40478Nkrc96gMom5RqOipAn
	 f1u7mQpM8ZorwEzMWL0+ll/bnsRMwIyyrtG8heQB82FvlMFt2mxtw9JgtLV48ifq0R+6J
	 S2/RJXgIaJIFtF6vhuLbj30/4B6BwD3GarNYTTsCz2L9RDLpzQOnPZMv13F9Z2gWFMA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CMJ+awSZ;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 52FA4F80621
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:15:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 52FA4F80621
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CMJ+awSZ
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2936845210;
	Mon, 21 Dec 2026 17:15:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90201F000DC;
	Mon, 21 Dec 2026 17:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873321;
	bh=wnG/+pL85x3Axy6V0xcMLTkTSfG9PqwcWrhmyj23jWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CMJ+awSZKnmFzquK5gzgVQdbPvkEHjvLFPNg+VAEQed3LUpWNffTrU2/bbaiet13t
	 rqnFdUznp70Glr83iEKY7uuwHhE+0XllGJUBNAPzpwpq7W7G8IHO82n90d0TLhtWA9
	 tYNyxmK127VTuO/SWOgeaiBRlSP1jPISdDe60/DtT0Ab3tis35M69tw3pIf/jPjhzN
	 hLg6NMiwpHQqgvopyRFLdxJCqJOFnZCD5STsgJo+jdCA19yyWZ8WT6j4LLt1lXFLuP
	 niLKAkIWNCZFmw6QjNh6hM4hRUI1hTIjfTlj0WlClrw1qEaZG+vcG2GOd2zad4/d1t
	 I1nk4yXsEWkCA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Darren Chang <darrenchangjr01@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	corbet@lwn.net,
	alsa-devel@alsa-project.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Add quirk for inverted sample
 rates on NUX NAI-24
Date: Mon, 21 Dec 2026 11:49:42 -0500
Message-ID: <20261221171316.1184659-67-sashal@kernel.org>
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
Message-ID-Hash: IGMIU4LB4PKTULP2G5CI5G5BBEP3NKHG
X-Message-ID-Hash: IGMIU4LB4PKTULP2G5CI5G5BBEP3NKHG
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/IGMIU4LB4PKTULP2G5CI5G5BBEP3NKHG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Darren Chang <darrenchangjr01@gmail.com>

[ Upstream commit d842c03f89aef141874149f8dc8a28c104455f32 ]

The NUX NAI-24 (USB 3703:2000) has a UAC2 clock source that reports
bmAttributes = 0x01 (internal fixed clock) and bmControls = 0x07, so the
driver treats its sample rate as programmable.  When the driver sends
SET_CUR(SAMPLING_FREQ_CONTROL), the firmware acknowledges the request and
then runs the clock on the opposite base-rate family: asking for 44100 Hz
makes the device run at 48000 Hz, and asking for 48000 Hz makes it run at
44100 Hz.

The result is playback that is about 8.8% fast, or 8.4% slow with heavy
static on the 48000 Hz family.  macOS and Windows ignore bmControls, treat
the clock as fixed and resample, so they are unaffected.

Work around it by sending the partner rate in SET_CUR for this device, so
the device runs at the requested rate.  A new QUIRK_FLAG_SWAP_RATES flag
controls this, applied through the quirk flags table.

Only the 44.1/48 kHz pair has been verified on hardware; the 88.2/96 kHz
and 176.4/192 kHz pairs are untested but follow the same pattern.

Testing: the equivalent change ran on the device as a locally built
module (44100 Hz PCM, device clock 44100 Hz, no xruns, correct tempo, no
static).  This upstream form compiles for sound/usb without warnings and
passes checkpatch, but has not been built in a full kernel tree or
load-tested.

Assisted-by: LLM
Signed-off-by: Darren Chang <darrenchangjr01@gmail.com>
Link: https://patch.msgid.link/20260920122653.41993-1-darrenchangjr01@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It's a quirk that only affects
one device (USB ID 3703:2000), it applies cleanly to v7.3.6, and
mainline has carried it since v7.4-rc1 with no fixes or reverts. The
weak spots are testing (only 44.1 kHz was checked on hardware) and one
edge case I couldn't settle; both are covered below.

## Phase 1: Commit message

**Step 1.1 – Subject.** Subsystem `ALSA: usb-audio:`. Verb "Add quirk".
It works around a device that runs at the wrong sample rate.
Record: [ALSA usb-audio] [add quirk] [the NUX NAI-24 applies a requested
rate to the other rate family, so playback runs at the wrong speed]

**Step 1.2 – Tags.**
- Assisted-by: LLM
- Signed-off-by: Darren Chang (author), and Takashi Iwai (ALSA
  maintainer)
- Link:
  patch.msgid.link/20260920122653.41993-1-darrenchangjr01@gmail.com
- None of these: Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Cc:
  stable
Record: the maintainer applied it; there is no outside tester.

**Step 1.3 – Body.** The device's UAC2 clock source says its sample rate
is programmable (bmControls = 0x07). When the driver sends SET_CUR for
44100 Hz, the firmware runs at 48000 Hz, and the other way round.
Playback comes out about 8.8% fast, or about 8.4% slow with heavy
static. macOS and Windows treat the clock as fixed, so they don't hit
this.
- The author tested only the 44.1/48 kHz pair on hardware, and says so.
- The upstream form "has not been built in a full kernel tree or load-
  tested".
Record: the device plays at the wrong speed and pitch, with static on
the 48 kHz family. One real device, firmware bug, no version information
given.

**Step 1.4 – Hidden fix?** It isn't hidden. This is an open hardware
workaround.

## Phase 2: Diff analysis

**Step 2.1 – Changes.** 4 files, +42 lines, nothing removed:
- `Documentation/sound/alsa-configuration.rst`: +6
- `sound/usb/clock.c`: +27, a new `swap_base_rate()` and 3 lines in
  `snd_usb_set_sample_rate_v2v3()`
- `sound/usb/quirks.c`: +3, one table entry and one flag name
- `sound/usb/usbaudio.h`: +6, `QUIRK_TYPE_SWAP_RATES = 33` and its flag

Record: small change, one driver.

**Step 2.2 – Code flow.**
- Before: SET_CUR always carries the requested rate.
- After: if `QUIRK_FLAG_SWAP_RATES` is set, 44100↔48000, 88200↔96000 and
  176400↔192000 are swapped before SET_CUR. Every other rate passes
  through unchanged.
- The flag is set only for 3703:2000. It can also be set by hand through
  the `quirk_flags` module parameter.

**Step 2.3 – Category.** (h) hardware workaround: a new quirk flag plus
a device-table entry.

**Step 2.4 – Quality.**
- For every other device the code path is unchanged; the flag test is
  false.
- Edge case I could not settle: `set_sample_rate_v2v3()` skips SET_CUR
  when the rate read back with GET_CUR already equals the requested one.
  If the firmware echoes back whatever it was last sent, then playing 48
  kHz after a 44.1 kHz stream would skip SET_CUR and stay at the wrong
  speed. Even then, this device is never worse off than without the
  patch: before it, every SET_CUR left it at the wrong rate. If GET_CUR
  reports the real running rate, the quirk is correct in every case.
- The 88.2/96 and 176.4/192 kHz swaps are speculative.

## Phase 3: Git history

- **3.1 Blame:** `snd_usb_set_sample_rate_v2v3()` dates back to
  v5.11–v5.16 (93db51d06b3222, 9ec730052fa262) plus 6aa8700150f7dc from
  2024. The driver has always sent this device the requested rate, so
  the bug is old.
- **3.2 Fixes: tag:** none. It's a firmware bug, not a code regression.
- **3.3 File history:** none of the later mainline commits touching
  `clock.c`, `quirks.c` or `usbaudio.h` changes the SWAP_RATES code.
  They are other device quirks. In 7.3.y, no stable commits have touched
  `usbaudio.h` or `clock.c` since v7.3.
- **3.4 Author:** a one-time contributor; this is their only commit
  under `sound/`.
- **3.5 Prerequisites:** u64 quirk flags (e6fc0af9dd9db) and bit 32
  `ALWAYS_SET_RATE` are already in this tree, so bit 33 is the next free
  slot. `git apply --check` succeeds; the `quirks.c` hunks apply at an
  offset of about 205 lines.

## Phase 4: Mailing list

- **4.1** `b4 dig`: there was only v1. Takashi Iwai replied "Applied to
  for-next branch now." He gave no review comments and no stable
  request, and it went to for-next, not for-linus.
- **4.2** Cc list: Jaroslav Kysela (perex), Takashi Iwai, linux-sound,
  linux-doc and LKML. The right maintainers saw it.
- **4.3** A lei search found a separate report on 2026-09-01 from Lucas
  Fuentes: "[BUG] snd-usb-audio: distorted/"robotic" playback on NUX
  NAI-24", on kernel 7.1.8. That reporter blamed packet sizing, but it
  independently shows that real users have broken playback on this
  device. Nobody replied in that thread.
- **4.4** It's a standalone patch, not part of a series.
- **4.5** Nothing was found on the stable list. Precedent from git:
  other commits that added a new quirk flag did reach stable.
  `ad2c7d2c42af9` ("Add QUIRK_FLAG_MIXER_GET_CUR_BROKEN", 77 lines, no
  Cc: stable) is in 7.1.y as e3668bb2d152c. `38c322068a26a`
  (SKIP_IFACE_SETUP) is in 6.18.y.

## Phase 5: Code semantics

- **5.1** The functions involved are `snd_usb_set_sample_rate_v2v3()`
  and the new `swap_base_rate()`.
- **5.2** Callers: `set_sample_rate_v2v3()`, which is reached through
  `snd_usb_init_sample_rate()` from PCM hw_params/prepare (opening a
  playback stream). The other caller is `format.c:590`, which validates
  rates only for devices with `QUIRK_FLAG_VALIDATE_RATES`; the NUX does
  not have that flag.
- **5.3** Callees: `snd_usb_ctl_msg()` SET_CUR, then
  `get_sample_rate_v2v3()`.
- **5.4** Any user who plays audio through this device reaches the path.
- **5.5** No other device has the same swap behaviour in the tree.

## Phase 6: Local tree (v7.3.6)

- **6.1** The buggy behaviour is present: the driver sends this device
  the requested rate as-is.
- **6.2** The patch applies cleanly (verified).
- **6.3** No other fix for this device is in the tree.

## Phase 7: Subsystem

USB audio. It matters to many users, but this change reaches only owners
of one device. The subsystem gets a steady flow of quirk additions.

## Phase 8: Impact and risk

- **8.1 Who is affected:** owners of the NUX NAI-24 (3703:2000).
- **8.2 Trigger:** any playback that causes a rate SET_CUR.
- **8.3 Severity:** MEDIUM for the system, high for the user. Nothing
  crashes, but the device plays at the wrong pitch and speed, with
  static at 48 kHz, so it is effectively unusable on Linux.
- **8.4 Risk vs. benefit:** risk is very low, because only one device ID
  is touched and it can't end up worse than it is today at the verified
  rates. One theoretical regression: if the device supports 96 kHz or
  above and doesn't swap there, the untested higher pairs could break.
  Benefit: the device works at 44.1 kHz.

## Phase 9: Synthesis

**For backporting:**
- It's a hardware quirk for a broken device, restricted to one VID:PID.
- It fixes clearly user-visible breakage, and a second, independent user
  report exists.
- It's small, applies cleanly, and the 64-bit flag infrastructure it
  needs is present.
- The maintainer applied it, and mainline has carried it since v7.4-rc1
  with no follow-ups or reverts.
- Earlier commits that added a new quirk flag reached stable.

**Against:**
- It adds a new flag name, `swap_rates`, to the `quirk_flags` module
  parameter. That's a minor addition, in line with how these quirks are
  always done.
- It was LLM-assisted, and the author says the upstream form was not
  load-tested.
- Only the 44.1 kHz path was checked on hardware.

**Open questions:**
- What GET_CUR returns on this device. That decides whether a 48 kHz
  stream after a 44.1 kHz one is right.
- Whether the device supports rates above 48 kHz.

**Stable rules (9.2):**
1. Obviously correct and tested: PASS, weakly. The logic is easy to
   check, and 44.1 kHz was tested on hardware.
2. Real bug: PASS.
3. Important: PASS as a hardware quirk. The device is unusable without
   it.
4. Small: PASS, 42 lines.
5. No new feature: PASS. It's a quirk flag, the normal way these
   workarounds are added.
6. Applies: PASS, verified.

**Exception category (9.3):** hardware quirk/workaround.

**Decision (9.4):** a device-specific quirk with no effect on other
hardware, a large benefit for owners of the device, and no outcome worse
than today at the tested rates.

## Verification
- [Phase 1] `git show d842c03f89aef`: tags as listed above; no Fixes:,
  Reported-by: or Tested-by:.
- [Phase 2] Read `clock.c` lines 520–700 in the local tree: the swap
  goes before SET_CUR, and the GET_CUR shortcut in
  `set_sample_rate_v2v3()` is unchanged.
- [Phase 3] `git blame`: the function comes from v5.11–v5.16-era
  commits. The author has one commit under `sound/`. `git log
  d842c03f89aef..origin/master -- sound/usb/clock.c` is empty: no
  follow-ups.
- [Phase 3] `git describe --contains`: first in v7.4-rc1.
- [Phase 4] `b4 dig -a`: v1 only. The saved thread holds only Iwai's
  "Applied to for-next".
- [Phase 4] lei search found the separate NUX NAI-24 bug report from
  2026-09-01 (kernel 7.1.8).
- [Phase 4] Stable precedent: e3668bb2d152c in 7.1.y and ddbbdebeeea80
  in 6.18.y.
- [Phase 5] `grep snd_usb_set_sample_rate_v2v3`: only `clock.c:635` and
  `format.c:590`, the latter gated on VALIDATE_RATES.
- [Phase 6] `git describe HEAD`: v7.3.6. `QUIRK_TYPE_ALWAYS_SET_RATE =
  32` is present. `git apply --check` succeeds.
- UNVERIFIED: what GET_CUR returns on this device; whether it supports
  rates above 48 kHz; I did not build or test the patch locally.

**YES**

 Documentation/sound/alsa-configuration.rst |  6 +++++
 sound/usb/clock.c                          | 27 ++++++++++++++++++++++
 sound/usb/quirks.c                         |  3 +++
 sound/usb/usbaudio.h                       |  6 +++++
 4 files changed, 42 insertions(+)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index e500ec84e3ef7..689eccf6a5921 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2407,6 +2407,12 @@ quirk_flags
           the requested rate.  A device advertising a single rate is otherwise
           never sent the request at all, and some require it before streaming
           will start.
+        * bit 33: ``swap_rates``
+          The clock source applies a requested rate to the other base-rate
+          family, i.e. asking for 44100 makes the device run at 48000 and vice
+          versa (same for 88200 <-> 96000 and 176400 <-> 192000).  The driver
+          sends the partner rate in SET_CUR so the device ends up running at the
+          requested one.
 
 This module supports multiple devices, autoprobe and hotplugging.
 
diff --git a/sound/usb/clock.c b/sound/usb/clock.c
index 34832183a1f0b..cc77eace7b592 100644
--- a/sound/usb/clock.c
+++ b/sound/usb/clock.c
@@ -549,6 +549,30 @@ static int get_sample_rate_v2v3(struct snd_usb_audio *chip, int iface,
 	return le32_to_cpu(data);
 }
 
+/*
+ * Return the partner rate in the other base-rate family.
+ * See QUIRK_FLAG_SWAP_RATES.
+ */
+static unsigned int swap_base_rate(unsigned int rate)
+{
+	switch (rate) {
+	case 44100:
+		return 48000;
+	case 48000:
+		return 44100;
+	case 88200:
+		return 96000;
+	case 96000:
+		return 88200;
+	case 176400:
+		return 192000;
+	case 192000:
+		return 176400;
+	default:
+		return rate;
+	}
+}
+
 /*
  * Try to set the given sample rate:
  *
@@ -585,6 +609,9 @@ int snd_usb_set_sample_rate_v2v3(struct snd_usb_audio *chip,
 	if (!writeable)
 		return 0;
 
+	if (chip->quirk_flags & QUIRK_FLAG_SWAP_RATES)
+		rate = swap_base_rate(rate);
+
 	data = cpu_to_le32(rate);
 	err = snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0), UAC2_CS_CUR,
 			      USB_TYPE_CLASS | USB_RECIP_INTERFACE | USB_DIR_OUT,
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 7efb642609b99..b9e441778c1ef 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2711,6 +2711,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 	DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
+	DEVICE_FLG(0x3703, 0x2000, /* NUX NAI-24 */
+		   QUIRK_FLAG_SWAP_RATES),
 	DEVICE_FLG(0x3c20, 0x3d21, /* AB13X USB Audio */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x413c, 0xa506, /* Dell AE515 sound bar */
@@ -2838,6 +2840,7 @@ static const char *const snd_usb_audio_quirk_flag_names[] = {
 	QUIRK_STRING_ENTRY(MIXER_GET_CUR_OK),
 	QUIRK_STRING_ENTRY(PLAYBACK_URB_FIXUP),
 	QUIRK_STRING_ENTRY(ALWAYS_SET_RATE),
+	QUIRK_STRING_ENTRY(SWAP_RATES),
 	NULL
 };
 
diff --git a/sound/usb/usbaudio.h b/sound/usb/usbaudio.h
index 24436473931da..c6d59218d35f7 100644
--- a/sound/usb/usbaudio.h
+++ b/sound/usb/usbaudio.h
@@ -258,6 +258,10 @@ extern bool snd_usb_skip_validation;
  *  Issue SET_CUR for the sample rate even when the clock already reports the
  *  requested rate.  A device advertising a single rate is otherwise never sent
  *  the request at all, and some require it before streaming will start.
+ * QUIRK_FLAG_SWAP_RATES
+ *  The device applies a requested sample rate to the other base-rate family
+ *  (44100 <-> 48000, 88200 <-> 96000, 176400 <-> 192000).  Send the partner
+ *  rate in SET_CUR so that the device runs at the requested rate.
  */
 
 enum {
@@ -294,6 +298,7 @@ enum {
 	QUIRK_TYPE_MIXER_GET_CUR_OK		= 30,
 	QUIRK_TYPE_PLAYBACK_URB_FIXUP		= 31,
 	QUIRK_TYPE_ALWAYS_SET_RATE		= 32,
+	QUIRK_TYPE_SWAP_RATES			= 33,
 /* Please also edit snd_usb_audio_quirk_flag_names and alsa-configuration.rst */
 };
 
@@ -332,5 +337,6 @@ enum {
 #define QUIRK_FLAG_MIXER_GET_CUR_OK		QUIRK_FLAG(MIXER_GET_CUR_OK)
 #define QUIRK_FLAG_PLAYBACK_URB_FIXUP		QUIRK_FLAG(PLAYBACK_URB_FIXUP)
 #define QUIRK_FLAG_ALWAYS_SET_RATE		QUIRK_FLAG(ALWAYS_SET_RATE)
+#define QUIRK_FLAG_SWAP_RATES			QUIRK_FLAG(SWAP_RATES)
 
 #endif /* __USBAUDIO_H */
-- 
2.53.0

