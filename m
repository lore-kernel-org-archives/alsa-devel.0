Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2994A606A69C
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=NwzgzMlb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCjrlo/n
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5C41260712;
	Mon, 21 Dec 2026 18:55:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5C41260712
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875738;
	bh=DEwPE26QQB6kk7YA6h86/woLaTHYlHCO27/JWhNU9zk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=NwzgzMlb1161iPxnGDca+c5G91kxfy2XLdQdwZ/9T01cW4UyTBlz3qVWyaHYIxHou
	 ggjC2apWxbnxcvPlxpQT/yi2oh0keHGL11lxXHP4FiuYwtz/n8lyJGSpOWLuEWi7AQ
	 kdV1Af08rx7FwUNgfp0+8wKuxDvObBVCY6sUIMC8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BFED7F89B60; Mon, 21 Dec 2026 18:43:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 36282F89B63;
	Mon, 21 Dec 2026 18:43:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F29F4F89AFC; Mon, 21 Dec 2026 18:43:09 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874984;
	b=DohBcuRagHrgde0ZrCKrmal6WL6LxKduAddRyPbbknEzy4ojBd20FqCNhNbWlaJrexNq
	 alX/y+f4jy/8Q8uJC9bC32WOsGOQYcJ1/Mcr15Q8qCwF8bg8O6uodefb9olPLUvlCmGs+
	 vpWMd9054CpY5oBgDz9cCy+TMPT+JCKkwNYt+BSVnvufKjPD5YWb2xNS6B84pGnrULI01
	 9UqpNh7XyHrqV99+HlAqKvsNObwJlYoo1AOZxo+hxyNyCRpc8Qn6fQMt245laKb+Su3BN
	 JdcVFaosW+MqGJSK3QPGBenVqj9oHFv8x0KB42U1A27QqCvD4fBcaj0x0hVZAiT+2sw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874984;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=DEwPE26QQB6kk7YA6h86/woLaTHYlHCO27/JWhNU9zk=;
	b=qMdOeqTnrU4mCIOtcjJX6wpvl/daULGcJl0YjEvAa2Tp5YJPmH/M+T5OlyWAPAnq5fcZ
	 PIslera+RZAAmIyisJh6nPgMZ3eNDqe72YYlLyS6ZduSQW5qeOZYskP4PgAc8WQCicWyh
	 W/y56QffhfUAeczhKBtWhJ9WQoDsKrbq28wb1eJmys5LtmEKOLwwdCelMXK1WBqTZRkWJ
	 kZygml1MnNwSW7LJWQoDg55aZ8pVQ5s8UtTJYCpzXzuOyRI1kcSqH3SntQaKawPX64xD5
	 H2IdzI13/vhSZtmuG13avtC7HkE/yvJ4cNs4ZHA85obOPjFpeIGmu2hZTm1cWYULjkw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b="mCjrlo/n";
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8E3FCF89840
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:43:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8E3FCF89840
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mCjrlo/n
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4895740C22;
	Mon, 21 Dec 2026 17:43:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2436B1F000DB;
	Mon, 21 Dec 2026 17:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874982;
	bh=4K5LPxuA4tpsQjvaUMuxKj0zgjuRyuTA9O38SMNwmuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mCjrlo/nMqGzkEAqTLs8ruPQj7q8rAL1xoQ79m1aCWMjkd4qagVGsiZJk0D/EC5/l
	 Ks3tg8K3HcfPpPGSNZWS3HMZg1+4VEGIBvO4OdC8HRQno7XcbICjg9dD9+R7xz3CA9
	 XM6WhCYa+Wlf3L2MNTohpRKggrfBMU38eFde5bhvi0oyj5jD64q3MbFrueuGY/IMcI
	 XMdIxdBlXA4NKqbj2mUuHtjZV0w+jylR7Vz2zq4691xVK0fPqcsYTpkn3SGMf+EsIq
	 BkJUFgnR/PfPgjIw66gtNquU7dkfXoV4TdjXRddNz1R+WmaXq70V3Wkm+RrUgzolmr
	 vJAgAAldmAwTA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mikael Magnusson <mikachu@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: pcm: update state after xrun
