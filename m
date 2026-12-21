Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C64B608D3D9
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=uYzWZHoE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSHvAahJ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 89D5D60236;
	Mon, 21 Dec 2026 18:26:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 89D5D60236
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873999;
	bh=wvv/Ayh5F6ZpmQwM5JUBbOmIwgiwU07Y6anODj2l368=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=uYzWZHoEf1K1plbMTac30SvP6w9N1Je3RzfN2B+25LBbzPtuYBmlrxfT5QBhGqhPU
	 fCKkPlT0ojU3drpI30yC7+yr4IelzSYsLVrdoaCrhlEraSblfBwPLng1y01drHG0/r
	 CcxvWkvyAdxSWEJMeTKeYP6X+/XBfDFYNh728JPk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 322A6F8970F; Mon, 21 Dec 2026 18:22:59 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id F2269F8970A;
	Mon, 21 Dec 2026 18:22:58 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 183FFF806D5; Mon, 21 Dec 2026 18:22:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873766;
	b=BHV12BLSe3K6sL/3mrDRfFe+g20DB/KV2iAhO66eZpwg4HGzZGRP4FeZi7IuMOzBYr3/
	 zsA2D6Zh3urOP75sbK0//lY3KUx4eLD38b6r8P8p6r3w0iJeaup4WVRS+njTfJ38XAKGJ
	 NDGhCbomIdBNyhTWQJnnScuwunq+ouHtRjmgn9P6M/SDjrLuYUhvMLUNHhQtg9YUzFl6L
	 PmHrBjB8/22aE/lvGg/iN9odVHMt/yz78ZXIY6WS7LANlLuhHXgz2b+cjYNxABIMPJ9sg
	 Z6Y6Jb5dFBCG78SXRHHk3WUs+ngm1IdHCETZc8PH8Cwyqyb8N5sQOuhkY8v3zgibN6w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873766;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=wvv/Ayh5F6ZpmQwM5JUBbOmIwgiwU07Y6anODj2l368=;
	b=CXZ96KfEzyqae7N0oxdRa0CeC9qS7eCzFbT0RnDSxc8IgGVujqQi5/+SwiKx+tsBIoS+
	 CZ2C79FfeaXuIAweH15n8AJfkkSURfz1UgMXeY29RA8+/9anktLhXdV+70VotzZe7VYzS
	 /bchDa9Q7rwXF5EeJIs6SxUBZtwj16Y39CydmeppLu5fuUMM6HGa1Yz73R3yHahF17U91
	 i/ZAz+MijUNCDlhzoZc+AaJn7yMqo2X4W4rCdZrTR0t2RFP1hxcoxwFz7Jz3LxJf0zcoE
	 OvOHWotRr9Rq4/ofnQzvnFNUgc3qtHcd60MFFeSQJQrMGVBNp1P48C4kfTxVgueWv2g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kSHvAahJ;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C93DDF80692
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:22:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C93DDF80692
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kSHvAahJ
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48AE64243C;
	Mon, 21 Dec 2026 17:22:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC671F000DB;
	Mon, 21 Dec 2026 17:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873763;
	bh=Yp+hkcrRuDDnvNvLDOEQ/IXc/11Da7pJQGL8e1W0F4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kSHvAahJlBMdym26hVqXd7uojhZsSC5Yr3+w5OixAnzCOVq5eHjOb5UYgiRBGKCZe
	 CR9AsOAoMPub1vgLAYiso8BKvmM3TRej2o2EPMzRiTsreleVuKRr5mIappyryfzwpH
	 q7GT+ntME6zsaGrgsk1oA5vNxn0orVY55Rxm0X98Cyy/97VmplR0Q5kkNh7n302qfw
	 NsxqE8C9g3Qpa03WRXyWpAXHiPbGPWlOpmbEOnNmq2n0BE1SQ4TCrMf1cI696NBY2X
	 tFmkmw1bQ53tN//jRDtMI5OUWv4BA8INKr0rSrLoOJMMHYjGjZaxylQFMd4+VSlYu+
	 366+4TTSiBHgA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Keane Mbae <keanembae@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Add mic-mute LED quirk for the
 HP 245 14 inch G10
