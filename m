Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5003D6192CCA
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=fN6wVJ2/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSv2ItCd
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7C10860565;
	Mon, 21 Dec 2026 18:47:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7C10860565
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875239;
	bh=aQIGpnwAfV18Y4NcBqH0mkfTmv2lXbpRmszuC6m5BJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=fN6wVJ2/D72WRnoZqjf2BMNPj11SXQBlerhSRO4CUm23sbDnr4uqSfsDJX9QHsr9z
	 56Au006OI727KqSnUotmeUgxkcID5oDQwTiMjMdlPinDlzstg5iuh8Rsh8BrWSL15W
	 /eZ5/W8yrQmDOU1rqvm3i/f5YLK/QR+wBOGFReS8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D8CDEF80C75; Mon, 21 Dec 2026 18:37:13 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2C63EF80C97;
	Mon, 21 Dec 2026 18:37:13 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F2A62F806FA; Mon, 21 Dec 2026 18:37:03 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874622;
	b=myM5EgL0AWTpVDRSECDZFxO5sSI3QjW9TC4zqevQerfIsCCgFlyrxgvfdMN4OG5oTqE/
	 qTGKGbd2wOHjtiMw3LvAx1a4a2GbX2kakrJwrqCOvoVMOkforN6XeU1sdfAymYS1bkyMI
	 hG4UAurzmVEL34/M9HeJxVDAOqPv1Su1wc4UkIPET8NqJTCdmmE0xEl6uzZ9+iAXyFPWk
	 dGVYSdFHlzvorPUVacBTCE0nkHWqMGem44tQI9nvyqfHHnfdDNXd6DV+DOaEPVlTjvMDW
	 XsVi9LrM3fjhXmMA4QxynJZcapj+9j3pMb07LxTbyKVFAmUeIwqDjqr27kgfuW5qwoQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874622;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=aQIGpnwAfV18Y4NcBqH0mkfTmv2lXbpRmszuC6m5BJo=;
	b=lZRRJ8Qsohcn6zRj5xtGXnUxuvdwGb2E5BBJYXKLm8rxemrVM7XfSJLVDYt/c5Y09D4e
	 D0GoWxMXwHfd9LbJyEMbtXaKtmgd4z5cBqu7sqmqMgtzAtXo3uubP3hs0oOSZ2OmiF27u
	 58boTv5h8aWqWwVAc9wZ66LpboWiO9ctCoMyzfe2GCpwfJk8xYcc6RiYNU9GbW2fi2Lfg
	 XTtTq6c0HqTv331AJQyyYmVZILJcaJqJBaRRXatU9+uQQHc7ggCf6AxC8uVPF3sOR4oqe
	 0vY1jcQkr+kGZG2zNZW4Rr2VBQ1PMjelQPC9l/TyNS+U4xxT9B3xzjOybarc9gcRR7w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TSv2ItCd;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 687ACF805D2
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:37:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 687ACF805D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TSv2ItCd
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 75D8262566;
	Mon, 21 Dec 2026 17:37:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31EFF1F00AE7;
	Mon, 21 Dec 2026 17:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874620;
	bh=RK4lIwPp+tIpbcowM4M1tr44twxw5uDREikA/FgTiyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TSv2ItCdXIl3HOotaUYmjJ3R+5s3yotEg0sHyJmIS/dEBtC23K5J/3YLsJIYa5fn2
	 U/PjuPkkVgk+lIRzWwy8SK3o4dcdJWwSdcMnMfbwzd4mP4xFwOaJrqSpdVV7RDhfyL
	 YeKkAE+ESbXW8CU9d5pe7dijnZCUmufDeiBCzwjp/R8TX5K+2z45lxhsVNQoIW4iKK
	 MfXlyIwchAzMU9x9tfF7cdAAOHE7CXfNGwDP68x9beU/kHtyvfq+6S+qFxjJ4jIRZE
	 KW2quESF+MlXOi4PDdX9LnB5vV6gqclO6ujiCb35vABAuMcNLQymXkVUbOaq48O93x
	 oNZSMUmX/zNQg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Denis Kulikov <dar1knessx@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ALSA: usb-audio: Rate-limit URB submission
 error at stream start
Date: Mon, 21 Dec 2026 12:01:23 -0500
Message-ID: <20261221171316.1184659-768-sashal@kernel.org>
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
Message-ID-Hash: TMI7TVNZJ5ZDE2EAA5JJVP2HDSXB7VB7
X-Message-ID-Hash: TMI7TVNZJ5ZDE2EAA5JJVP2HDSXB7VB7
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TMI7TVNZJ5ZDE2EAA5JJVP2HDSXB7VB7/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Denis Kulikov <dar1knessx@gmail.com>

[ Upstream commit 6b186281a11194be8349d6b14c3d605efcfaf037 ]

When two USB audio devices share a USB 2.0 hub (here a headset and a
microphone), there may not be enough isochronous bandwidth to start the
second stream, and usb_submit_urb() fails with -ENOSPC. PipeWire keeps
retrying to start the stream every ~20 ms, and every attempt logs

  usb 2-1.1: cannot submit urb 0, error -28: not enough bandwidth

