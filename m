Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18620606A33D
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=PWg0nHEG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7anxuhS
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 97F87608E1;
	Mon, 21 Dec 2026 19:03:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 97F87608E1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876194;
	bh=p0NxvEdVr+T9aBZp//II3hDTLAwFOasTp7F6QGF+TeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=PWg0nHEGkZnDIiOONOUNAKvuWA8h8dPVZlv3a8DccE8iRO4bfVfLaeBy97y/ioUWC
	 gwgVuxLn/iSR6fXBDMWOHX+3+5srmHJ6kZvPSHG5K8fMtOiQI4WYUVftW1Z5TNNYvI
	 A4lWvlc93skAq/pwUH/CwRahi3jG9JD5J5kmTeBA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D7387F89C92; Mon, 21 Dec 2026 18:48:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4D49BF89C90;
	Mon, 21 Dec 2026 18:48:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E4FEDF89627; Mon, 21 Dec 2026 18:48:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875323;
	b=qmpOb6UvM/l1Sq2t/7wG8tDvM6miDOzgK/w7Z0W+5rS2h/YN6A4kT6TynVle7e/EQUvK
	 AwuqtZx3xmiHQE+RRbnniD3Q1+5cZ/5l30430X8H/2VFTOMJ0kMmWZZZhQJfRcfqWF/iR
	 SjCsn0zfOHWHfvghFXpVdajyUZPIMNBQFtbacBumYXNobxA1DqxzX2+KTLcrCT7QGtWNF
	 qzH2+Cuv3/+veA8P7GrtEhtO9xZCKzII5b7cUz/0ETG6t0zWwVHyOrgaTwNXr29mcs31E
	 rkn17lkWw0+HZVZDmCML1U+4iSxAJ9r3OgOPxBfftIq6Ad1qKB0Wh+TvgCBXkZrBaxA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875323;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=p0NxvEdVr+T9aBZp//II3hDTLAwFOasTp7F6QGF+TeU=;
	b=Jns8N48kRjkLF4aKp59HNQQOyZ9Gvri/3AhMzKze0X8bQ05rGkBqHVUIEov8lY3Zsf+h
	 +nQJh7+DhqR/v2jsgYsI67RMqCmpmZqm2m48EEACCrE0F2Z0tP4JJC6d52Dz7P8VJ6IJb
	 kQPuFLQrk1c6PhZhCswa5MGADqV7oGw4s14BRBlPlpUnL+tJUVxPYHR8JIWLmei/K7DEW
	 tF3hTlFyvTe7W/6GDQLIQbrYgjICzkyAkuRUDhALeYVS31cdxiFFBpqx0JZgnDqQNTlcJ
	 F+SMY87uXSAQfsOX77U8j2FgHtCShu+EQdAQ/VMkV0JUM3JIvSQaxtW5L3l0It+PEhA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=V7anxuhS;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BFF5BF805FD
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:48:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BFF5BF805FD
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=V7anxuhS
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9265145995;
	Mon, 21 Dec 2026 17:48:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804621F000DB;
	Mon, 21 Dec 2026 17:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875320;
	bh=3DuvlI1wRU8YtyekL3lHrTY6oYiIH00kREqDboogigc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V7anxuhSQde8ivYw8zqGMyK4K5iJvGmmITjfbUZYx5heM6Q5pT+NY0zbnoLy4bz+F
	 AXWg40ZD8ydh6Cp9rlifvMOqkGpoDo3wl95bkjYttvaX3n/jIpmTtZsymJ/HBCegxk
	 7rOo/+3FvM8fBM1+s21uUPFVAiloI3j8TCFt109VagkNNJ0ztWnPFCivJp8XIv7rOA
	 xB3ee9yce9hMvBHM22/9Sl41P14jf1dwUfGW7pm68MXJP2aMNKWFCOhpVvZtdZMhp8
	 ljCDgquAVe2Y+2Zyq+ybFx63vKxSC0DjDZscJpbBABvKhLNJRUxye2OS0xSYEz9DqM
	 otXYYbOhHyI3Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cen Zhang <zzzccc427@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: opl3: Clear voice channels before
 freeing their sets
