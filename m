Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48DA606CBA3
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ccJS5v8x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2UCpB6o
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5C01F6038B;
	Mon, 21 Dec 2026 18:29:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5C01F6038B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874177;
	bh=Q4Deh18UYqZE8A8ZQ67ELdYHzZL95uoSnFETSo2qZik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ccJS5v8xym0e9ABfVyXJbh8+JoR48bkAfyzMQTojtZaALxCrIYcGX5aAH6i5KFohS
	 a9QwWQ/dHNTSNNhM2rwfrH57+N0f4rnAMoQxdlXtcUAsredLjo6NfF/d/k/dmxXNNd
	 rJz7i5IqltAIZ/vAldwShHhQPWS+wrBFg6IOmvwQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 40E7BF808CA; Mon, 21 Dec 2026 18:25:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 00723F80C76;
	Mon, 21 Dec 2026 18:25:43 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CFF1BF8068E; Mon, 21 Dec 2026 18:25:37 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873936;
	b=IIPDuDQ9SrqvqEBRCgT99NPUWAKnO1UxTGeSdHGF3U29a31xjXOgJ0khQuxDJh3JeK5w
	 7W7dNWhYDEC7gl4kdXTcaRb0lIiDbZf7SZJwj8TG2yyNqlCCncZB2fdu4VuV39KcCTUpp
	 +w+kNHxkVv+smk6WCoXMrSO3Ly1RvqDTuyomkoFL09VAp+I+oGp/pRRqnVEDn2fBeHYFa
	 jnQ5X743E/gsWESV2Qy9ETK5jGqM7wr89+XTyVEkIRbOVxa/rKMeYYihDbN73tg6gp0Qa
	 DuE7AC9XQZcDEMQAErhyKO/gs1vflfZd2eszQ881g7mnmERzn19yIUKyYK8jQ8VUyMw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873936;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Q4Deh18UYqZE8A8ZQ67ELdYHzZL95uoSnFETSo2qZik=;
	b=TB815MvjQ7eSzfOVu/a9gf/db2pAvBMLX0pE9APrmhRU2uCnsv4oCG7x1+wBDYxebd+d
	 dcXsm7fFw5krZJ0yswNgt0gStRiaGmitGFq5VbePtiYfC3yBJS9IC3MMGccBBYiYCC1Hg
	 CToZtZ4p+owdR7T4JlU2i20a/h0trVf2gykQBw5RQy+rv+KcAGYctzja08QZm2zEE9yMB
	 7I9wiYva8yQA0odieOSHECthKcLa0dy+kNmmW6uRO94li/6T6BHRyoGK/oMJNy5Md+X0E
	 SHo//3MCccujW3EjLv2GY2zp+zCm7VcK0/awujR3NuNvW8EgWp48heJXF/1ZFOSSBGQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=M2UCpB6o;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1FF96F8067A
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:25:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1FF96F8067A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=M2UCpB6o
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9695A40457;
	Mon, 21 Dec 2026 17:25:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F66C1F000E7;
	Mon, 21 Dec 2026 17:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873933;
	bh=BS3fvwgQGNpENWA+MCsc6+7yrattAnQWzUzzZYXplEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M2UCpB6oxQHY1TTB+bJRne0le7B0Djw7Tax4fuZf4aooufFzKWemvOY51VoxxFNS/
	 G55s028vT6MngEihzKRRe9RibS9gmaoyiY3Ie6xMwtus/wYnUJpAJEs/Y3I6KrNIDj
	 bowHZpFfeGGcb21Ei5bQ+tDl1axsFjBmO3exiNDks5Nso1crMxjlLvWC3DntAfUnCd
	 AgxLVs55b92BIejPklWMuiDVywxrTiX7Tm57EgpbkHBK1YWdiolsr83Gqy4chNr/sD
	 1ybyZFsJDwnp+4xsR4b/arirSb9o6xp+SioK+HZub80TRrfP+tPlYT/LYGW+S76Ecg
	 RHUQ5qlaiCg7Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: pcm: Fix TOCTOU state overwrite in
 snd_pcm_drop()