Date: Mon, 21 Dec 2026 12:04:49 -0500
Message-ID: <20261221171316.1184659-974-sashal@kernel.org>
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
Message-ID-Hash: 6RYX7LEPGUBTZF254G6GFYZL5ABA7CG3
X-Message-ID-Hash: 6RYX7LEPGUBTZF254G6GFYZL5ABA7CG3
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6RYX7LEPGUBTZF254G6GFYZL5ABA7CG3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Mikael Magnusson <mikachu@gmail.com>

[ Upstream commit 81d17d6911a79acdb69d6cfb213c847e84df18cb ]

If the snd_pcm_update_hw_ptr call from snd_pcm_status is what triggers
the xrun state (eg, as opposed to an IRQ), the returned status->state
was stale and told userspace the device was still playing, so they could
get confused about device state and hang indefinitely.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222201
Signed-off-by: Mikael Magnusson <mikachu@gmail.com>
Link: https://patch.msgid.link/20261112094636.13671-1-mikachu@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out **Linux 7.3.6** tree should receive commit
`81d17d6911a79`. A PCM status query can itself detect an underrun, stop
playback, and still tell the application that playback is running. The
reporter encountered this in mpv, which could then wait indefinitely.
The patch applies cleanly, and a focused before-and-after test confirmed
that it returns the updated state and trigger timestamp. [Bug
222201](https://bugzilla.kernel.org/show_bug.cgi?id=222201) · [Local
status code](/home/sasha/linux-cve/sound/core/pcm_native.c:1090)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: pcm`; action `update`. The claimed
  intent is to report the state reached during the status query.
- **1.2 Record:** The complete trailers, in order, are `Closes:
  https://bugzilla.kernel.org/show_bug.cgi?id=222201`, `Signed-off-by:
  Mikael Magnusson <mikachu@gmail.com>`, `Link:
  https://patch.msgid.link/20261112094636.13671-1-mikachu@gmail.com`,
  and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailers. The bug report identifies Magnusson as the
  reporter. [Bug
  report](https://bugzilla.kernel.org/show_bug.cgi?id=222201) · [Patch s
  ubmission](https://patch.msgid.link/20261112094636.13671-1-
  mikachu@gmail.com)
- **1.3 Record:** The message describes a status query that detects an
  XRUN before an interrupt does. The query has already copied the
  running state, so the application receives stale information and can
  hang. The message gives no affected version or stack trace.
- **1.4 Record:** This is an explicit correctness fix. The subject says
  “update,” but the body identifies both the incorrect result and its
  consequence.

### Phase 2 — Diff

- **2.1 Record:** One hunk in `sound/core/pcm_native.c`, seven lines
  added and one removed. `snd_pcm_status64()` is the only function
  changed.
- **2.2 Record:** Previously, the running-stream path copied state and
  trigger time, called `snd_pcm_update_hw_ptr()`, and ignored its
  return. The patch calls the helper once and, on a negative return,
  recopies `state`, `suspended_state`, and both components of
  `trigger_tstamp`. The ioctl can then return a successful status
  snapshot describing the stopped stream. [Local status
  path](/home/sasha/linux-cve/sound/core/pcm_native.c:1067) · [Submitted
  hunk](https://patch.msgid.link/20261112094636.13671-1-
  mikachu@gmail.com)
- **2.3 Record:** The bug is the order of operations within one locked
  query. The pointer update can stop the stream and return `-EPIPE`. The
  stop callback updates the trigger timestamp and state, after the query
  has copied their earlier values. No concurrent writer is needed.
  [Pointer update](/home/sasha/linux-cve/sound/core/pcm_lib.c:324) ·
  [Stop callback](/home/sasha/linux-cve/sound/core/pcm_native.c:1579)