On my desktop this was printed up to 94 times per second and flooded
the kernel log.

Use usb_audio_err_ratelimited() for this message, as commit
2db2be5607c4 ("ALSA: usb-audio: Rate limit usb_set_interface error
reporting") already did for a neighbouring message in the same file.

Tested on that desktop (X79, Linux 7.3) with the headset and the
microphone on one hub, starting playback and capture on both for 20
seconds: the stock snd-usb-audio module printed the message 580 times,
the patched one printed it 50 times and suppressed the rest.

Signed-off-by: Denis Kulikov <dar1knessx@gmail.com>
Link: https://patch.msgid.link/20261025231849.148149-1-dar1knessx@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'm recommending YES. The change swaps one `usb_audio_err()` for
`usb_audio_err_ratelimited()`. That stops ordinary user activity from
flooding the kernel log, and it applies cleanly to the 7.3.6 tree
checked out here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ALSA: usb-audio] [Rate-limit] [throttle the
"cannot submit urb" error printed when a stream fails to start]

**Step 1.2:** Record: tags are:
- Signed-off-by: Denis Kulikov (author)
- Link: patch.msgid.link/20261025231849.148149-1-dar1knessx@gmail.com
- Signed-off-by: Takashi Iwai (ALSA maintainer)

There are no Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc:
stable tags. The author reported the bug and tested the fix on their own
machine, and both are described in the body.

**Step 1.3:** Record:
- **Bug:** a headset and a microphone share one USB 2.0 hub, and the hub
  lacks the isochronous bandwidth for both. `usb_submit_urb()` returns
  -ENOSPC.
- **Trigger:** PipeWire retries the stream start every ~20 ms, and every
  attempt logs `cannot submit urb 0, error -28: not enough bandwidth`.
- **Symptom:** up to 94 messages per second, which floods the kernel
  log.
- **Version:** reproduced on Linux 7.3, the same series as this tree.
- **Testing:** in 20 seconds the message printed 580 times before the
  fix and 50 times after it.

**Step 1.4:** Record: this is not hidden memory-safety work. It is an
openly described log-flood fix, and the flood comes from normal
userspace behaviour.

## Phase 2: Diff analysis

**Step 2.1:** Record: `sound/usb/endpoint.c`, +3/−3, all in
`snd_usb_endpoint_start()`. It is a single-hunk surgical change.

**Step 2.2:** Record: before the change, every failed URB submission in
the start loop printed through `dev_err`. After it, the same message
goes through `dev_err_ratelimited`. The control flow is unchanged: the
`goto __error` and the `shutdown` guard stay as they were.

**Step 2.3:** Record: category is (g) logic/robustness, specifically an
unbounded log message on a path that userspace can retry.

**Step 2.4:** Record: the fix is obviously correct.
`usb_audio_err_ratelimited` already exists (`sound/usb/usbaudio.h:85`)
and is already used in this file (`endpoint.c:941`). The only behaviour
change is that repeated messages get suppressed, so the regression risk
is effectively zero.

## Phase 3: Git history

**Step 3.1:** Record: git blame shows the message's current form came
from ab574d1629552b (Takashi Iwai, 2023-08-28). The `goto __error` line
dates back to 2012 (8fdff6a319e7da). The unthrottled message has been in
the tree for years.

**Step 3.2:** Record: there is no Fixes: tag. The commit cites
2db2be5607c4 ("Rate limit usb_set_interface error reporting", v6.4 merge
window), which added `usb_audio_err_ratelimited`, so that helper exists
in this tree.

**Step 3.3:** Record: recent changes to the file (dbd9d1cbf9700,
76a986c980bb5, 69ee44e1a23be and others) don't touch these lines. The
patch is a standalone v1, not part of a series.

**Step 3.4:** Record: the author has no other commits under `sound/`.
This is a first contribution, applied by the subsystem maintainer.

