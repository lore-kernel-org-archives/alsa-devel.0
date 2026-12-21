Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D11606A6B5
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=i85bHMtw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVUV5bAl
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 44490606B6;
	Mon, 21 Dec 2026 18:54:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 44490606B6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875684;
	bh=enOw+1p884KOZ4QRCRjrcthFXFGzfNXK+FQpNafvy4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=i85bHMtwaBVfJjtfY2+DajDBFrl80Kbz9Zot3W5tO0VSQ1Q2x++Y4vhE5LtUFeOsl
	 HRbepjOjnd6N+TRJvq3A2xUlKtHbIIJI2Sok4viakviUsuPpv95pqdimwxurI07+U6
	 FE9fnSRdOL934TWOy+W7CuA14P+NvQEmG6dFZmok=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 35134F89B09; Mon, 21 Dec 2026 18:43:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 91C52F89B06;
	Mon, 21 Dec 2026 18:43:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1D44FF89846; Mon, 21 Dec 2026 18:43:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874979;
	b=dC5wuQiMo/5WIRmz0sb2njfD72Noof3NmVWBe3BVCxyawHk5ouWEO751jlZrG4yO9mNb
	 HcJqDVU9DXTPGPps/Cc9pMG4MXSC3c59fq5gc/Xg2/5Rc2iO3/E0zYoT91K+pn0DDDhUS
	 p5xJ6v7nWi4DJMRSWahvxURKiH5OVRox6OfQz8bQ5h7RANiWqFX3dYBSs5/onNUFiuvmt
	 Cvp6F4eaT/BVOyIfqJi18NO3po1GDDom4f5nQiwd6aeDZr+ll9JjVsDA5m4YdgbSPzDXg
	 vw7aXacwrtd6SoCSpESqLdblzsM9AKTcoyxRGbjezBtfX6NoA5z/ng6lT6DQJdtSkaQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874979;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=enOw+1p884KOZ4QRCRjrcthFXFGzfNXK+FQpNafvy4w=;
	b=bJhdWFn4dBEOd14K3ffDgaIsolRD+fSvvKXEPFhfe2tPIEV3IHM54/+zqvW2lIGc+TkQ
	 926l8S0Z9xXast716pi2w1YZZEiyCSSaymt0vtQSJkp3XXrQs30Z1oHePK2023fSiBNTZ
	 11k/HdIFQUDYKUv2Uhmz/IlZhMbDexB6NSj2bJLmRfH7KLKU3tQoublepXBxscXja/KSn
	 gZG2ZgkSo0mQUUS3O8YekkOyhlWAgDLOfGyhaUQBSX2gSfT63v2zlO1J6+LbiO2b0UuSK
	 hbqL06cqaTPT/0QnG7FUidE2N8pVgsH4rkdRPFgj641Dp+vuuZT4EkbES/KUpLB13BA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=jVUV5bAl;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 122F2F89843;
	Mon, 21 Dec 2026 18:42:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 122F2F89843
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=jVUV5bAl
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18BEA626B9;
	Mon, 21 Dec 2026 17:42:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BAA1F000DA;
	Mon, 21 Dec 2026 17:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874975;
	bh=43CtioXCpEQIpKCXDcvhxsv/V43KedYVRv7P0yro/70=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVUV5bAlUFa8aDuhv2eLhTVC7e2SWIfNRM7cNVCSsoBJyHtRHgIF2gkdPCZY/oJur
	 4WYZRcWyh+6VfyBps/mhsga4qpaTj8bfcmbz4CX6yB2cyEIvthHyOMHrl+q0RAlMUb
	 /PO45MChapkUfw0pgG2PHPX2pzJQI1MgfhgRk8JyGh7hZ2tipT0sMoPGCgbT2kj3kC
	 WkSw7CPuK5gnHKqBuNzH1q+EaYv6HHKnyIY0ob6lKGlJyaS+SjXzldy+vcDce/Bt6w
	 QcDtjQ40EWMnnkieZ0adSa7uibO6FJndEiMjz+NJqTHVsLeTo3QzETTg6/RkHrVLNh
	 K/Z0O28kxlkBg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	pierre-louis.bossart@linux.intel.com,
	lgirdwood@gmail.com,
	yung-chuan.liao@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	daniel.baluta@nxp.com,
	perex@perex.cz,
	tiwai@suse.com,
	sound-open-firmware@alsa-project.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ASoC: SOF: sof-audio: Fix the pipeline_list
 population
