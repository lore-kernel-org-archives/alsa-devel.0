Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57F0606A692
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RGBZUTfo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTDMwDVq
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 59A31607A9;
	Mon, 21 Dec 2026 18:58:55 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 59A31607A9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875945;
	bh=y9uQCX5FwgyGxCKgKg8DRW3KZEIKS/dITiCpriMegRE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RGBZUTfoT+5YyqCvhbESHW36ABHaDrhj7+VCw6xOGtTpBo1VogcDLKCIiW5vV1rvD
	 iq+sDbWoN30sH/7zpC6s5SJaYUpGnrcdqZyH1VIP5uuew/d0KDjhlZrjWs/ZYtCNUO
	 cYYRXCz5seUtC5meRmdUQQM8gRjtp4wjjpaA09tc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EED01F8075B; Mon, 21 Dec 2026 18:45:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AB659F8075B;
	Mon, 21 Dec 2026 18:45:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 65A57F806CD; Mon, 21 Dec 2026 18:45:27 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875125;
	b=T7HGTxVFEyKL8LS48HsnKBETuFr8csZETF0NxySpRmEmezcadbZjdHzsMaKXNJZLzQXM
	 iIxYpRqEUcvHthIGEVv0qEJCFz2gyzKEU2EZDS+7AE7eU4LWDI5l63IT/nffRMumoPtvM
	 8oblFD+ck+IsQEunWydxvyAAomXnrYFqF1yVrfqyL78oqvhSjIuoXVi185zp9v7P0F+nq
	 KFRH4gnMyAFA4f09mkq6jqUDWs58ExClsceKhsEwyzTzrUnZNSeMelR5YXrSDSbRmJfPT
	 FDG3DPeyxdQVCjPu3pmrzqnOq3qje7U2RGeREV9D8DidVhy0rUw55dqqSXcbqz1Hofw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875125;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=y9uQCX5FwgyGxCKgKg8DRW3KZEIKS/dITiCpriMegRE=;
	b=AY8ECX/dCnjJYF2i+Dw9Mhb8w516mGTXs79PIliS7sffPObdr3Ne99SzXrG30i7Qq8Wu
	 IltFRL2ROFkQQMZyuN3Ffq2FZPJ9BZk6m8EhKNTpDBcUL8yvzdUot28kVq32XZUHf+kwe
	 jGvGyarMXNjLW2UZNTYNcvFPLQf/zKjb7wy4Cloy5pbmxAHw7U1tB2aPIWUggl2hvAHRA
	 SaWsYVWlpTpcFPrMjuNueDDC9se78mhm1gcVUFrWAQB3iLWqTH5uZSd/rVHpwHcZcTO/f
	 z3LRqUVP8IKMSThS8B/gt8Gh+FQvj1yA/YMvHoESVmrELvOF8LRSzTNg8QqcKy7ytMA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QTDMwDVq;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id CAAB9F80679
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:45:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CAAB9F80679
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QTDMwDVq
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AB70440C6;
	Mon, 21 Dec 2026 17:45:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80A461F000DA;
	Mon, 21 Dec 2026 17:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875122;
	bh=dg44d1JZQDGQV3W5OZ7MurmWe4CK3MeTZTUhDv3uG1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QTDMwDVqC5OD6e9dh5CjeUdddVh46uOEHB9kHSGPJklUm0re7bqXN31xSIx4Zib6a
	 c0Xsyhamj8Yx/9MKWXihqEWLF5EW7Cj5WJBzGw8wE9A0oUQkGwCkEeRPKusfI5eCxu
	 K31uYFBzIIjAgpPEiYeZBRoKOFRbneIYqWhqrxa3UI/S5eupx7633yGAh2KTr0AgID
	 1FbtB96oRj1UBJmuoFf2Hj6zrUQo9gCW2lQCcqSUQbuw+YmQQEXbY3cVdnlzCDvigf
	 ZRQLlzqHr4hDbkLOy/4tbCxF/zDa91s8NqMxEHo7YGyMrjUOhyPGmt3uNhSFFOUbTD
	 v99rhg4viY3Ag==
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
Subject: [PATCH AUTOSEL 7.3-6.6] ALSA: pcm: Drain proc callbacks at device
 disconnect
