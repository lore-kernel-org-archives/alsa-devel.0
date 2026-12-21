Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DD06077231
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=qw9xxlUG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPQaLyz0
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2FC95606C6;
	Mon, 21 Dec 2026 18:54:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2FC95606C6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875650;
	bh=VN8DXlrwTAN0suW7ewJ/VEgdzP/1GWJ+URp9kb1XZBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=qw9xxlUGq6J4M7Fhbujm4Db96riSEpJrikpcbFPS2TjBmQu2193sMOLjNaHaeE7cV
	 gzOjPTOGY4TNpqflyqowbfy7jcFsOQ//5paqOxL0gXHW9cIN1QXlNmlSFazWfVOAxw
	 E0INgVwXVlRpDCVzYduNcqCUARUqWWS3PtITXzDg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2DB99F8981F; Mon, 21 Dec 2026 18:42:52 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C7F38F89821;
	Mon, 21 Dec 2026 18:42:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 72B1CF80680; Mon, 21 Dec 2026 18:42:46 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874964;
	b=l6QkSkLfi/ojPrP+s/FvjSJzb8KY0pGIV9zRGOMJtAqAdE7XWgoMO7cZ9vtaDkzH35OE
	 4Ik9pJtxbDb93R5xIcw1Uec0Nf4T4KbGMScDfIsYDMcmuDIBA4iYzmECP5+QIwDfiAQuU
	 i3HxqvRMLX/G24Kpou4WsI2ukEBFojI8RYO03a9G8fMsuVufhBoD5t9VyRWAoxUjSDQJf
	 C3es0/dqBoD03jHF4rkxvFYseoGp6H+8bICzgBcKjMNk9+W3qU9qpjPHAK+owGZf/+J5S
	 0yGpc6e9qH7ZK7nngfZcDcSHpPLEUA62eoJ8y5DaTaOfhkmqjxOTcuE3vRriP7Hm11w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874964;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=VN8DXlrwTAN0suW7ewJ/VEgdzP/1GWJ+URp9kb1XZBM=;
	b=Vo7kMVAFfm7MAXrEvlBEOb08POi/RY4cyd7ZYvyuj47E4NBqx5EDN8PQIzszNlX7DxBN
	 TNjwXUWWZE9E0ZUD59bEDJfIOvvzBza0OCj3X51e66fAsmcTR+R8bop5G1VYgIZp+aUwb
	 dINtpCPy/vkzBZuYKc/fuC7CKjiTSoezB5GxyDL5iYkcVutzwOy/i/gKgP8HOHquM4BFX
	 6DC/12UjHVsyFxbVJRQYh8GSvFruev2rWStfn9OYw7IGJNr2y5yija8zsLWNacZKTxiRs
	 v1vq9zc30XjQAB5STXcc+qnK0eh6urV+ulMdFjabTmAho5lYau7XlITi2BAFW8oOf9w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lPQaLyz0;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A329AF80616
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:42:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A329AF80616
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=lPQaLyz0
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 783DB62657;
	Mon, 21 Dec 2026 17:42:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335531F000DE;
	Mon, 21 Dec 2026 17:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874962;
	bh=ML3j6+iBrBKRuY+T+/m3AoB7zvw0VgH4wF0LkK6zhHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lPQaLyz0uxSFojzZpeD8Qjq22Rdp90YqwSbn/Pj7OFG8LbQT9ocVKRDDMQeQQ8t2n
	 dn1VK3i262U3ceUfFYTWkz+WCnsONVJo4q88hGvmyILiKZwBNtojpIloszakcJslgH
	 Ah2N6KhiGZCNQ02gYSfIKJG+osCUFi+r3J+0YOydLvbQLOMo2q9/KGeH/gXGPV37+/
	 /hENtvNav6x28QYQPaqO8IQCNd0mTH3XcmqBrfk1A+D2wl+qAWxdie2OFG5Y+LXKY3
	 4UOD68cVmC1n530xTKFQ0hI7BdVQqYRwRyVesbspBP1ytvgbmHHL4a+tFCWHY/ionS
	 076AhYIXLJnjw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Liu Eason <liudongxjtu@outlook.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/conexant: Fix silent speaker on
 Huawei MateBook 14 (SN6140)