Date: Mon, 21 Dec 2026 12:07:50 -0500
Message-ID: <20261221171316.1184659-1155-sashal@kernel.org>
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
Message-ID-Hash: XJVUPWNVO6OD75IMC2KTSJSIEOPHZXE5
X-Message-ID-Hash: XJVUPWNVO6OD75IMC2KTSJSIEOPHZXE5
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XJVUPWNVO6OD75IMC2KTSJSIEOPHZXE5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Cen Zhang <zzzccc427@gmail.com>

[ Upstream commit 02b1d5127f37683448ef35798b3a6310d1d38761 ]

The card-owned OPL3 voice array survives sequencer-driver unbind, but
its chan pointers refer to the native or OSS port's channel set. Neither
port's private_free callback clears those pointers before freeing its set.

A direct NOTEON in the initial SYNTH mode can leave a voice allocated
without a subscription. Even with fix_dur zero and no timer, unbind and
rebind followed by direct PITCHBEND can read the old channel:

  Sequencer driver unbind/rebind      Direct PITCHBEND
  -----------------------------      ----------------
  snd_seq_delete_kernel_client()
    port_free()
      free channel set
  snd_opl3_seq_probe()
    allocate new channel set
                                     snd_opl3_pitch_ctrl()
                                       snd_opl3_update_pitch()
                                         old voice->chan is non-NULL
                                         snd_opl3_calc_pitch()
                                           read freed channel

Clearing only note_off_check or the voice state does not protect this
path: snd_opl3_update_pitch() tests the channel pointer itself.

Key off active voices before clearing their channel pointers, delayed-
note flags and state under voice_lock. Direct events need no
subscription, so port deletion need not call synth_unuse() to reset the
hardware. Merely marking a keyed-on voice off would retain hardware
KEYON and cause a later note to miss the key-on transition. Reuse
snd_opl3_kill_voice() before either channel set is freed.

Visit higher-numbered voices first. In initial SYNTH mode, direct
NOTEON events map channels to fixed voices without reserving them through
the allocator: a 4-op primary can coexist with an independently keyed-on
2-op partner at voice + 3. Killing the primary clears that partner's
software state without keying off its register. Ascending cleanup would
then skip the partner. Retiring the partner first guarantees its key-off
before the primary can change its state, on both register banks.

The lock also excludes a timer or pitch update already using a voice.
Both private_free callbacks must do the cleanup because an in-flight OSS
event can refill the shared voice array after the native port has been
drained and freed. That event can only reference its own still-live set;
the OSS callback's final cleanup retires that reference before freeing
its set as well.

Assisted-by: LLM
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/pm-pmb-4552c4e605507d8d9b16-v9-70247b8436e10e26d324-2@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: **YES** for v7.3.6. This is a real, long-standing use-
after-free with an 18-line fix that applies cleanly and only runs when
the sequencer client is torn down.

## Phase 1: Commit message
- **1.1** Subsystem is `ALSA: opl3`, the verb is "Clear". The intent is
  to stop OPL3 voices from keeping pointers into a MIDI channel set
  after that set has been freed.
- **1.2** Tags:
  - `Assisted-by: LLM`
  - `Signed-off-by:` Cen Zhang (author) and Takashi Iwai (ALSA
    maintainer)
  - `Link:` to patch.msgid (v4, patch 2/3)
  - No Reported-by, Tested-by, Fixes or Cc: stable.
- **1.3** The bug: `opl3->voices[]` belongs to the card, but
  `voices[].chan` points into the native or OSS port's channel set. The
  two `private_free` callbacks free those sets without clearing the
  pointers. After a sequencer-driver unbind and rebind, a direct
  PITCHBEND goes `snd_opl3_pitch_ctrl()` → `snd_opl3_update_pitch()`,
  which passes the `vp->chan == NULL` check and then
  `snd_opl3_calc_pitch()` reads the freed channel. The delayed note-off
  timer also passes the stale `vp->chan` to
  `snd_opl3_note_off_unsafe()`.