Date: Mon, 21 Dec 2026 12:06:09 -0500
Message-ID: <20261221171316.1184659-1054-sashal@kernel.org>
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
Message-ID-Hash: 46B36FZSCII56UR2UKNGZI3NAMQKYCRS
X-Message-ID-Hash: 46B36FZSCII56UR2UKNGZI3NAMQKYCRS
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/46B36FZSCII56UR2UKNGZI3NAMQKYCRS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Cen Zhang <zzzccc427@gmail.com>

[ Upstream commit d74eb09af56beda9cbe310e9f6554ff1f35f280f ]

Disconnecting an individual PCM leaves its proc files accessible until
snd_pcm_free_stream(). HDA codec-only sysfs unbind can take this path
while the controller and card remain registered. An open proc file pins
the card module, but does not hold a codec PCM reference.

With CONFIG_SND_VERBOSE_PROCFS, a prealloc write is buffered until file
release. Without an attached PCM runtime, its release can replace the
DMA buffer after final PCM cleanup has already freed the preallocation:

  HDA codec unbind                  prealloc file release
  ----------------                  ---------------------
  hda_codec_driver_remove()
    snd_hda_codec_disconnect_pcms()
      snd_device_disconnect()
        snd_pcm_dev_disconnect()
        /* proc nodes remain */
    snd_hda_codec_cleanup_for_unbind()
      codec_release_pcms()
        snd_device_free()
          snd_pcm_free()
            free preallocated buffer
                                    snd_info_text_entry_release()
                                      snd_pcm_lib_preallocate_proc_write()
                                        replace DMA buffer
            remove stream proc nodes
            free substream

The later proc rundown can itself invoke this buffered write and leave
the replacement allocation without a final free. A concurrent release
can also overlap the earlier buffer cleanup.

Extract snd_info_disconnect_entry() from snd_info_free_entry() to remove
proc nodes and drain callbacks without freeing the info entry objects.
Use it for both stream directions at PCM disconnect. Finish the existing
PCM state and device disconnection under open_mutex, then drop that lock
before proc rundown: even an otherwise idle proc file can run its
buffered release callback, which takes open_mutex, during proc_remove().

Keep entry ownership and final cleanup unchanged, including the saved
OSS child entries. As with existing info entry teardown, callers must
serialize registration with disconnection and release.

Suggested-by: Takashi Iwai <tiwai@suse.de>
Assisted-by: LLM
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Link: https://patch.msgid.link/pm-pmb-2439c851f82c443c3600-v7-2774a482b7f03e1fef60@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this commit to 7.3.6. It fixes a real use-after-
free/double-free and leak in the ALSA PCM core, applies cleanly, and the
companion fixes from the same cleanup work are already in this tree.

## Phase 1: Commit message forensics
- **1.1 Record:** subsystem `ALSA: pcm` (sound/core). The verb is
  "Drain", which here means flushing pending proc callbacks during
  disconnect. That is a teardown-ordering fix.
- **1.2 Record:** tags are Suggested-by: Takashi Iwai (the ALSA
  maintainer), Assisted-by: LLM, Signed-off-by: Cen Zhang (author),
  Link: patch.msgid.link/…-v7-…, and Signed-off-by: Takashi Iwai
  (committer). There is no Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Record:**
  - **Bug:** an HDA codec-only sysfs unbind disconnects one PCM while
    the card stays registered. The PCM's proc files stay live until
    `snd_pcm_free_stream()`.
  - **Mechanism:** with `CONFIG_SND_VERBOSE_PROCFS`, a write to
    `subN/prealloc` is buffered and only applied on file release.
    `snd_pcm_free()` frees the preallocated DMA buffers first and
    removes the proc nodes afterwards. A release in that window runs
    `snd_pcm_lib_preallocate_proc_write()`, which allocates and installs
    a new DMA buffer that is then never freed.
  - **Concurrent case:** a release running alongside
    `snd_pcm_lib_preallocate_free_for_all()` can overlap the free, which
    risks a double free or use-after-free on `dma_buffer`.
  - The message includes a two-column interleaving diagram. No crash log
    or kernel version is given.
- **1.4 Record:** this is a memory-safety and leak fix, described in
  terms of teardown ordering.