Date: Mon, 21 Dec 2026 12:04:37 -0500
Message-ID: <20261221171316.1184659-962-sashal@kernel.org>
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
Message-ID-Hash: L22WLGIGHQMDWWZ3EMQXNZNIB4RZGAUG
X-Message-ID-Hash: L22WLGIGHQMDWWZ3EMQXNZNIB4RZGAUG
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/L22WLGIGHQMDWWZ3EMQXNZNIB4RZGAUG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Liu Eason <liudongxjtu@outlook.com>

[ Upstream commit b57f5571a3e88febd38d60f9a9cefd8937a383ba ]

On the Huawei MateBook 14 (PCI SSID 19e5:329e), the SN6140 codec
silently routes the speaker output through the headphone pin's
connection select: whatever DAC the headphone pin 0x16 is connected to,
the speaker pin 0x17 follows.  The generic parser attaches the playback
stream to DAC 0x10 (shared by the headphone path) and mutes that DAC
when no headphone is plugged, silencing the internal speaker while the
headphone jack keeps working.

Add a quirk for this machine that suppresses the auto-mute, binds the
speaker pin to the shared DAC 0x10, removes the mute switch on that DAC
so userspace cannot mute it, and re-applies the routing after every
output update; at init it routes both pins to DAC 0x10, enables the
speaker EAPD (which the driver otherwise leaves off) and unmutes the
DAC.

Note that this is a different problem than the existing Huawei
Matebook quirk for SSID 19e5:3289 (commit d152afd1cd7a), which fixes a
missing headphone jack; that machine has working speakers.

Tested on Ubuntu 26.04 (kernels 7.0.0-30 and 7.0.0-31): the speaker
plays at boot without any userspace helper, and keeps working across
suspend/resume.

Signed-off-by: Liu Eason <liudongxjtu@outlook.com>
Link: https://lore.kernel.org/ME3PR01MB75042406F30EE48AB6DA3595BD862@ME3PR01MB7504.ausprd01.prod.outlook.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: "ALSA: hda/conexant: Fix silent speaker on Huawei
MateBook 14 (SN6140)" for v7.3.6

The upstream commit is b57f5571a3e88. It landed in v7.4-rc1 and applies
cleanly to this tree. It is a hardware quirk: on one Huawei laptop the
internal speaker plays nothing, and the quirk fixes that. The new code
only runs on that one machine.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem is `ALSA: hda/conexant`. The verb is "Fix".
  It claims to fix a silent internal speaker on the Huawei MateBook 14
  (PCI SSID 19e5:329e, SN6140 codec).
- **1.2 Tags.**
  - Signed-off-by: Liu Eason (author).
  - Link: to the lore thread.
  - Signed-off-by: Takashi Iwai (ALSA maintainer).
  - There are no Fixes:, Reported-by:, Tested-by: or Cc: stable tags.
    The author tested it on their own machine.
- **1.3 Body.**
  - On this laptop the speaker pin 0x17 always follows the headphone pin
    0x16's connection select.
  - The generic parser puts playback on DAC 0x10. That DAC is shared
    with the headphone path, and the parser mutes it when no headphone
    is plugged in. So the speaker is silent and only the headphone jack
    works.
  - Tested on Ubuntu 26.04 kernels 7.0.0-30 and 7.0.0-31, across boot
    and suspend/resume.
- **1.4 Hidden fix?** No. It is an openly stated hardware workaround for
  a non-working speaker.

## Phase 2: Diff

- **2.1 Inventory.** One file, `sound/hda/codecs/conexant.c`, +67/-0. It
  adds:
  - one enum value and one fixup table entry;
  - one `SND_PCI_QUIRK` line;
  - three new static functions: `cxt_mb14_route_unmute()`,
    `cxt_mb14_automute()` and `cxt_fixup_matebook14_sn6140()`.

  Scope: single file, quirk-only.
- **2.2 What each stage does.**
  - PRE_PROBE: sets `suppress_auto_mute`, installs an `automute_hook`,
    and overrides the connection list of pin 0x17 to DAC 0x10.
  - PROBE: removes the mute capability from DAC 0x10 via
    `snd_hda_override_amp_caps()`.
  - INIT and every output update: routes 0x16 and 0x17 to connection 0,
    enables EAPD on 0x17, and unmutes DAC 0x10 at gain 0x40.