- **1.4** It is an explicit UAF fix, not hidden behind cleanup wording.

## Phase 2: Diff
- **2.1** 18 lines added, nothing removed, across 4 files:
  - new `snd_opl3_clear_voices()` in `opl3_midi.c`
  - one call each in `snd_opl3_synth_free_port()` and
    `snd_opl3_oss_free_port()`
  - a prototype in `opl3_voice.h`
- **2.2** Before: the channel set was freed while `voices[].chan` still
  pointed into it. After: under `voice_lock`, every active voice is
  keyed off in hardware through the existing `snd_opl3_kill_voice()`,
  and then `chan`, `note_off_check` and `state` are cleared, all before
  the set is freed.
- **2.3** Category is memory safety (UAF read). In SYNTH mode the timer
  path takes a garbage `chan->number` from freed memory and uses it to
  index `snd_opl3_oss_map[]`. The only bound is `< MAX_OPL3_VOICES` on a
  signed int, so a negative value is possible. That corruption path is
  theoretical; I did not demonstrate it.
- **2.4** The fix looks correct.
  - It walks voices in descending order. That ordering was a v4 change
    in response to the Sashiko finding that ascending order could leave
    a 4-op partner keyed on.
  - The lock nesting `voice_lock` → `opl3->command` is the same as the
    existing note-off path.
  - Regression risk is very low. The new code only runs at port free,
    which happens only when the sequencer client is deleted. The OSS
    port is created at probe time and is not deleted on OSS close
    (checked in `opl3_oss.c`), so normal playback is unaffected.

## Phase 3: Git history
- **3.1** `git blame`: both `free_port` callbacks and the `vp->chan ==
  NULL` check come from `^1da177e4c3f41` (2.6.12) or `5b1646a8eceff0`
  (2005). The bug has existed since the start of git history.
- **3.2** There is no Fixes: tag to follow.
- **3.3** This is patch 2/3 of a v4 series in mainline:
  - `a71cef6f64115`: initialize the timer before publishing a port
  - this patch: `02b1d5127f376`
  - `9194d8dd4196f`: `timer_shutdown_sync()` in `seq_remove`

  Each one fixes a separate lifetime bug. This patch needs neither of
the others: `git apply --check` succeeds on v7.3.6 without patch 1.
Patch 3 also applies cleanly here.
- **3.4** The author is an outside contributor. The maintainer applied
  all three patches.
- **3.5** No prerequisites. `guard(spinlock_irqsave)` is already used in
  this file, `snd_opl3_kill_voice()` is defined above the new function,
  and the call sites and new function all build into `snd-opl3-synth`
  (checked the Makefile), so no export is needed.

## Phase 4: Mailing list
- **4.1** `b4 dig`: the series went through v1 (a single patch), v2, v3
  and v4. The applied version is the latest (v4, 2026-10-25).
  - Takashi's reply to v1 pointed the author to the Sashiko findings.
  - Sashiko's review of v3 found the 4-op partner key-off problem, which
    v4 fixed.
  - Takashi on v4: "Applied all three patches now."
- **4.2** Sent to perex, tiwai, linux-sound and LKML.
- **4.3** No bug report or reproducer. The bug was found by LLM-assisted
  code analysis.
- **4.4** Series context as in 3.3.
- **4.5** A lore search for opl3 threads since 2026-10-01 turned up only
  this series and its v1. I saw no stable-specific discussion and no
  NAKs.

## Phase 5: Code semantics
- **5.1** New function `snd_opl3_clear_voices()`, called from the two
  `private_free` callbacks.
- **5.2** Those callbacks run only from `port_free()` in `seq_ports.c`,
  after `snd_use_lock_sync()` and after unsubscribe. That context can
  sleep and holds no lock that conflicts with `voice_lock`.