## Phase 2: Diff analysis
- **2.1 Record:** 3 files, 53 lines added and 28 removed.
  - `include/sound/info.h`: +2 (prototype and stub).
  - `sound/core/info.c`: the existing 5-line proc_remove/clear block
    moves into a new exported `snd_info_disconnect_entry()`, and
    `snd_info_free_entry()` now calls it.
  - `sound/core/pcm.c`: adds the `snd_pcm_stream_proc_disconnect()`
    helper. In `snd_pcm_dev_disconnect()`, `guard(open_mutex)` becomes
    `scoped_guard`, mostly a re-indent, and a proc-disconnect loop runs
    after the scope.
  - Scope: a surgical change in the core.
- **2.2 Record:**
  - `snd_info_free_entry`: behaviour is identical; the old code was
    extracted, not changed.
  - `snd_pcm_dev_disconnect`: same steps under `open_mutex` as before.
    After `open_mutex` is dropped (`register_mutex` is still held), it
    now calls `proc_remove()` on both stream proc roots. That waits for
    in-flight users and runs pending release callbacks before disconnect
    returns, i.e. before `snd_pcm_free()` can touch the buffers.
- **2.3 Record:** this is teardown-ordering, use-after-free and
  resource-leak fixing. Proc nodes are removed at disconnect, so
  buffered prealloc writes can no longer run after the preallocation is
  freed.
- **2.4 Record:** the fix reuses the existing proc teardown code.
  `snd_info_clear_entries()` already returns early when `entry->p` is
  NULL, so the later `snd_info_card_disconnect()` and
  `snd_info_free_entry()` become safe no-ops on the subtree. The lock
  drop is deliberate:
  - The hw_params, sw_params and status read callbacks
    (pcm.c:376/411/439) and the prealloc write take `open_mutex`.
  - No callback under the per-stream subtree takes `register_mutex`. Its
    only users in pcm.c are the control ioctl, register, notify and the
    global `/proc/asound/pcm` read.
  - The OSS `oss` child entry's write takes only `oss.setup_mutex`.
  - So I found no new deadlock. Regression risk is low.

## Phase 3: Git history
- **3.1 Record:** blame puts the `snd_pcm_free()` ordering
  (preallocate_free_for_all before free_stream) at `^1da177e4c3f41`
  (v2.6.12-rc2). The disconnect function is from 2005–2008. The bug is
  long-standing.
- **3.2 Record:** there is no Fixes: tag to follow.
- **3.3 Record:** in origin/master the commit sits in a cluster of fixes
  to `sound/core/pcm.c` and `info.c`. Four of them are already
  backported to 7.3.6:

  | Upstream | Subject | In 7.3.6 as |
  |---|---|---|
  | d5dd05c1f72a9 | Remove channel-map controls before freeing
  substreams | da3978f322368 |
  | 680be9f82d497 | Protect the unregister notifier traversal |
  c4149fef114f2 |
  | 91d0048a97e0f | Add refcount for races between drain and unlink |
  bac6a5a3c9623 |
  | a3e8eec7692ea | Fix memory leak at card removal | 94b93c64b5ef0 |

  The later commit 9017bc3d13da0 is unrelated (OSS O_APPEND). The patch
  is standalone, not part of a series.
- **3.4 Record:** Cen Zhang already has two related PCM teardown fixes
  in 7.3.6 (the first two rows above). The maintainer suggested this
  approach.