- **2.3 Category.** Hardware workaround (an SSID-matched quirk).
- **2.4 Quality.**
  - Every helper it uses already exists here and is used elsewhere:
    `suppress_auto_mute`, `automute_hook`, `snd_hda_gen_update_outputs`,
    `snd_hda_override_conn_list`, `query_amp_caps`,
    `snd_hda_override_amp_caps`, `snd_hda_codec_amp_stereo`.
  - The risk is confined to SSID 19e5:329e.
  - One quirk in the behaviour: the hook resets DAC 0x10 to gain 0x40 on
    every output update, so a jack event can override the user's volume.
    That only affects this laptop, and it's still far better than no
    speaker.

## Phase 3: Git history

- **3.1 Blame.** The neighbouring Huawei quirk (19e5:3289) is
  d152afd1cd7a6, which `git blame` shows at line 1166 of this tree. The
  SN6140 support this quirk builds on is in the tree.
- **3.2 Fixes: tag.** None.
- **3.3 Related commits.**
  - Recent file history here includes 7b9b202f15448 (SN6140 S3 delay)
    and d152afd1cd7a6.
  - In mainline, the only later commits to this file are three unrelated
    quirk additions (b84bc6835a6b9, 84f01b7c17d32, dbfd3fb74ce4a).
  - No later mainline commit mentions b57f5571a3e8, so there are no
    follow-up fixes.
  - It is a standalone patch, not part of a series.
- **3.4 Author.** First-time contributor. The patch was applied by
  maintainer Takashi Iwai.