- **5.3** It calls `snd_opl3_kill_voice()`, which writes the hardware
  KEYON register.
- **5.4** Reachability:
  - Setting up the bad state needs a privileged unbind/rebind of the
    snd_seq driver, or `rmmod`/`modprobe` of `snd-opl3-synth`.
  - After that, any user with `/dev/snd/seq` access can send a direct
    PITCHBEND that reads the freed set.
  - A pending fixed-duration note timer reaches the same stale pointer.
- **5.5** I did not search other drivers for the same pattern. Within
  opl3, the same stale pointer is reached from both the pitch path and
  the timer path.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6 and the buggy code is present unchanged.
- **6.2** The patch applies cleanly (`git apply --check` returns 0).
- **6.3** No equivalent fix is already in this tree.

## Phase 7: Subsystem
The affected area is the ALSA OPL3 FM synth: a peripheral, mature
driver. It is used by legacy ISA cards and several PCI cards (cmipci,
ymfpci, als4000 and others), and by emulated AdLib/SB16 in VMs.

## Phase 8: Impact and risk
- **Who is affected:** systems with an OPL3 device and the sequencer
  driver loaded.
- **Trigger:** needs root to rebind the driver or reload the module,
  then an ordinary sequencer user sends an event.
- **Failure mode:** a UAF read of freed slab memory, which KASAN would
  flag. There is a theoretical out-of-bounds index into the voice array.
  Severity: medium to high.
- **Risk:** very low. 18 lines, teardown-only, and it reuses an existing
  helper.

## Phase 9: Synthesis
**For:**
- Real UAF present since 2.6.12.
- Tiny, self-contained fix that applies cleanly.
- Four review rounds, a design issue caught and fixed before merge,
  applied by the maintainer.
- Only touches the teardown path.

**Against:**
- Setting up the trigger needs root.
- Legacy hardware.
- No reported crash.

**Stable rules:**
1. Obviously correct: PASS (reviewed, simple logic under an existing
   lock).
2. Real bug: PASS (code-verified UAF).
3. Important: PASS (memory safety).
4. Small: PASS (+18 lines).
5. No new features: PASS (internal helper only).
6. Applies: PASS.

No exception category applies. Patches 1/3 and 3/3 are worth considering
on their own merits, but this one does not depend on them.

## Verification
- [Phase 1] Read the full message of mainline commit `02b1d5127f376` in
  origin/master. Tags as listed; no Fixes, Cc: stable or Reported-by.
- [Phase 2] Read `snd_opl3_kill_voice`, `snd_opl3_update_pitch`,
  `snd_opl3_pitch_ctrl`, `snd_opl3_timer_func`, `snd_opl3_calc_pitch`
  and both `free_port` callbacks in v7.3.6. Confirmed that the stale
  `vp->chan` is dereferenced and that `snd_midi_channel_free_set()` does
  a `kfree`.
- [Phase 2] Confirmed the OSS port is created only at probe time
  (`snd_opl3_init_seq_oss`) and not deleted on OSS close.
- [Phase 3] `git blame` attributes the code to `1da177e4c3f41` and
  `5b1646a8eceff0` (2005).
- [Phase 3] `git show` on `a71cef6f64115` and `9194d8dd4196f`: separate
  fixes, no dependency from this patch on them.
- [Phase 3] `git apply --check` on v7.3.6 succeeds for this patch and
  for patch 3/3.
- [Phase 3] `merge-base --is-ancestor`: the commit is in v7.4-rc1.
- [Phase 4] `b4 dig -a`: v2, v3 and v4 found. `b4 dig -m`: read
  Takashi's "Applied all three patches now."
- [Phase 4] Pulled the replies with `lei`: Sashiko's v3 finding (fixed
  by the descending loop in v4) and Takashi's v1 reply.
- [Phase 5] `seq_ports.c` `port_free()`: `private_free` runs after
  `use_lock` is drained and subscribers are cleared, with no conflicting
  locks held.