Date: Mon, 21 Dec 2026 12:04:45 -0500
Message-ID: <20261221171316.1184659-970-sashal@kernel.org>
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
Message-ID-Hash: WB75CTHRJP4F3HOV3HQ6U2QQZN63CV7K
X-Message-ID-Hash: WB75CTHRJP4F3HOV3HQ6U2QQZN63CV7K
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WB75CTHRJP4F3HOV3HQ6U2QQZN63CV7K/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>

[ Upstream commit be887709bd9980ec2e3a5361a59e60f2e5038028 ]

Two issues with the way sof_set_up_widgets_in_path() adds a pipeline to
the list of pipelines to be triggered:

The count is incremented before the array entry is written, so the last
entry of the list is NULL for a short window. A concurrent user of the
list, like sof_ipc4_trigger_pipelines(), can see the incremented count
with the entry still unset.

A widget which is not part of a pipeline has no spipe, but it is still
added to the list, resulting in a NULL entry within the count.

Store the entry before incrementing the count and skip the widgets
without a pipeline.

Signed-off-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Link: https://patch.msgid.link/20261007084955.1256-11-peter.ujfalusi@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `be887709bd998` to the checked-out **Linux v7.3.6** tree. Its
SOF audio driver can count a NULL pointer as a pipeline, retain that
entry after setup fails, and later hand the list to IPC4 code that
dereferences each counted entry. The NULL guard fixes a concrete
bookkeeping error independently of the concurrency claim. The patch
applies cleanly, and the patched list-building function passed focused
behavioral tests. [List construction](/home/sasha/linux-
cve/sound/soc/sof/sof-audio.c:627) · [Setup error
handling](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:832) · [IPC4
consumer](/home/sasha/linux-cve/sound/soc/sof/ipc4-pcm.c:439)

### Phase 1 — Commit message

- **1.1 Record:** `ASoC: SOF: sof-audio` is the subsystem prefix. The
  verb is *Fix*. The stated intent is to ensure the PCM trigger list
  counts only populated pipeline entries.
- **1.2 Record:** The complete trailers are `Signed-off-by: Peter
  Ujfalusi <peter.ujfalusi@linux.intel.com>`, the `Link:` below, and
  `Signed-off-by: Mark Brown <broonie@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  `Cc` trailers. [Original submission](https://patch.msgid.link/20261007
  084955.1256-11-peter.ujfalusi@linux.intel.com)
- **1.3 Record:** The author describes two ways a reader can encounter
  NULL. The writer increments `count` before filling the slot, and it
  can explicitly store a widget’s NULL `spipe`. The message identifies
  the IPC4 trigger as a consumer. It gives no affected version, crash
  trace, or reproducer.
- **1.4 Record:** This is an explicit correctness fix. The second defect
  requires no timing coincidence to create the invalid entry.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `sound/soc/sof/sof-audio.c`, changes by
  **+5/−1**. Both hunks are in `sof_set_up_widgets_in_path()`.
- **2.2 Record:** The first hunk checks `swidget->spipe` after
  successful widget setup. A widget without a pipeline now goes directly
  to `sink_setup`, so its downstream widgets are still visited. The
  second hunk stores a newly discovered pipeline in `pipelines[i]`
  before incrementing `count`. Duplicate detection and source-to-sink
  ordering are preserved. [Widget traversal](/home/sasha/linux-
  cve/sound/soc/sof/sof-audio.c:599)
- **2.3 Record:** The verified defect is a NULL entry inside the counted
  portion of the array. IPC4 checks the array pointer and count, then
  dereferences `pipelines[0]`. It also dereferences later entries while
  building the trigger list. [First entry](/home/sasha/linux-
  cve/sound/soc/sof/ipc4-pcm.c:442) · [Later entries](/home/sasha/linux-
  cve/sound/soc/sof/ipc4-pcm.c:503) · [Dereference in
  helper](/home/sasha/linux-cve/sound/soc/sof/ipc4-pcm.c:176)
- **2.4 Record:** The guard is surgical and correct for the trigger
  list. The store reorder also produced the intended instruction order
  in the local x86-64 build. Two ordinary C stores alone provide no
  portable cross-CPU publication guarantee. I give the patch credit for
  excluding NULL entries without treating it as a complete
  synchronization fix. [Kernel memory-ordering
  documentation](/home/sasha/linux-cve/Documentation/memory-
  barriers.txt:268)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `19137532dbe32` as introducing the
  count-before-store append and `9c04363d222bc` as converting its
  payload to `swidget->spipe`. Both entered mainline in the v6.3 cycle
  and are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes:` target. I inspected both blame
  origins. A related fix, `251a2b1185153`, added the IPC4 zero-count
  check after an earlier setup-failure issue. A positive count
  containing NULL still passes that check.