Date: Mon, 21 Dec 2026 11:53:44 -0500
Message-ID: <20261221171316.1184659-309-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit
Message-ID-Hash: C6UD2WA2IK2C6XLAAX7OMJ2G3M3TQTKU
X-Message-ID-Hash: C6UD2WA2IK2C6XLAAX7OMJ2G3M3TQTKU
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/C6UD2WA2IK2C6XLAAX7OMJ2G3M3TQTKU/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Keane Mbae <keanembae@gmail.com>

[ Upstream commit 54f82c0614b10d70e0679e89aff622ed86598edb ]

The HP 245 14 inch G10 Notebook PC (codec SSID 103c:8ba4, ALC236) is not
listed in alc269_fixup_tbl[], so the codec falls back to the vendor-wide
HP entry (ALC269_FIXUP_HP_MUTE_LED).  That entry only registers a speaker
mute LED (hda::mute); no microphone mute LED class device (hda::micmute)
is created, so muting the microphone never lights the LED on the F8 key.

On this model the microphone mute LED is wired to COEF 0x35 bits 2-3 (the
same register as ALC236_FIXUP_HP_MUTE_LED), but with the opposite sense:
1 << 2 lights the LED and 2 << 2 turns it off.  Setting
micmute_led_polarity = 1 makes alc_update_coef_led() write the level that
matches the hardware.

The speaker mute LED (F5) keeps being driven through the HP_Mute_LED DMI
string, exactly as the current fallback does.

Add ALC236_FIXUP_HP_MUTE_LED_MICMUTE_COEF_INV for 103c:8ba4.

Signed-off-by: Keane Mbae <keanembae@gmail.com>
Tested-by: Keane Mbae <keanembae@gmail.com>
Link: https://patch.msgid.link/20261017095132.20279-1-keanembae@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: "ALSA: hda/realtek: Add mic-mute LED quirk for the
HP 245 14 inch G10" (mainline 54f82c0614b10) for the v7.3.6 tree

## Phase 1: Commit message

**Step 1.1 (subject).** The subsystem is ALSA HDA Realtek. The verb is
"Add" and the change is a quirk entry: it enables the mic-mute LED on
the HP 245 14 inch G10.
Record: [ALSA: hda/realtek] [add] [hardware quirk so the mic-mute LED on
the F8 key works]

**Step 1.2 (tags).**
- There is no Fixes:, no Reported-by: and no Cc: stable.
- Tested-by is the author, Keane Mbae, on the actual hardware.
- Link: patch.msgid.link/20261017095132.20279-1-keanembae@gmail.com.
- Signed-off-by: Takashi Iwai, the ALSA maintainer.

Record: Tested on real hardware by the author and merged by the
subsystem maintainer. There are no syzbot or reporter tags.

**Step 1.3 (body).**
- Codec SSID 103c:8ba4 (ALC236) has no entry in `alc269_fixup_tbl[]`, so
  it falls back to the HP vendor-wide entry `ALC269_FIXUP_HP_MUTE_LED`.
- That fallback only creates `hda::mute`. No `hda::micmute` LED classdev
  is created, so the mic-mute LED never lights.
- The LED is wired to COEF 0x35 bits 2-3, the same register as
  `ALC236_FIXUP_HP_MUTE_LED`, but with the opposite sense.

Record: The symptom is a mic-mute LED that never reflects the mute
state. Audio itself still works. The root cause is a missing SSID quirk.

**Step 1.4 (hidden fix?).** This is not a disguised fix. It is an
explicit hardware quirk, and quirks are an allowed stable category.

## Phase 2: Diff analysis

**Step 2.1.** One file, `sound/hda/codecs/realtek/alc269.c`, gains 26
lines and loses none. It adds:
- a new function `alc236_fixup_hp_mute_led_micmute_coef_inv()`
- one enum value
- one `alc269_fixups[]` entry
- one `SND_PCI_QUIRK` line