- **2.4 Record:** The fix reads the actual post-update state under the
  existing stream lock. That matters because `-EPIPE` can also mean
  playback draining completed, in which case the correct state is
  `SETUP`. The patch handles both transitions and adds no lock, driver
  operation, allocation, or ABI change. [State
  update](/home/sasha/linux-cve/sound/core/pcm_lib.c:209) · [Drain
  completion](/home/sasha/linux-cve/sound/core/pcm_native.c:1622)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the unchecked pointer update to the
  initial Git import, `1da177e4c3f4` (`v2.6.12-rc2`). Reading that
  snapshot confirmed both the state-before-update ordering and a
  pointer-update path that could stop on XRUN. This establishes the
  earliest verifiable version in this history. The current
  `runtime->state` spelling comes from `f0061c18c169`.
- **3.2 Record:** There is no `Fixes` target to follow. An ancestry
  check confirmed that the initial import is an ancestor of the local
  tree.
- **3.3 Record:** Recent local file history includes `ab0801e5c86d0`, a
  correction to 32-bit driver-timestamp reporting, and `bac6a5a3c9623`,
  a drain/unlink reference-count fix. Neither corrects this snapshot
  ordering. The candidate is a standalone patch.
- **3.4 Record:** The author-filtered `sound/core/` history through the
  candidate returned this one commit for Mikael Magnusson. The local
  `MAINTAINERS` file lists Jaroslav Kysela and Takashi Iwai for SOUND.
  Iwai signed off the commit and reviewed the specific change in the
  thread. [SOUND maintainers](/home/sasha/linux-cve/MAINTAINERS:25610) ·
  [Iwai’s review](https://lore.kernel.org/linux-sound/87ld7j19l0.wl-
  tiwai@suse.de/)
- **3.5 Record:** The patch references no prerequisite commit. The
  helper, its negative return, the stream lock, and all four destination
  fields exist locally. Applying the upstream diff to the local source
  required no edits.

### Phase 4 — Mailing list and bug report

- **4.1 Record:** `b4 dig` matched v2 by patch ID. It found v1 on
  October 27 and v2 on November 12, 2026. Sashiko identified the stale
  trigger timestamp in v1. Iwai agreed and suggested recopying the
  fields only on a negative return. V2 incorporated both points. Iwai
  accepted it. The retrieved threads contained no NAK or stable
  nomination. [V1 discussion](https://lore.kernel.org/linux-
  sound/20261027131233.17692-1-mikachu@gmail.com/) · [V2
  discussion](https://lore.kernel.org/linux-
  sound/20261112094636.13671-1-mikachu@gmail.com/)