- [Phase 5] Makefile: the new function and both callers are all in `snd-
  opl3-synth`.
- [Phase 6] `git describe`: v7.3.6.
- Not verified: no runtime reproduction or KASAN run, and no compile
  test. Whether the theoretical out-of-bounds index can actually happen
  was not tested. Neither affects the verdict, which rests on the UAF
  read confirmed from the code.

**YES**

 sound/drivers/opl3/opl3_midi.c  | 15 +++++++++++++++
 sound/drivers/opl3/opl3_oss.c   |  1 +
 sound/drivers/opl3/opl3_seq.c   |  1 +
 sound/drivers/opl3/opl3_voice.h |  1 +
 4 files changed, 18 insertions(+)

diff --git a/sound/drivers/opl3/opl3_midi.c b/sound/drivers/opl3/opl3_midi.c
index 6d3c5b5a35ffc..de611214cdac3 100644
--- a/sound/drivers/opl3/opl3_midi.c
+++ b/sound/drivers/opl3/opl3_midi.c
@@ -632,6 +632,21 @@ static void snd_opl3_kill_voice(struct snd_opl3 *opl3, int voice)
 
 }
 
+void snd_opl3_clear_voices(struct snd_opl3 *opl3)
+{
+	int i;
+
+	guard(spinlock_irqsave)(&opl3->voice_lock);
+	/* A 4-op primary clears its higher-numbered partner's state. */
+	for (i = MAX_OPL3_VOICES - 1; i >= 0; i--) {
+		if (opl3->voices[i].state > 0)
+			snd_opl3_kill_voice(opl3, i);
+		opl3->voices[i].chan = NULL;
+		opl3->voices[i].note_off_check = 0;
+		opl3->voices[i].state = SNDRV_OPL3_ST_OFF;
+	}
+}
+
 /*
  * Release a note in response to a midi note off.
  */
diff --git a/sound/drivers/opl3/opl3_oss.c b/sound/drivers/opl3/opl3_oss.c
index 6d39b2b77b80c..1f01d27955fe9 100644
--- a/sound/drivers/opl3/opl3_oss.c
+++ b/sound/drivers/opl3/opl3_oss.c
@@ -41,6 +41,7 @@ static void snd_opl3_oss_free_port(void *private_data)
 {
 	struct snd_opl3 *opl3 = private_data;
 
+	snd_opl3_clear_voices(opl3);
 	snd_midi_channel_free_set(opl3->oss_chset);
 }
 
diff --git a/sound/drivers/opl3/opl3_seq.c b/sound/drivers/opl3/opl3_seq.c
index 99d53dd1a36ea..1004a7df1b8cf 100644
--- a/sound/drivers/opl3/opl3_seq.c
+++ b/sound/drivers/opl3/opl3_seq.c
@@ -152,6 +152,7 @@ static void snd_opl3_synth_free_port(void *private_data)
 {
 	struct snd_opl3 *opl3 = private_data;
 
+	snd_opl3_clear_voices(opl3);
 	snd_midi_channel_free_set(opl3->chset);
 }
 
diff --git a/sound/drivers/opl3/opl3_voice.h b/sound/drivers/opl3/opl3_voice.h
index be9ccca2d9523..aa81512d23c9a 100644
--- a/sound/drivers/opl3/opl3_voice.h
+++ b/sound/drivers/opl3/opl3_voice.h
@@ -13,6 +13,7 @@ int snd_opl3_synth_use_inc(struct snd_opl3 * opl3);
 void snd_opl3_synth_use_dec(struct snd_opl3 * opl3);
 int snd_opl3_synth_setup(struct snd_opl3 * opl3);
 void snd_opl3_synth_cleanup(struct snd_opl3 * opl3);
+void snd_opl3_clear_voices(struct snd_opl3 *opl3);
 
 /* Prototypes for opl3_midi.c */
 void snd_opl3_note_on(void *p, int note, int vel, struct snd_midi_channel *chan);
-- 
2.53.0