- **3.3 Record:** Local file history includes `f462697680aa1`, which
  split widget preparation and setup, and `74b11b22b5942`, which changed
  traversal of aggregated DAIs. The candidate fits the resulting local
  function. It was posted in a series and has standalone value here.
- **3.4 Record:** Peter Ujfalusi is a listed SOF maintainer. His local
  history also includes IPC4 topology fixes `94648dc65e66d` and
  `c599f0f52139f`. Mark Brown is a listed ASoC maintainer. [SOF
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25691) · [ASoC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** The candidate uses existing fields and the existing
  `sink_setup` label. The adjacent commits `9d16a6633f460` and
  `973851a710c12` address trigger/free serialization and widget teardown
  respectively. Neither is a prerequisite for fixing list population.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` matched the commit by patch ID to **v5
  10/28**. The series went through v1–v5. This fix first appeared
  separately in v3, and its v3, v4, v5, and committed diffs have
  identical patch IDs. In v2, Pierre-Louis Bossart asked whether the
  related teardown change could move earlier or be submitted separately.
  I found no patch-specific NAK or stable nomination in the retrieved
  threads. [v2 review](https://lore.kernel.org/r/3fa25bea-1525-41d6-
  b4e3-2b16ddd59e92@linux.dev) · [v5 cover
  letter](https://lore.kernel.org/linux-
  sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/)
- **4.2 Record:** `b4 dig -w` and the original headers confirm that Mark
  Brown, Liam Girdwood, and `linux-sound` received the patch, alongside
  SOF maintainers and reviewers including Bard Liao, Daniel Baluta, Kai
  Vehmanen, and Pierre-Louis Bossart. Brown acknowledged applying the
  series. The individual patch carries no formal review trailer.
  [Maintainer reply](https://lore.kernel.org/r/179137184235.2423942.7003
  058373537926327.b4-ty@b4)
- **4.3 Record:** The commit link leads to the patch submission. I found
  no independent crash report or affected-user count. The cover letter
  reports series testing on Arrow Lake IPC4 speaker and headphone
  playback, plus IPC3 testing by NXP. It does not identify a test of
  this specific fault. [Series test
  report](https://lore.kernel.org/linux-
  sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/)
- **4.4 Record:** The series adds IPC4 compressed audio. Its revision
  notes explicitly explain the split between correcting list population
  and serializing teardown. The ordinary PCM caller and IPC4 consumer
  already exist in v7.3.6. [Series revision
  notes](https://lore.kernel.org/linux-
  sound/20261007084955.1256-1-peter.ujfalusi@linux.intel.com/)
- **4.5 Record:** Stable-list searches by subject and function were
  inconclusive. Direct archive queries returned HTTP 403 or server
  errors, and indexed web searches returned no results. Independent
  stable discussion remains unverified.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `sof_set_up_widgets_in_path()` is the only modified
  function.
- **5.2 Record:** Its direct callers are `sof_walk_widgets_in_order()`
  in the `SOF_WIDGET_SETUP` case and the function’s own recursive sink
  traversal. `sof_pcm_prepare()` reaches it through
  `sof_widget_list_setup()`. [Prepare callback](/home/sasha/linux-
  cve/sound/soc/sof/pcm.c:361) · [Setup dispatch](/home/sasha/linux-
  cve/sound/soc/sof/sof-audio.c:694)
- **5.3 Record:** `sof_widget_setup_unlocked()` can return success
  immediately for a widget without private data. Topology loading
  initializes widgets with zeroed storage and assigns non-scheduler
  widgets to pipelines by matching pipeline ID. Consequently, successful
  widget setup alone does not establish that `spipe` is valid. [Widget
  setup](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:152) ·
  [Topology association](/home/sasha/linux-
  cve/sound/soc/sof/topology.c:2247)
- **5.4 Record:** ALSA PCM prepare and trigger operations reach the SOF
  callbacks through ASoC. There is an important constraint on the crash
  claim. Ordinary DSP-backed setup subsequently rejects a missing
  pipeline with `-EINVAL`. Its rollback frees and unprepares widgets
  without resetting `pipeline_list->count`, and the normal count reset
  is gated by `setup_done`. Thus a failed prepare can leave the counted
  NULL behind. Separately, ALSA gates normal START on prepared state,
  and DPCM defers triggers during a front-end update. I could verify the
  invalid retained state and the unsafe consumer, but not a same-stream
  setup/trigger overlap on hardware. [Completion and
  rollback](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:797) ·
  [Count reset](/home/sasha/linux-cve/sound/soc/sof/sof-audio.c:846) ·
  [ALSA START checks](/home/sasha/linux-
  cve/sound/core/pcm_native.c:1474) · [DPCM trigger
  deferral](/home/sasha/linux-cve/sound/soc/soc-pcm.c:2577)
- **5.5 Record:** The IPC4 chained-DMA trigger also dereferences every
  counted pipeline. A nearby trigger-list builder already stores its
  pipeline instance ID before incrementing its count. [Chained-DMA
  consumer](/home/sasha/linux-cve/sound/soc/sof/ipc4-pcm.c:368) ·
  [Sibling append](/home/sasha/linux-cve/sound/soc/sof/ipc4-pcm.c:165)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The checked-out producer contains both original
  statements in their original order and has no `spipe` check before
  append. [Local producer](/home/sasha/linux-cve/sound/soc/sof/sof-
  audio.c:636)
- **6.2 Record:** `git apply --check --verbose` passed both hunks with a
  one-line offset. No edits were required. A patched temporary copy
  compiled as an x86-64 kernel object against this checkout’s prepared
  headers.
- **6.3 Record:** The older empty-list guard is present. Inspection of
  the current producer and consumer confirms that it cannot protect a
  nonempty list containing NULL. [Local IPC4 guard](/home/sasha/linux-
  cve/sound/soc/sof/ipc4-pcm.c:438)

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT, driver-specific.** The changed code
  belongs to ASoC Sound Open Firmware. The verified consumer is the IPC4
  PCM implementation, built with `CONFIG_SND_SOC_SOF_IPC4`. [SOF build
  rules](/home/sasha/linux-cve/sound/soc/sof/Makefile:13)
- **7.2 Record:** The subsystem is active. The latest 20 local SOF
  commits include DMA teardown, IPC4 topology, and event-handler locking
  fixes. Blame nevertheless dates this particular append logic to 2023.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of SOF audio with the
  IPC4 pipeline list and a relevant widget topology. The defect is in
  per-stream playback or capture setup.
- **8.2 Record:** The persistent defect requires an allocated list and a
  visited widget whose setup succeeds with `spipe == NULL`. A process
  with PCM device access can reach the ordinary callbacks. The frequency
  of affected topologies and an independently demonstrated unprivileged
  crash are unknown.
- **8.3 Record:** **HIGH potential impact.** Reading such an entry in
  the IPC4 trigger path dereferences NULL and can cause a kernel oops.
  The faulty append and error-path retention are visible in source. A
  field oops or system-wide panic was not verified.
- **8.4 Record:** **Favorable benefit at low regression risk.** The
  patch excludes an entry that cannot represent a triggerable pipeline
  while preserving widget setup, downstream traversal, and valid
  pipeline order. It changes no allocation, lock, ABI, or firmware
  message.

### Phase 9 — Stable decision

- **9.1 Record:** The case for backporting rests on the local
  producer/consumer mismatch, retention across setup failure, clean
  application, and focused tests. The limitations are the lack of a
  field crash report, unknown incidence, and incomplete evidence for the
  concurrency claim. The verified NULL-entry defect is sufficient on its
  own.
- **9.2 Record:** The six criteria below are assessed against the
  checkout’s stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The NULL guard preserves sink
traversal. The patched function passed focused tests, and upstream
reported series-level hardware testing. |
| Fixes a real bug affecting users | PASS | PCM setup can retain a
counted NULL in a list whose IPC4 consumers require valid pointers. |
| Important issue | PASS | A counted NULL can cause a kernel oops when
consumed. |
| Small and contained | PASS | One function, one file, +5/−1. |
| No new feature or API | PASS | Only existing list-population logic
changes. |
| Applies to this tree | PASS | Both hunks passed the apply check, and
the patched object compiled. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver correctness fix.
- **9.4 Record:** Recommend the standalone backport to **v7.3.6** on the
  verified NULL-entry defect.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `be887709bd998` with a date- and path-limited lookup. `git
show` confirmed the author, subject, body, and all three trailers. |
| 2 | Compared the before/after blobs, inspected both hunks, and checked
`--numstat`. Applied the diff to a temporary copy, compiled it, and
inspected the append instructions. The x86-64 object stores the pointer
before incrementing the count. |
| 3 | Ran line-limited blame, inspected both origin commits and the
older empty-list fix, and used `merge-base --is-ancestor` against
release tags and HEAD. Examined path-limited file, author, and adjacent
series history and checked `MAINTAINERS`. |
| 4 | The first bounded `b4 dig` timed out. Its retry, `-a`, and `-w`
completed. Direct web/raw access failed, but the v5 thread mbox and
earlier threads retrieved through `b4` provided the cover letter,
recipients, review, and test report. Compared patch IDs across v3–v5 and
the commit. Stable-specific archive searches remained inconclusive. |
| 5 | Semcode was unavailable. Used source searches and function bodies
to trace topology assignment, recursive setup, error rollback, PCM state
checks, trigger dispatch, and both IPC4 consumers. |
| 6 | Verified the tag, Makefile version, clean target file, local
source, and related file history. `git apply --check` passed. The
temporary object build succeeded. The checkout’s `.config` disables
ASoC, so this was an isolated object build. |
| 7 | Checked SOF build rules, maintainer entries, and the latest 20
path-limited subsystem commits. |
| 8 | Ran the actual patched traversal function with stubbed hardware
and graph helpers. It passed checks for a pipeline-less intermediate
widget, downstream traversal, valid pipeline order, duplicate
suppression, an absent array, and setup-error propagation. No hardware
crash or concurrent interleaving was tested. |
| 9 | Compared the verified defect, test scope, patch size,
dependencies, and applicability with the local stable rules. Field
incidence, same-stream concurrency, and independent stable-list
discussion were excluded from the decision. |

**YES**

 sound/soc/sof/sof-audio.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/sof/sof-audio.c b/sound/soc/sof/sof-audio.c
index af64e2f1170bb..00c7970d9384b 100644
--- a/sound/soc/sof/sof-audio.c
+++ b/sound/soc/sof/sof-audio.c
@@ -628,6 +628,10 @@ static int sof_set_up_widgets_in_path(struct snd_sof_dev *sdev, struct snd_soc_d
 		if (!pipeline_list->pipelines)
 			goto sink_setup;
 
+		/* a widget which is not part of a pipeline has nothing to trigger */
+		if (!swidget->spipe)
+			goto sink_setup;
+
 		/*
 		 * Add the widget's pipe_widget to the list of pipelines to be triggered if not
 		 * already in the list. This will result in the pipelines getting added in the
@@ -640,8 +644,8 @@ static int sof_set_up_widgets_in_path(struct snd_sof_dev *sdev, struct snd_soc_d
 		}
 
 		if (i == pipeline_list->count) {
-			pipeline_list->count++;
 			pipeline_list->pipelines[i] = swidget->spipe;
+			pipeline_list->count++;
 		}
 	}
 
-- 
2.53.0