Date: Mon, 21 Dec 2026 11:55:11 -0500
Message-ID: <20261221171316.1184659-396-sashal@kernel.org>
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
Message-ID-Hash: YPBC6WUUFLY7SNQCDGJMV2JBNM4MYXAE
X-Message-ID-Hash: YPBC6WUUFLY7SNQCDGJMV2JBNM4MYXAE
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YPBC6WUUFLY7SNQCDGJMV2JBNM4MYXAE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit c0a10d0e0e0d35361d2c81e1192db66ba726475d ]

snd_pcm_drop() checks the current state at the beginning, and bails
out if it's in an invalid state (OPEN or DISCONNECTED).  However,
since the check is done before the PCM stream lock, this can lead to a
Time-of-Check to Time-of-Use (TOCTOU) race against the other forcible
state change like the device disconnection like below:

  CPU 0				CPU 1
  -----				-----
  snd_pcm_drop()
    runtime->state check
				snd_pcm_dev_disconnect()
				guard(pcm_stream_lock_irq)
				runtime->state = SNDRV_PCM_STATE_DISCONNECTED
    guard(pcm_stream_lock_irq)
    snd_pcm_stop(SNDRV_PCM_STATE_SETUP) <== inconsistent state

For avoiding the inconsistent state change, this patch moves the
runtime state check inside the stream lock guard.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261007172051.13240-3-tiwai@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c0a10d0e0e0d` to the checked-out Linux v7.3.6 tree.** An in-
flight PCM `DROP` can return success and change a disconnected stream to
`SETUP`, including in the status page visible to userspace. Moving the
existing lock guard closes that race for an unlinked stream. The
upstream patch applies cleanly, and the patched source compiles against
this checkout.

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `git show` identifies subsystem `ALSA: pcm`, action
`Fix`, and intent to prevent a state overwrite in `snd_pcm_drop()`. |
| 1.2 Tags | The complete trailers are `Reported-by: Sashiko <sashiko-
bot@kernel.org>`, `Signed-off-by: Takashi Iwai <tiwai@suse.de>`, and
`Link: https://patch.msgid.link/20261007172051.13240-3-tiwai@suse.de`.
There is one reporter and no independent test or review trailer. |
| 1.3 Body | The author describes disconnect setting `DISCONNECTED`
after drop has validated the state but before drop acquires the lock.
Drop then requests `SETUP`. The message supplies the ordering but gives
no affected version, crash trace, or observed incident count. [Original
submission](https://patch.msgid.link/20261007172051.13240-3-
tiwai@suse.de) |
| 1.4 Hidden fix | The subject and body explicitly identify the race.
The diff implements the stated fix. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat` reports **1 insertion and 1
deletion**, both in `snd_pcm_drop()` in `sound/core/pcm_native.c`. This
is one moved line in one hunk. |
| 2.2 Before and after | Previously, drop tested `OPEN` and
`DISCONNECTED`, then acquired the stream lock. With the patch, it
acquires the lock first. An invalid state still returns `-EBADFD`. A
valid state follows the existing pause and stop paths. [Local drop
function](file-placeholder) |
| 2.3 Mechanism | Local `snd_pcm_dev_disconnect()` sets `DISCONNECTED`
under the same stream lock. `snd_pcm_pre_stop()` rejects only `OPEN`, so
it accepts `DISCONNECTED`. `snd_pcm_post_stop()` then writes the
requested `SETUP` state. This verifies the overwrite in the local code.
[Disconnect writer](/home/sasha/linux-cve/sound/core/pcm.c:1103) · [Stop
callbacks](/home/sasha/linux-cve/sound/core/pcm_native.c:1558) |
| 2.4 Fix quality | On an unlinked stream, validation and stop now
serialize with disconnect. The guard’s cleanup releases the lock on the
early return. The extra work on a rejected request is one acquisition of
the existing lock. The linked-stream qualification is recorded in step
5.3. [PCM guard definition](/home/sasha/linux-
cve/include/sound/pcm.h:679) · [Cleanup definition](/home/sasha/linux-
cve/include/linux/cleanup.h:301) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Line blame points to `f0061c18c169f` for the
`runtime->state` spelling and `650224fe8d5f6` for the guard spelling.
Function history shows the unlocked `OPEN` check in the v2.6.12-rc2 Git
import. `de1b8b93a0ba0` added `DISCONNECTED` to that unlocked check and
is an ancestor of v2.6.19. `9b0573c07f278` added the stream lock on the
disconnect side and is an ancestor of v3.7. All four later commits are
ancestors of local `HEAD`. |
| 3.2 `Fixes` target | The candidate has no `Fixes:` trailer. The origin
above was established from blame, function history, the historical
diffs, and release-tag ancestry. |
| 3.3 File history | The last 20 local changes to `pcm_native.c` include
fixes for drain/unlink, DMA synchronization, and unlocked reads in other
operations. The local drop function still has the vulnerable ordering.
The submission was patch 2 of 8. |
| 3.4 Author | Local `MAINTAINERS` lists Takashi Iwai as a sound
maintainer. His path-limited history includes PCM drain/unlink and DMA
synchronization fixes. [SOUND maintainers](/home/sasha/linux-
cve/MAINTAINERS:25610) |
| 3.5 Dependencies | Upstream `c1d6580f70951` makes drop propagate
`snd_pcm_stop()` errors. Ancestry and source inspection confirm v7.3.6
lacks that change. It touches different lines, and the candidate applies
and builds without it. Later upstream sync-stop changes address a
separate operation. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig -c`, `-a`, and the retrieved
mailboxes identified v1, v2, and v3. All three copies of patch 2 have
the same Git patch ID, `10e5b039f938b2e99aceb200601896dbf4fd9b2a`,
matching the commit. V3 was the latest revision found. The retrieved
threads contained no review reply or objection to patch 2. [V3
patch](https://patch.msgid.link/20261007172051.13240-3-tiwai@suse.de) |
| 4.2 Recipients | `b4 dig -w` listed Takashi Iwai, `linux-
sound@vger.kernel.org`, and `linux-kernel@vger.kernel.org`. The author
is a maintainer. Independent reviewer endorsement remains unverified. |
| 4.3 Report | The patch and cover letter attribute the finding to
Sashiko. The archive search did not establish a separate incident
report, a sanitizer result, or the number of affected users. [Series
cover
letter](https://patch.msgid.link/20261007172051.13240-1-tiwai@suse.de) |
| 4.4 Series | The cover letter assigns the revision changes to USB
mixer patches 5 and 7. Its diffstat attributes only two changed lines to
`pcm_native.c`. The isolated build confirms patch 2 can stand alone
here. |
| 4.5 Stable discussion | The retrieved discussions and stable-list
search established no nomination, objection, or reason to exclude this
fix. Direct archive requests returned HTTP 403 or 503 on some paths,
including the exact-subject stable search. The positive submission and
revision findings above were recovered through `b4`. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | The diff changes only `snd_pcm_drop()`. [Local
function](/home/sasha/linux-cve/sound/core/pcm_native.c:2264) |
| 5.2 Callers | `git grep` found three direct callers:
`snd_pcm_common_ioctl()`, `snd_pcm_kernel_ioctl()`, and
`snd_pcm_release_substream()`. The ordinary file-release caller holds
`pcm->open_mutex`, which disconnect also takes. The native ioctl path
independently establishes reachability. [Release
path](/home/sasha/linux-cve/sound/core/pcm_native.c:2960) · [Ioctl
dispatch](/home/sasha/linux-cve/sound/core/pcm_native.c:3502) |
| 5.3 Callees and scope | Drop can call `snd_pcm_pause()` and calls
`snd_pcm_stop()` on the valid path. Both use `snd_pcm_action()`. An
unlinked stream goes directly through the single-stream callbacks. For a
linked stream, `snd_pcm_stream_group_ref()` can temporarily release the
stream lock when group-lock acquisition contends. The patch closes the
initial unlocked-check window, but complete serialization of every
linked-stream case is unverified. [Group-lock
acquisition](/home/sasha/linux-cve/sound/core/pcm_native.c:1388) |
| 5.4 User reachability | Playback and capture register
`snd_pcm_ioctl()`. Its common dispatcher performs an earlier state
check, releases that check’s lock, and dispatches
`SNDRV_PCM_IOCTL_DROP`. Card disconnect replaces file operations for
subsequent calls, then invokes device disconnect callbacks. A drop
already inside the dispatcher can therefore overlap PCM disconnect. [PCM
file operations](/home/sasha/linux-cve/sound/core/pcm_native.c:4267) ·
[Card disconnect](/home/sasha/linux-cve/sound/core/init.c:511) |
| 5.5 Similar patterns | `snd_pcm_prepare()` already evaluates state
under `pcm_stream_lock_irq` before deciding whether to pause or stop.
The same guard is established practice in this file. [Prepare
path](/home/sasha/linux-cve/sound/core/pcm_native.c:2052) |

### Phase 6 — Checked-out tree and testing

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned **v7.3.6** at
`1a0388846138`. The Makefile independently reports `7.3.6`. Inspection
of `HEAD` and the working file confirmed the check precedes the guard.
[Local source](/home/sasha/linux-cve/sound/core/pcm_native.c:2273) |
| 6.2 Applicability and tests | `git apply --check --verbose` succeeded
with a 19-line offset and no edits. I applied the upstream diff to a
temporary copy of the `HEAD` file and compiled `pcm_native.o` with the
checkout’s x86-64 configuration. A separate sequential test of the
patched function body passed for all nine PCM states and a missing
runtime, using mocked lock, pause, and stop operations. Live hardware
disconnect and concurrent linked-stream behavior remain untested. |
| 6.3 Equivalent fix | Path-limited history and direct inspection found
no equivalent fix in the local drop path. `git merge-base --is-ancestor`
confirmed the candidate is in the inspected upstream mainline history.
The reviewed local source files matched `HEAD` after testing. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is the shared ALSA PCM
implementation used by native playback and capture. The local build
includes it through `CONFIG_SND_PCM=y`. [PCM build
rules](/home/sasha/linux-cve/sound/core/Makefile:17) |
| 7.2 Activity | The last 20 commits under `sound/core/` include active
work on PCM lifetime, synchronization, and card disconnect. The
historical checks in phase 3 distinguish this longstanding ordering from
that recent activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The affected population is applications using ALSA
PCM on a device that disconnects while a drop is in flight. USB audio
provides a concrete driver path to `snd_card_disconnect()`. [USB audio
disconnect](/home/sasha/linux-cve/sound/usb/card.c:1126) |
| 8.2 Trigger | The operations must overlap on an open stream. A process
with access to the PCM file can issue `DROP` through the ordinary ioctl
path without a capability check there. The frequency of the overlap is
unverified. |
| 8.3 Severity | **MEDIUM.** Drop can return success and publish `SETUP`
after hardware disconnect. `__snd_pcm_set_state()` writes both the
internal state and the mmap status copy. This gives a concrete
userspace-visible failure. A crash, hang, data loss, or security impact
was not established. [State publication](/home/sasha/linux-
cve/include/sound/pcm.h:725) · [Status mapping](/home/sasha/linux-
cve/sound/core/pcm_native.c:3769) |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The change
preserves the disconnect indication on the verified single-stream path.
It moves an existing guard across two state comparisons, adds no
dependency, and passes the local compile and isolated state tests. |

### Phase 9 — Stable rules and decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | The local writer, lock, stop callbacks, and
published status establish a real failure. Clean application,
compilation, and state tests favor backporting. The principal limits are
the absence of a live unplug test, unknown incidence, and the linked-
group lock handoff. |
| 9.2 Stable rules | **1. Correct and tested — PASS** for the verified
single-stream path, with compile and mocked state coverage. **2. Real
user-visible bug — PASS**, incorrect drop result and status. **3.
Important issue — PASS**, loss of the terminal hardware-disconnect
indication. **4. Small and contained — PASS**, one moved line. **5. No
new feature or API — PASS. 6. Applies locally — PASS**, unmodified
upstream diff. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exception | No exception is needed. This qualifies as a PCM state-
machine correctness fix. |
| 9.4 Decision | Backport the upstream one-line change to v7.3.6. |

**YES**

 sound/core/pcm_native.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index aa3596d847ce6..0428552aab527 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2301,11 +2301,11 @@ static int snd_pcm_drop(struct snd_pcm_substream *substream)
 		return -ENXIO;
 	runtime = substream->runtime;
 
+	guard(pcm_stream_lock_irq)(substream);
 	if (runtime->state == SNDRV_PCM_STATE_OPEN ||
 	    runtime->state == SNDRV_PCM_STATE_DISCONNECTED)
 		return -EBADFD;
 
-	guard(pcm_stream_lock_irq)(substream);
 	/* resume pause */
 	if (runtime->state == SNDRV_PCM_STATE_PAUSED)
 		snd_pcm_pause(substream, false);
-- 
2.53.0