Record: a single-file, surgical quirk addition.

**Step 2.2.**
- **Before:** 103c:8ba4 matches `SND_PCI_QUIRK_VENDOR(0x103c, "HP",
  ALC269_FIXUP_HP_MUTE_LED)` (local line 8634). That calls
  `alc269_fixup_hp_mute_led()`, which registers only the speaker-mute
  LED, driven through the DMI `HP_Mute_LED_%d_%x` OEM string.
- **After:** 8ba4 gets its own fixup, which does three things:
  1. at PRE_PROBE it sets `micmute_led_polarity = 1`;
  2. it calls the same `alc269_fixup_hp_mute_led()`, so speaker-mute
     behaviour is unchanged;
  3. it calls the existing `alc236_fixup_hp_coef_micmute_led()` (COEF
     idx 0x35, mask 3<<2, on 2<<2, off 1<<2).
- `alc_update_coef_led()` swaps the on and off values when the polarity
  is set (verified at local lines 1559-1567).

**Step 2.3.** Category (h), hardware workaround: a quirk-table entry
plus a fixup composed entirely of existing helpers.

**Step 2.4.** The fix is obviously correct: it is a composition of two
existing helpers and a polarity flag that other fixups already use in
the same way (local lines 1411, 1452, 1717). It only runs when the codec
SSID is 103c:8ba4, so no other machine is affected. On this machine the
speaker-mute behaviour is identical to the current fallback.
Record: very low regression risk.

## Phase 3: Git history

**Step 3.1.** The relevant code is already in this tree:
- the vendor fallback (line 8634)
- `alc269_fixup_hp_mute_led` (line 1303)
- `alc236_fixup_hp_coef_micmute_led` (line 1721)
- `coef_micmute_led_set` and `alc_update_coef_led`

Record: the missing-quirk "bug" exists in v7.3.6.

**Step 3.2.** There is no Fixes: tag, which is expected for a quirk
addition.

**Step 3.3.** The commits on this file just before the upstream one are
all independent quirk additions. This commit has no prerequisites and is
not part of a series (b4 shows a single v1 [PATCH]).

**Step 3.4.** This is the author's only commit under sound/ in mainline.
They are a user fixing their own laptop, and the patch was merged by the
maintainer.