- **3.5 Prerequisites.** None. `git apply --check` of the upstream patch
  on v7.3.6 succeeds.

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` found the messages but couldn't fetch the
  thread, so I downloaded `t.mbox.gz` from lore directly.
  - v1 (2026-09-12): Takashi asked for a resubmit because the mailer had
    mangled whitespace, and asked the author to drop the "Sir/Madam"
    greeting and fix the name spelling. No technical objections.
  - v2 (2026-09-19) changelog:
    - moved the amp-caps override to PROBE, since at PRE_PROBE it was a
      silent no-op;
    - re-applies the routing via the automute hook;
    - unmutes at -30dB instead of 0dB;
    - added suspend/resume testing.
  - Takashi on 2026-09-28: "Applied to for-next branch now." The applied
    version is v2, the latest.
- **4.2 Reviewers.** Takashi Iwai (maintainer), linux-sound list, and
  perex.
- **4.3 Bug report.** None separate. The reporter is the author, who
  owns the hardware.
- **4.4 Series.** Standalone patch.
- **4.5 Stable discussion.** None found in the thread.

## Phase 5: Code semantics

- **5.1–5.3 Functions.** The new fixup function is reached only through
  `snd_hda_pick_fixup()` → `snd_hda_apply_fixup()` in `cx_probe`. That
  path uses the `cxt5066_fixups` table, the default branch that also
  covers SN6140 (0x14f11f87).
  - The hook is called from `call_update_outputs()` (generic.c), which
    runs on jack events.
  - With `suppress_auto_mute` set, `check_auto_mute_availability()`
    returns early (generic.c:4703).
- **5.4 Reachability.** Normal audio use on this laptop: boot, playback,
  jack events, resume.
- **5.5 Similar patterns.** `automute_hook` overrides already exist in
  this file (the headset-mode fixup at line 403). `suppress_auto_mute`
  is also used by sigmatel.c.

## Phase 6: This tree

- **6.1** `sound/hda/codecs/conexant.c` exists in v7.3.6, and the enum,
  fixup table and quirk-table context match the patch exactly. Without
  the quirk, this laptop's speaker is broken here too.
- **6.2** Clean apply (`git apply --check` returned 0).
- **6.3** No other fix for 19e5:329e is in the tree.

## Phase 7: Subsystem

- **7.1** HDA codec driver, PERIPHERAL/IMPORTANT: laptop audio.
- **7.2** Actively maintained, with frequent quirk additions that
  routinely go to stable.

## Phase 8: Impact and risk

- **8.1 Who is affected:** owners of the Huawei MateBook 14 with SSID
  19e5:329e.
- **8.2 Trigger:** every boot. The internal speaker is always silent
  unless a userspace workaround is used.
- **8.3 Severity:** MEDIUM-HIGH for those users. A core hardware
  function (the built-in speaker) doesn't work. It is not a crash.
- **8.4 Benefit vs risk:** high benefit for affected users. Risk to
  everyone else is near zero, because all new code runs only when that
  SSID matches.

## Phase 9: Synthesis

**For backporting:**
- It is a hardware quirk, which is an explicit stable exception.
- It fixes a completely silent internal speaker.
- The maintainer applied it after a review round.
- It was tested on real hardware, including suspend/resume.
- It applies cleanly, needs no prerequisites, and has no follow-up
  fixes.

**Against:**
- At 67 lines it is larger than a pin-table quirk.
- It went to for-next, not for-linus.
- There's a minor volume-reset behaviour on jack events, limited to this
  machine.

**Unresolved:** none that matter for the decision.

**Stable rules:**
1. Obviously correct and tested: PASS. Tested by the author; uses
   existing helpers.
2. Fixes a real bug: PASS. Silent speaker.
3. Important issue: PASS, as a hardware-enablement quirk (not a crash).
4. Small and contained: PASS. 67 lines, all behind one SSID.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

**Exception category:** hardware quirk/workaround (`SND_PCI_QUIRK` plus
fixup).

## Verification

- [Phase 1] Read the upstream commit b57f5571a3e88 message: tags are
  author SoB, Link and maintainer SoB only.
- [Phase 2] Diff: +67 lines in `conexant.c`, all reachable only through
  the new fixup ID for SSID 19e5:329e.
- [Phase 2] Confirmed each helper exists in this tree:
  `suppress_auto_mute`/`automute_hook` (generic.h:213/277),
  `snd_hda_gen_update_outputs` (generic.c:4425, exported),
  `snd_hda_override_conn_list` (hda_codec.h:372),
  `query_amp_caps`/`snd_hda_override_amp_caps` (hda_local.h:516-517).
- [Phase 3] `git describe` on HEAD gives v7.3.6. `git describe
  --contains b57f5571a3e88` gives v7.4-rc1~….
- [Phase 3] `git blame` line 1166: d152afd1cd7a6 (the Huawei 19e5:3289
  quirk) is present.
- [Phase 3] `git log b57f5571a3e88..origin/master -- conexant.c`: three
  unrelated quirk additions, no follow-ups to this commit.
- [Phase 4] `b4 dig -a` matched the patch-id but couldn't fetch the
  thread. Fetched the lore mbox: v1 got a whitespace/format NAK, v2 was
  "Applied to for-next".
- [Phase 4] Decoded the v2 attachment changelog: amp-caps override moved
  to PROBE, routing re-applied via the hook, -30dB unmute.
- [Phase 5] `check_auto_mute_availability()` returns early on
  `suppress_auto_mute` (generic.c:4703). `call_update_outputs()` uses
  `automute_hook`.
- [Phase 5] `cx_probe`: SN6140 (0x14f11f87) goes through the default
  branch to the `cxt5066_fixups` table, where the quirk is added.
- [Phase 6] The upstream patch applied with `git apply --check` succeeds
  on v7.3.6.
- UNVERIFIED: how many units with SSID 19e5:329e exist; there is only
  the author's single report.

**YES**

 sound/hda/codecs/conexant.c | 67 +++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 9bfdbf5c90325..91cbd728372f1 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -312,6 +312,7 @@ enum {
 	CXT_FIXUP_HP_A_U,
 	CXT_FIXUP_ACER_SWIFT_HP,
 	CXT_FIXUP_HUAWEI_MATEBOOK_HP,
+	CXT_FIXUP_MATEBOOK14_SN6140,
 };
 
 /* for hda_fixup_thinkpad_acpi() */
@@ -817,6 +818,67 @@ static void cxt_fixup_hp_a_u(struct hda_codec *codec,
 		cxt_setup_gpio_unmute(codec, 0x2);
 }
 
+/* Huawei MateBook 14 (SN6140): the speaker output follows the headphone
+ * pin's connection select in hardware.  Both pins must be routed to the
+ * shared DAC 0x10, which carries the playback stream; the generic
+ * parser mutes that DAC when no headphone is plugged, silencing the
+ * speaker.  Suppress the auto-mute, bind the speaker pin to the shared
+ * DAC, remove its mute switch and keep it unmuted; the auto-mute hook
+ * re-applies the routing after every output update.
+ */
+static void cxt_mb14_route_unmute(struct hda_codec *codec)
+{
+	/* route both pins to the shared DAC 0x10, enable the speaker
+	 * EAPD and unmute the DAC at a moderate gain; the vmaster
+	 * volume takes over once userspace starts
+	 */
+	snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL, 0);
+	snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_CONNECT_SEL, 0);
+	snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE, 0x02);
+	snd_hda_codec_amp_stereo(codec, 0x10, HDA_OUTPUT, 0,
+				 HDA_AMP_VOLMASK | HDA_AMP_MUTE, 0x40);
+}
+
+static void cxt_mb14_automute(struct hda_codec *codec)
+{
+	snd_hda_gen_update_outputs(codec);
+	cxt_mb14_route_unmute(codec);
+}
+
+static void cxt_fixup_matebook14_sn6140(struct hda_codec *codec,
+					const struct hda_fixup *fix, int action)
+{
+	struct conexant_spec *spec = codec->spec;
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE) {
+		static const hda_nid_t dac_0x10[] = { 0x10 };
+
+		spec->gen.suppress_auto_mute = 1;
+		spec->gen.automute_hook = cxt_mb14_automute;
+		/* Bind the speaker pin to the shared DAC 0x10.
+		 */
+		snd_hda_override_conn_list(codec, 0x17, 1, dac_0x10);
+		return;
+	}
+	if (action == HDA_FIXUP_ACT_PROBE) {
+		unsigned int caps;
+
+		/* Remove the mute switch on the shared DAC so that
+		 * userspace (WirePlumber) cannot mute it when the
+		 * headphone route becomes unavailable (e.g. after
+		 * resume).  Must be done here: the codec regmap is not
+		 * available at pre-probe time.
+		 */
+		caps = query_amp_caps(codec, 0x10, HDA_OUTPUT);
+		snd_hda_override_amp_caps(codec, 0x10, HDA_OUTPUT,
+					  caps & ~AC_AMPCAP_MUTE);
+		return;
+	}
+	if (action != HDA_FIXUP_ACT_INIT)
+		return;
+	cxt_mb14_route_unmute(codec);
+}
+
 /* ThinkPad X200 & co with cxt5051 */
 static const struct hda_pintbl cxt_pincfg_lenovo_x200[] = {
 	{ 0x16, 0x042140ff }, /* HP (seq# overridden) */
@@ -1062,6 +1124,10 @@ static const struct hda_fixup cxt_fixups[] = {
 			{ }
 		},
 	},
+	[CXT_FIXUP_MATEBOOK14_SN6140] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cxt_fixup_matebook14_sn6140,
+	},
 };
 
 static const struct hda_quirk cxt5045_fixups[] = {
@@ -1164,6 +1230,7 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK(0x17aa, 0x397b, "Lenovo S205", CXT_FIXUP_STEREO_DMIC),
 	SND_PCI_QUIRK_VENDOR(0x17aa, "Thinkpad/Ideapad", CXT_FIXUP_LENOVO_XPAD_ACPI),
 	SND_PCI_QUIRK(0x19e5, 0x3289, "Huawei Matebook", CXT_FIXUP_HUAWEI_MATEBOOK_HP),
+	SND_PCI_QUIRK(0x19e5, 0x329e, "Huawei MateBook 14", CXT_FIXUP_MATEBOOK14_SN6140),
 	SND_PCI_QUIRK(0x1c06, 0x2011, "Lemote A1004", CXT_PINCFG_LEMOTE_A1004),
 	SND_PCI_QUIRK(0x1c06, 0x2012, "Lemote A1205", CXT_PINCFG_LEMOTE_A1205),
 	SND_PCI_QUIRK(0x1d05, 0x3012, "MECHREVO Wujie 15X Pro", CXT_FIXUP_HEADSET_MIC),
-- 
2.53.0