- **3.5 Record:** no prerequisites. It needs only `guard`,
  `scoped_guard` (already used in pcm.c:859) and `proc_remove`, all
  present here.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig` found v2 and v3 (both 2026-10-22); v3 is the
  one applied. In the v3 thread:
  - **sashiko-bot** raised a residual concern. If another codec on the
    same card registers while the unbinding codec waits in
    `snd_refcount_sync()`, `snd_info_register()` could republish the
    disconnected subtree.
  - **Takashi Iwai** replied: "Applied now. Although we still may have
    some issues about the concurrent codec release and probe, this
    should be treated better in the upper layer."
  - There is no NAK and no stable nomination.
  - Assessment of the concern: it is about an incomplete fix, not a
    regression. A republished subtree ends up exactly as it is without
    the patch, and `snd_info_free_entry()` still removes it.
- **4.2 Record:** sent To perex and tiwai, Cc linux-sound and LKML;
  applied by the maintainer.
- **4.3 Record:** no bug report or reporter; the bug was found by code
  analysis.
- **4.4 Record:** single patch, not a series.
- **4.5 Record:** the lore stable search returned 403 and `lei` timed
  out. UNVERIFIED.

## Phase 5: Semantic analysis
- **5.1 Record:** functions touched are `snd_info_disconnect_entry`
  (new), `snd_info_free_entry`, `snd_pcm_stream_proc_disconnect` (new)
  and `snd_pcm_dev_disconnect`.
- **5.2 Record:** `snd_pcm_dev_disconnect` is reached through
  `snd_device_disconnect()` and `snd_device_disconnect_all()`. That
  covers every PCM on card disconnect, and per-PCM in the HDA codec
  unbind path: `hda_codec_driver_remove()` →
  `snd_hda_codec_disconnect_pcms()` → `snd_device_disconnect()`
  (bind.c:174, codec.c:726).
- **5.3 Record:** `snd_info_text_entry_release()` (info.c:385) calls
  `c.text.write` on release when a write buffer exists.
  `snd_pcm_lib_preallocate_proc_write()` (pcm_memory.c:180) takes
  `open_mutex`, finds no runtime, and allocates and replaces
  `dma_buffer`.
- **5.4 Record:** reaching the bug needs root to write
  `/proc/asound/cardX/pcmYp/subZ/prealloc` (mode 0644|0200) and to
  unbind an HDA codec through sysfs. It is a privileged but real path.
- **5.5 Record:** whole-card disconnect is already safe.
  `snd_card_disconnect()` calls `snd_info_card_disconnect()`
  (init.c:558), but only after `snd_device_disconnect_all()`
  (init.c:553). The per-PCM disconnect path had no equivalent until this
  patch.

## Phase 6: Local tree
- **6.1 Record:** the tree is v7.3.6. All the buggy code is present: the
  disconnect function at pcm.c:1095, `snd_pcm_free` at pcm.c:854 and the
  HDA unbind path in `sound/hda/common/bind.c`.
- **6.2 Record:** `git apply --check` is clean, with only a 2-line
  offset in hunk 3 of pcm.c.
- **6.3 Record:** there is no other fix for this in the tree.

## Phase 7: Subsystem
- **7.1 Record:** ALSA PCM core. It is IMPORTANT, since it affects every
  PCM device, and HDA is the most common audio hardware.
- **7.2 Record:** the area is actively getting hardening fixes, several
  of which have already gone to 7.3.y.

## Phase 8: Impact and risk
- **8.1 Record:** affects users with `CONFIG_SND_VERBOSE_PROCFS`, which
  is enabled by default and in most distro configs (unverified). It
  matters for HDA codec unbind, and potentially for other per-PCM
  disconnects.
- **8.2 Record:** the trigger is an open-and-written prealloc proc file
  racing with codec unbind. Root is required, and the timing is racy.
- **8.3 Record:** consequences are a leaked DMA buffer, and in the
  concurrent case a double free or use-after-free on `dma_buffer`.
  Severity is HIGH.
- **8.4 Record:** benefit is medium: it fixes memory corruption on a
  privileged teardown path. Risk is low: the logic change is small, most
  of the diff is re-indentation, and the maintainer suggested and
  applied it. Benefit outweighs risk.

## Phase 9: Synthesis
- **For:**
  - A real use-after-free/double-free and leak in the ALSA core, with a
    concrete interleaving.
  - Suggested and applied by the subsystem maintainer.
  - Applies cleanly.
  - Four sibling teardown fixes (two by the same author) are already in
    7.3.6.
  - Bug dates back to 2.6.12.
- **Against:**
  - Triggering requires root.
  - No reported crash.
  - Sashiko notes a residual republish race; the maintainer deferred it
    to the upper layer, and it is not a regression.
- **Stable rules:**
  1. Correct: PASS (maintainer-reviewed; `info.c` change is an exact
     extraction).
  2. Real bug: PASS.
  3. Important: PASS (memory-safety issue).
  4. Small: PASS (about 25 lines of logic).
  5. No new feature: PASS (internal export only).
  6. Applies: PASS.
- **Exception category:** none.

## Verification
- [Phase 1] Parsed tags: Suggested-by Iwai, signed off by Iwai; no
  Reported-by, Fixes: or Cc: stable.
- [Phase 2] Upstream d74eb09af56be: 3 files, +53/−28; `info.c` change is
  a pure extraction.
- [Phase 3] Blame: `snd_pcm_free` ordering from v2.6.12-rc2. Four
  sibling fixes confirmed in HEAD by subject match.
- [Phase 4] `b4 dig -a`: v2 and v3, v3 applied. Thread mbox read:
  sashiko republish concern; Iwai "Applied now", no NAK.
- [Phase 5] Read `pcm_memory.c:180-225` (`open_mutex`, runtime check,
  DMA buffer replace), `info.c:379-398` (write on release),
  `pcm.c:854-869` (free ordering), `bind.c:174-181`, `codec.c:726`,
  `init.c:553/558`, and the `register_mutex`/`open_mutex` users in
  `pcm.c` and the OSS proc callbacks.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: clean.
- UNVERIFIED: discussion on the stable list (lore returned 403, `lei`
  timed out). No compile test was run; clean apply plus existing
  `guard`/`scoped_guard` users make a build problem unlikely. Distro
  defaults for `CONFIG_SND_VERBOSE_PROCFS` not checked.

**YES**

 include/sound/info.h |  2 ++
 sound/core/info.c    | 23 ++++++++++++++----
 sound/core/pcm.c     | 56 ++++++++++++++++++++++++++------------------
 3 files changed, 53 insertions(+), 28 deletions(-)

diff --git a/include/sound/info.h b/include/sound/info.h
index adbc506860d65..f216291e5c41a 100644
--- a/include/sound/info.h
+++ b/include/sound/info.h
@@ -117,6 +117,7 @@ struct snd_info_entry *snd_info_create_module_entry(struct module *module,
 struct snd_info_entry *snd_info_create_card_entry(struct snd_card *card,
 					     const char *name,
 					     struct snd_info_entry *parent);
+void snd_info_disconnect_entry(struct snd_info_entry *entry);
 void snd_info_free_entry(struct snd_info_entry *entry);
 
 int snd_info_card_create(struct snd_card *card);
@@ -164,6 +165,7 @@ static inline int snd_info_get_line(struct snd_info_buffer *buffer, char *line,
 static inline char *snd_info_get_str(char *dest, char *src, int len) { return NULL; }
 static inline struct snd_info_entry *snd_info_create_module_entry(struct module *module, const char *name, struct snd_info_entry *parent) { return NULL; }
 static inline struct snd_info_entry *snd_info_create_card_entry(struct snd_card *card, const char *name, struct snd_info_entry *parent) { return NULL; }
+static inline void snd_info_disconnect_entry(struct snd_info_entry *entry) { }
 static inline void snd_info_free_entry(struct snd_info_entry *entry) { ; }
 
 static inline int snd_info_card_create(struct snd_card *card) { return 0; }
diff --git a/sound/core/info.c b/sound/core/info.c
index c4d57d0809adf..023b4736aa6de 100644
--- a/sound/core/info.c
+++ b/sound/core/info.c
@@ -737,6 +737,23 @@ static void snd_info_clear_entries(struct snd_info_entry *entry)
 	entry->p = NULL;
 }
 
+/**
+ * snd_info_disconnect_entry - remove proc nodes and drain their callbacks
+ * @entry: root of the info entry subtree
+ *
+ * Retains the info entries for snd_info_free_entry().  Callers must serialize
+ * registration and destruction, and must not hold locks needed by callbacks.
+ */
+void snd_info_disconnect_entry(struct snd_info_entry *entry)
+{
+	if (entry && entry->p) {
+		proc_remove(entry->p);
+		guard(mutex)(&info_mutex);
+		snd_info_clear_entries(entry);
+	}
+}
+EXPORT_SYMBOL(snd_info_disconnect_entry);
+
 /**
  * snd_info_free_entry - release the info entry
  * @entry: the info entry
@@ -749,11 +766,7 @@ void snd_info_free_entry(struct snd_info_entry * entry)
 
 	if (!entry)
 		return;
-	if (entry->p) {
-		proc_remove(entry->p);
-		guard(mutex)(&info_mutex);
-		snd_info_clear_entries(entry);
-	}
+	snd_info_disconnect_entry(entry);
 
 	/* free all children at first */
 	list_for_each_entry_safe(p, n, &entry->children, list)
diff --git a/sound/core/pcm.c b/sound/core/pcm.c
index 7e2874cf2ff27..6c8274414c226 100644
--- a/sound/core/pcm.c
+++ b/sound/core/pcm.c
@@ -520,6 +520,11 @@ static int snd_pcm_stream_proc_init(struct snd_pcm_str *pstr)
 	return 0;
 }
 
+static void snd_pcm_stream_proc_disconnect(struct snd_pcm_str *pstr)
+{
+	snd_info_disconnect_entry(pstr->proc_root);
+}
+
 static int snd_pcm_stream_proc_done(struct snd_pcm_str *pstr)
 {
 	snd_info_free_entry(pstr->proc_root);
@@ -580,6 +585,7 @@ static int snd_pcm_substream_proc_init(struct snd_pcm_substream *substream)
 
 #else /* !CONFIG_SND_VERBOSE_PROCFS */
 static inline int snd_pcm_stream_proc_init(struct snd_pcm_str *pstr) { return 0; }
+static inline void snd_pcm_stream_proc_disconnect(struct snd_pcm_str *pstr) { }
 static inline int snd_pcm_stream_proc_done(struct snd_pcm_str *pstr) { return 0; }
 static inline int snd_pcm_substream_proc_init(struct snd_pcm_substream *substream) { return 0; }
 #endif /* CONFIG_SND_VERBOSE_PROCFS */
@@ -1096,33 +1102,37 @@ static int snd_pcm_dev_disconnect(struct snd_device *device)
 	int cidx;
 
 	guard(mutex)(&register_mutex);
-	guard(mutex)(&pcm->open_mutex);
-	wake_up(&pcm->open_wait);
-	list_del_init(&pcm->list);
-
-	for_each_pcm_substream(pcm, cidx, substream) {
-		snd_pcm_stream_lock_irq(substream);
-		if (substream->runtime) {
-			if (snd_pcm_running(substream))
-				snd_pcm_stop(substream, SNDRV_PCM_STATE_DISCONNECTED);
-			/* to be sure, set the state unconditionally */
-			__snd_pcm_set_state(substream->runtime,
-					    SNDRV_PCM_STATE_DISCONNECTED);
-			wake_up(&substream->runtime->sleep);
-			wake_up(&substream->runtime->tsleep);
+	scoped_guard(mutex, &pcm->open_mutex) {
+		wake_up(&pcm->open_wait);
+		list_del_init(&pcm->list);
+
+		for_each_pcm_substream(pcm, cidx, substream) {
+			snd_pcm_stream_lock_irq(substream);
+			if (substream->runtime) {
+				if (snd_pcm_running(substream))
+					snd_pcm_stop(substream, SNDRV_PCM_STATE_DISCONNECTED);
+				/* to be sure, set the state unconditionally */
+				__snd_pcm_set_state(substream->runtime,
+						    SNDRV_PCM_STATE_DISCONNECTED);
+				wake_up(&substream->runtime->sleep);
+				wake_up(&substream->runtime->tsleep);
+			}
+			snd_pcm_stream_unlock_irq(substream);
 		}
-		snd_pcm_stream_unlock_irq(substream);
-	}
 
-	for_each_pcm_substream(pcm, cidx, substream)
-		snd_pcm_sync_stop(substream, false);
+		for_each_pcm_substream(pcm, cidx, substream)
+			snd_pcm_sync_stop(substream, false);
 
-	pcm_call_notify(pcm, n_disconnect);
-	for (cidx = 0; cidx < 2; cidx++) {
-		if (pcm->streams[cidx].dev)
-			snd_unregister_device(pcm->streams[cidx].dev);
-		free_chmap(&pcm->streams[cidx]);
+		pcm_call_notify(pcm, n_disconnect);
+		for (cidx = 0; cidx < 2; cidx++) {
+			if (pcm->streams[cidx].dev)
+				snd_unregister_device(pcm->streams[cidx].dev);
+			free_chmap(&pcm->streams[cidx]);
+		}
 	}
+	/* Proc rundown can run release callbacks which take open_mutex. */
+	for (cidx = 0; cidx < 2; cidx++)
+		snd_pcm_stream_proc_disconnect(&pcm->streams[cidx]);
 	return 0;
 }
 
-- 
2.53.0