- **4.2 Record:** `b4 dig -w` identified Magnusson, `linux-
  sound@vger.kernel.org`, and Iwai. Iwai participated directly.
  Magnusson’s v2 note says he had waited for an opportunity to reboot to
  test it. The thread gives no independent test result. [V2 submission](
  https://patch.msgid.link/20261112094636.13671-1-mikachu@gmail.com)
- **4.3 Record:** Bugzilla documents one reporter and one named
  application, mpv. Magnusson observed that the returned state indicated
  playback while the buffer was empty. mpv could supply more data and go
  back to sleep without another wakeup. Bugzilla lists normal/P3
  severity and gives no affected kernel version. [Bug
  222201](https://bugzilla.kernel.org/show_bug.cgi?id=222201)
- **4.4 Record:** V1 and v2 are revisions of the same single patch. The
  archive search and both threads identified no companion patch.
- **4.5 Record:** Stable-list archive searches by subject, bug number
  with function name, and full commit ID each returned “No results
  found.” No stable-specific rationale was found in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** `snd_pcm_status64()` is the sole changed function.
- **5.2 Record:** Four direct callers appear in the local source:
  `snd_pcm_status_user64()`, `snd_pcm_status_user32()`,
  `snd_pcm_status_user_compat64()`, and
  `snd_pcm_substream_proc_status_read()`. They serve native and
  compatibility status ioctls and the proc status reader. [Native
  callers](/home/sasha/linux-cve/sound/core/pcm_native.c:1141) · [Compat
  caller](/home/sasha/linux-cve/sound/core/pcm_compat.c:181) · [Proc
  caller](/home/sasha/linux-cve/sound/core/pcm.c:431)
- **5.3 Record:** `snd_pcm_update_hw_ptr()` calls
  `snd_pcm_update_hw_ptr0()` in non-interrupt mode. A driver-reported
  XRUN or a stop-threshold crossing can invoke `__snd_pcm_xrun()` and
  return `-EPIPE`. The status function then reads availability and
  computes delay using the current stream state. This explains how the
  old result could mix pre-stop state with post-stop buffer information.
  [Pointer update](/home/sasha/linux-cve/sound/core/pcm_lib.c:286) ·
  [Threshold handling](/home/sasha/linux-cve/sound/core/pcm_lib.c:209) ·
  [Status result](/home/sasha/linux-cve/sound/core/pcm_native.c:1128)
- **5.4 Record:** The playback and capture file operations dispatch a
  status ioctl through `snd_pcm_ioctl()`, `snd_pcm_common_ioctl()`, and
  a status wrapper to `snd_pcm_status64()`. A process with access to the
  PCM device can reach this path through an ordinary status query. The
  status command has no additional capability check. [Ioctl
  dispatch](/home/sasha/linux-cve/sound/core/pcm_native.c:3411) · [File
  operations](/home/sasha/linux-cve/sound/core/pcm_native.c:4275)
- **5.5 Record:** The other direct pointer-update site in
  `pcm_native.c`, `do_pcm_hwsync()`, propagates the helper’s return. The
  native and compatibility status wrappers share the affected
  implementation, so one change covers all of them. [Hardware
  sync](/home/sasha/linux-cve/sound/core/pcm_native.c:2988)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`; `HEAD` was
  `1a0388846138`. The checked-out file matched its committed blob. Lines
  1090–1097 contain the premature state and timestamp copies followed by
  the unchecked update. [Affected code](/home/sasha/linux-
  cve/sound/core/pcm_native.c:1090)
- **6.2 Record:** `git apply --check --verbose` succeeded at line 1094
  with a −33-line offset. The upstream hunk applies verbatim.
- **6.3 Record:** The local implementation still returns the early
  snapshot. The related timestamp fix `ab0801e5c86d0` changes which
  fields the 32-bit wrapper copies for `driver_tstamp`; it leaves the
  state and trigger-time issue intact. [32-bit status
  wrapper](/home/sasha/linux-cve/sound/core/pcm_native.c:1165)

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT.** This is shared ALSA PCM core code.
  `CONFIG_SND_PCM` builds `pcm_native.o` and `pcm_lib.o` into `snd-pcm`,
  giving the fix scope across PCM drivers. [Build
  rules](/home/sasha/linux-cve/sound/core/Makefile:17)
- **7.2 Record:** `sound/core/` is actively maintained. Its 20 most
  recent local history entries included fixes to PCM channel maps,
  linked streams, DMA synchronization, and timestamp reporting. The
  import-era source independently establishes the age of this particular
  bug.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is applications querying ALSA
  PCM streams. The code is shared by playback and capture. The
  documented user impact is playback in mpv. [Local running-state
  predicate](/home/sasha/linux-cve/include/sound/pcm.h:711) · [mpv
  report](https://bugzilla.kernel.org/show_bug.cgi?id=222201)
- **8.2 Record:** The query must reach the stream while it is running
  and its own hardware-pointer update must detect the XRUN. If the
  stream is already in XRUN when queried, the initial copy sees that
  state. An unprivileged process with device access can issue the query.
  Trigger frequency is unmeasured.
- **8.3 Record:** **HIGH** for the affected application. Playback can
  hang indefinitely because the application trusts a successful status
  response. The report establishes an application hang; it supplies no
  evidence of a kernel panic, system-wide deadlock, or data loss.
  [Reporter’s
  account](https://bugzilla.kernel.org/show_bug.cgi?id=222201)
- **8.4 Record:** **High benefit for affected applications, low backport
  risk.** The change corrects the information an application needs for
  recovery. A focused C test of the local status function observed the
  stale state and timestamp before the patch and the correct values
  afterward, for both XRUN and drain completion. Successful running
  queries and queries on prepared and open streams retained their
  expected behavior.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence supporting backporting includes the mpv
  report, the verified local stop path, maintainer review, a successful
  before-and-after test, and a clean apply. The main limitations are one
  documented reporter, unknown incidence, and no end-to-end hardware run
  performed for this review. No conflicting local change or missing
  dependency was found.
- **9.2 Record:** The six requested checks against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10) are:

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Stop-path inspection and the
  focused test confirm the post-update state and timestamp. |
  | Fixes a real user bug | PASS | The reporter identified the
  inconsistent result in mpv. |
  | Important issue | PASS | Playback can hang indefinitely. |
  | Small and contained | PASS | One function, one file, +7/−1. |
  | No new feature or API | PASS | The patch fills existing status
  fields from the current runtime values. |
  | Applies to this tree | PASS | The unmodified upstream hunk passed
  the local apply check. |

- **9.3 Record:** No exception category is needed. The patch qualifies
  as a user-visible hang fix.
- **9.4 Record:** Backport `81d17d6911a79` to the checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the Makefile and `git describe HEAD`. A date- and path-
limited subject search found the commit on `origin/master`; the local
`master` search had no match. Read the complete message and trailers
with `git show`. |
| 2 | Read `git show --numstat --patch`, the complete pre-change
function, and local update and stop helpers. Confirmed one hunk, +7/−1,
the lock scope, and the four copied fields. |
| 3 | Blamed the local hunk at lines 1090–1098. Read both PCM files from
the initial import and checked its ancestry. Inspected path-limited
file, function, and author histories, the nearby timestamp fix, and
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both revision threads
and the Bugzilla report. Direct web-tool fetches failed and the indexed
web search returned no results. Direct HTTP retrieval of Bugzilla and
the mail archives succeeded. The stable archive’s HTML query returned
403; its public-inbox mailbox search returned explicit no-match
responses for all three queries. |
| 5 | No semcode tool was available. Used `git grep` and source reads to
trace the four callers, native and compat ioctl dispatch, the non-
interrupt pointer update, both XRUN paths, drain completion, and the
neighboring hardware-sync call. |
| 6 | Compared the working-file hash with the `HEAD` blob, ran `git
apply --check --verbose`, searched the local file history for related
fixes, and inspected `ab0801e5c86d0`. Rechecked `HEAD` and the clean
target file at the end. |
| 7 | Read the SOUND maintainer entry, PCM Kconfig and Makefile entries,
and the 20 most recent path-limited `sound/core/` commits. |
| 8 | Applied the exact diff to a temporary copy. Compiled the extracted
local `snd_pcm_status64()` and `snd_pcm_running()` before and after,
with a simulated hardware-pointer transition. Ran five cases with
timestamp mode both on and off. All 10 observations per version matched
expectations. **Unverified:** hardware timing, an end-to-end mpv run on
this checkout, and incidence beyond the reporter. |
| 9 | Read the checkout’s stable rules and checked each requested
criterion against the source, report, review, test, and applicability
results. |

**YES**

 sound/core/pcm_native.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 0428552aab527..dd01c0e5bc995 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -1112,7 +1112,13 @@ int snd_pcm_status64(struct snd_pcm_substream *substream,
 	status->trigger_tstamp_sec = runtime->trigger_tstamp.tv_sec;
 	status->trigger_tstamp_nsec = runtime->trigger_tstamp.tv_nsec;
 	if (snd_pcm_running(substream)) {
-		snd_pcm_update_hw_ptr(substream);
+		if (snd_pcm_update_hw_ptr(substream) < 0) {
+			/* update_hw_ptr may have put us in xrun state, update state */
+			status->state = runtime->state;
+			status->suspended_state = runtime->suspended_state;
+			status->trigger_tstamp_sec = runtime->trigger_tstamp.tv_sec;
+			status->trigger_tstamp_nsec = runtime->trigger_tstamp.tv_nsec;
+		}
 		if (runtime->tstamp_mode == SNDRV_PCM_TSTAMP_ENABLE) {
 			status->tstamp_sec = runtime->status->tstamp.tv_sec;
 			status->tstamp_nsec =
-- 
2.53.0