**Step 3.5:** Record: no prerequisites. The macro and
`usb_error_string()` are both present here.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -a` finds a single revision (v1,
2026-10-26). Takashi Iwai's only reply is "Applied now. Thanks." There
were no objections and no stable nomination.

**Step 4.2:** Record: Takashi Iwai, Jaroslav Kysela and linux-sound were
on Cc.

**Step 4.3:** Record: there is no separate bug report. The author is the
reporter, and the commit message carries the reproduction and the
counts.

**Step 4.4:** Record: standalone patch, no series.

**Step 4.5:** Record: my lei query of the stable list returned nothing,
but the query string was malformed, so this check is unverified. The
precedent commit 2db2be5607c4 does not appear under `~/stable-
queue/releases`, so it was not shipped to stable.

## Phase 5: Semantic analysis

**Step 5.1:** Record: one function is modified,
`snd_usb_endpoint_start()`.

**Step 5.2:** Record: callers are `sound/usb/pcm.c:291` and `pcm.c:300`,
which start the data and sync endpoints when a PCM stream starts.

**Step 5.3:** Record: the relevant callees are
`usb_submit_urb(GFP_ATOMIC)` and the `__error` cleanup.

**Step 5.4:** Record: the call chain runs from a PCM trigger to stream
start to `snd_usb_endpoint_start()`. Any user allowed to open the audio
device can reach it, and a sound server does so automatically.

**Step 5.5:** Record: the neighbouring `usb_set_interface` error in the
same file is already rate-limited (line 941). There is another
unthrottled submit-error message at line 608 on a different path; this
commit leaves it alone.

## Phase 6: Local tree

**Step 6.1:** Record: `git describe` reports v7.3.6. The unthrottled
message is at `endpoint.c:1645-1647`, and 6b186281a1119 is not an
ancestor of HEAD.

**Step 6.2:** Record: `git apply --check` of the upstream patch succeeds
cleanly.

**Step 6.3:** Record: no related fix is already in the tree.

## Phase 7: Subsystem

**Step 7.1:** Record: sound/usb (snd-usb-audio). It is IMPORTANT: a very
widely used driver covering every USB headset, microphone and DAC.

**Step 7.2:** Record: the subsystem is actively developed, with many
endpoint.c fixes in this tree.

## Phase 8: Impact and risk

**Step 8.1:** Record: affects snd-usb-audio users with several
isochronous devices on one bandwidth-limited hub, which is a common
desktop setup.

**Step 8.2:** Record: the trigger is a normal sound-server retry loop.
No special privilege is needed beyond audio access, and it repeats
continuously while the condition lasts.

**Step 8.3:** Record: the failure mode is a dmesg/journal flood of up to
~94 lines per second. It wipes out other useful kernel messages, and on
slow consoles sustained printk floods add latency. Severity is
LOW–MEDIUM: it is not a crash, but it is a real bug users notice.

**Step 8.4:** Record: benefit is moderate and the risk is close to nil
(a 3-line logging-macro swap), so the ratio favours backporting.

## Phase 9: Synthesis

**Step 9.1:**

For backporting:
- The bug was reproduced on the 7.3 series itself.
- It is triggered by ordinary userspace (PipeWire) on common hardware
  setups.
- The fix uses an existing in-file pattern, is applied by the
  maintainer, was tested with before/after counts, and applies cleanly.

Against backporting:
- It only fixes log spam; there is no crash or corruption.
- The earlier precedent rate-limit commit was not taken into stable.

Unresolved:
- My stable-list search was malformed, so I couldn't confirm whether
  there was any prior stable discussion.

**Step 9.2:**
1. Obviously correct and tested: PASS (trivial macro swap; tested by the
   author on 7.3).
2. Fixes a real bug: PASS (kernel log flooded at up to 94 lines per
   second).
3. Important issue: borderline PASS (log flooding that userspace can
   trigger, not a crash).
4. Small and contained: PASS (3 lines changed).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS (clean apply).

**Step 9.3:** Record: no exception category applies. It is a
robustness/log-flood fix.

**Step 9.4:** Stable trees regularly take ratelimit fixes for messages
that userspace can trigger without limit, and this one carries
essentially no risk. The bug was observed on this exact kernel series,
during normal desktop use.

## Verification
- [Phase 1] Read the upstream commit 6b186281a1119: the only tags are
  the author SoB, a Link and the maintainer SoB.
- [Phase 2] Diff is +3/−3 in `snd_usb_endpoint_start()`.
  `usb_audio_err_ratelimited` is defined at `usbaudio.h:85` and is the
  `dev_err_ratelimited` wrapper.
- [Phase 3] git blame: the message comes from ab574d1629552b (2023), the
  `goto` from 2012. 2db2be5607c4 is an ancestor and added the macro.
- [Phase 3] File history: no prerequisite or conflicting changes. The
  author has no other commits under `sound/`.
- [Phase 4] `b4 dig -a`: only v1 exists. The thread mbox shows Takashi
  Iwai's "Applied now. Thanks."
- [Phase 4] `~/stable-queue/releases` has no entry for the precedent
  2db2be5607c4.
- [Phase 5] Callers are `pcm.c:291` and `pcm.c:300` (stream start). The
  rate-limited neighbour is at `endpoint.c:941`.
- [Phase 6] HEAD is v7.3.6, the fix is not in the tree, and `git apply
  --check` passes.
- UNVERIFIED: the lei query of the stable list was malformed and
  returned nothing, so whether this was discussed on stable is unknown.
- UNVERIFIED: no actual soft-lockup or console-latency report was found;
  the severity claim rests on the log-flood rate the author measured.

**YES**

 sound/usb/endpoint.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 2b2da0d6e674b..02f0049cacf32 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -1645,9 +1645,9 @@ int snd_usb_endpoint_start(struct snd_usb_endpoint *ep)
 			err = -ENODEV;
 		if (err < 0) {
 			if (!atomic_read(&ep->chip->shutdown))
-				usb_audio_err(ep->chip,
-					      "cannot submit urb %d, error %d: %s\n",
-					      i, err, usb_error_string(err));
+				usb_audio_err_ratelimited(ep->chip,
+							  "cannot submit urb %d, error %d: %s\n",
+							  i, err, usb_error_string(err));
 			goto __error;
 		}
 		set_bit(i, &ep->active_mask);
-- 
2.53.0