**Step 3.5.** Every helper and field the patch uses exists locally:
`micmute_led_polarity`, `mic_led_coef`,
`snd_hda_gen_add_micmute_led_cdev`, and the neighbouring enum value
`ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO`. `git apply --check` on v7.3.6
succeeds, with every hunk applying at small line offsets.
Record: standalone, applies cleanly.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig -a` finds only v1, dated 2026-10-17. The applied
version is the only one.

**Step 4.2.** The recipients included Takashi Iwai, Jaroslav Kysela,
Kailang Yang (Realtek), linux-sound and LKML. Takashi replied "Applied
to for-next branch. Thanks." There were no objections or NAKs, and
nobody asked for changes.

**Step 4.3.** There is no external bug report. The author owns the
hardware and tested on it.

**Step 4.4.** It is a standalone patch with no series context.

**Step 4.5.**
- A lore search finds the commit in the 7.4-rc1 sound pull (merged in
  v7.4-rc1).
- It also appears in the 6.18.65-rc1/-rc2 reviews and in the "Linux
  6.18.65" shortlog. So the older 6.18 LTS tree already carries it, and
  7.3 users who move from 6.18.65+ would otherwise lose the LED.
- Per instructions I treat this only as background, not as the basis for
  the decision.

## Phase 5: Code semantics

**Steps 5.1-5.3.** The new function calls `alc269_fixup_hp_mute_led()`,
which runs a DMI OEM-string scan and registers the mute LED classdev,
and `alc236_fixup_hp_coef_micmute_led()`, which sets the COEF parameters
and registers the micmute LED classdev. Both act only at PRE_PROBE.

**Step 5.4.** The fixup runs at codec probe through the
`snd_hda_pick_fixup` table lookup. At runtime, the micmute LED is driven
by the capture-switch hook whenever the user mutes the microphone. It is
reachable on every boot of this laptop model.

**Step 5.5.** The same pattern is used throughout the file: dozens of HP
SSIDs already map to coef or vref micmute fixups (for example 0x8b5d
through 0x8b97).

## Phase 6: Local tree

**Step 6.1.** v7.3.6 has the file, the fallback behaviour and all the
helpers, and 0x8ba4 has no existing entry (grep returns nothing). The
missing quirk affects this tree.

**Step 6.2.** The patch applies cleanly (verified with `git apply
--check`).

**Step 6.3.** No other fix for 8ba4 exists in this tree or in mainline
after 54f82c0614b10. No follow-up fixes reference the commit.

## Phase 7: Subsystem

**Step 7.1.** HDA Realtek codec driver. It is IMPORTANT in that it is
very widely used, but the change itself is PERIPHERAL because it applies
to one laptop SSID.

**Step 7.2.** The file is very active, with constant quirk additions,
and these are routinely backported to stable.

## Phase 8: Impact and risk

**Step 8.1.** Only owners of the HP 245 14 inch G10 (SSID 103c:8ba4) are
affected.

**Step 8.2.** The problem shows on every boot and every mic mute on that
model. It has no security relevance.

**Step 8.3.** The mic-mute LED does not work, so the user gets no visual
feedback about whether the microphone is muted. Severity is LOW-MEDIUM:
a hardware functionality gap on a common business notebook. This is the
class of problem codec quirks exist to fix.

**Step 8.4.** The benefit is moderate for affected users. The risk is
close to zero: the change is gated on a single SSID, reuses existing
helpers, and leaves speaker-mute behaviour unchanged. The ratio is
favourable.

## Phase 9: Synthesis

**Step 9.1.**
- **For:**
  - It is a hardware quirk, an explicitly allowed stable category.
  - It was tested on real hardware and merged by the maintainer without
    concerns.
  - It is 26 lines and self-contained, applies cleanly to v7.3.6 and has
    no dependencies.
  - The older 6.18 LTS already ships it.
- **Against:** the bug is not a crash or corruption; it is LED
  functionality only.
- **Unresolved:** none material.

**Step 9.2 (stable rules).**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS: Tested-by on hardware;
composition of existing helpers |
| 2 | Fixes a real bug | PASS: the micmute LED is non-functional on a
shipping laptop |
| 3 | Important issue | PASS under the quirk exception (hardware
enablement, not a crash) |
| 4 | Small and contained | PASS: +26 lines, one file, one SSID |
| 5 | No new features or APIs | PASS: no userspace API; the LED classdev
type already exists for other models |
| 6 | Applies to the local tree | PASS: `git apply --check` succeeds on
v7.3.6 |

**Step 9.3.** Exception category: HARDWARE QUIRK (audio codec quirk in
the Realtek HDA driver).

**Step 9.4.** The change is a standard Realtek HDA SSID quirk with
essentially no regression risk, and it fixes a visible hardware defect
for users of that model. That makes it a YES.

## Verification
- [Phase 1] Parsed tags with `git show 54f82c0614b10`: Tested-by the
  author, maintainer SoB from Takashi Iwai, Link to the msgid; no
  Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Diff: +26/-0 in `sound/hda/codecs/realtek/alc269.c`; new
  function, enum value, fixup entry and SSID line.
- [Phase 2] Read the local `alc_update_coef_led()` (lines 1559-1567):
  when the polarity is set, on and off are swapped, which confirms the
  inversion mechanism.
- [Phase 3] Local grep: `alc269_fixup_hp_mute_led` at 1303,
  `alc236_fixup_hp_coef_micmute_led` at 1721, `coef_micmute_led_set` at
  1686, HP vendor fallback at 8634. All are present.
- [Phase 3] `git describe --contains`: the commit entered via
  next-20261019. The 7.4-rc1 sound pull includes it, and mainline
  (`origin/master` = v7.4-rc5) contains it.
- [Phase 3] `git log --author`: this is the author's only sound/ commit.
- [Phase 3] There are no follow-up commits in mainline that reference
  54f82c0614b1 or touch COEF_INV/8ba4.
- [Phase 4] `b4 dig -a`: a single v1 submission dated 2026-10-17.
- [Phase 4] Thread mbox: Takashi Iwai replied "Applied to for-next
  branch. Thanks."; no objections. Recipients included Kailang Yang
  (Realtek), linux-sound and LKML.
- [Phase 4] `lei q` on lore: found in the [GIT PULL] sound updates for
  7.4-rc1 and in the Linux 6.18.65 shortlog.
- [Phase 6] `git describe HEAD` gives v7.3.6 (Makefile 7.3.6). `grep
  0x8ba4` finds no existing entry.
- [Phase 6] `git apply --check` of the format-patch on v7.3.6: all four
  hunks succeed at offsets of +8, -70, -78 and -101 lines.
- [Phase 8] Failure mode: the mic-mute LED never lights on 103c:8ba4.
  Severity LOW-MEDIUM; no crash.
- UNVERIFIED: how many units of this model are in use. Its hardware
  behaviour is verified only by the author's Tested-by.

**YES**

 sound/hda/codecs/realtek/alc269.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index d33fd33244981..8c53c523fac98 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -1762,6 +1762,25 @@ static void alc295_fixup_hp_pavilion_mute_led_1b(struct hda_codec *codec,
 		spec->mute_led_nid = 0x1b;
 }
 
+/*
+ * HP 245 14 inch G10 Notebook PC (SSID 103c:8ba4): the speaker mute LED is
+ * controlled through the HP_Mute_LED DMI string (NID 0x1a), same as the
+ * ALC269_FIXUP_HP_MUTE_LED fallback, but the microphone mute LED is wired to
+ * COEF 0x35 bits 2-3 with an inverted sense.
+ */
+static void alc236_fixup_hp_mute_led_micmute_coef_inv(struct hda_codec *codec,
+						      const struct hda_fixup *fix,
+						      int action)
+{
+	struct alc_spec *spec = codec->spec;
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE)
+		spec->micmute_led_polarity = 1;
+
+	alc269_fixup_hp_mute_led(codec, fix, action);
+	alc236_fixup_hp_coef_micmute_led(codec, fix, action);
+}
+
 static void alc233_fixup_lenovo_coef_micmute_led(struct hda_codec *codec,
 				const struct hda_fixup *fix, int action)
 {
@@ -4362,6 +4381,7 @@ enum {
 	ALC236_FIXUP_HP_MUTE_LED_COEFBIT2,
 	ALC236_FIXUP_HP_GPIO_LED,
 	ALC236_FIXUP_HP_MUTE_LED,
+	ALC236_FIXUP_HP_MUTE_LED_MICMUTE_COEF_INV,
 	ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF,
 	ALC236_FIXUP_HP_15_FD0XXX,
 	ALC236_FIXUP_LENOVO_INV_DMIC,
@@ -6249,6 +6269,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc236_fixup_hp_mute_led_micmute_vref,
 	},
+	[ALC236_FIXUP_HP_MUTE_LED_MICMUTE_COEF_INV] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc236_fixup_hp_mute_led_micmute_coef_inv,
+	},
 	[ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc236_fixup_hp_mute_led_micmute_gpio,
@@ -7880,6 +7904,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8b92, "HP", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8b96, "HP", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x8b97, "HP", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x8ba4, "HP 245 14 inch G10 Notebook PC",
+		      ALC236_FIXUP_HP_MUTE_LED_MICMUTE_COEF_INV),
 	SND_PCI_QUIRK(0x103c, 0x8ba9, "HP Omen 16-wd0xxx", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8bb1, "HP Victus 15-fa1xxx (MB 8BB1)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8bb3, "HP Slim OMEN", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0

