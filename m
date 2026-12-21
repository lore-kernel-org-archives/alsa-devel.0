Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3084860AB5E1
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ha9yEf8/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/8jvhKl
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3A0F960238;
	Mon, 21 Dec 2026 18:21:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3A0F960238
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873713;
	bh=RPsZLLtsWGg+ic6yYtTM63iblOdKJ8K7D+b83X5lUQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ha9yEf8/wU/54G9R7Dq6uTid0Ts/BF8PSgWr8Pbk6z7fT4ef+OUq4E111V+L87HVB
	 VPpjdiAURUcUWr+oNddk/yDZrg+hsphib8HfUTQVAIwk1yItwAWjVULmWZvQT6IqiR
	 dwEWZQWykYRBKS3utLm7Y51P+BRNvUs/U5kPmIJQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DCD22F80774; Mon, 21 Dec 2026 18:19:49 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 13925F80759;
	Mon, 21 Dec 2026 18:19:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4345EF8063E; Mon, 21 Dec 2026 18:19:42 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873579;
	b=pQyzn6oDjZG7Dxd6q/WAmTN5QLjUNP/NboxqtQO0RZIAh7clLjt8jmF9aNf4aqjZqHyj
	 rCLTAFFH05+06YYT1IQykaCsuWIn3wNBGLJd0heaoHzjFDjEiEpL3NYVLZXHjCXSZwSL2
	 dHpdqqd2/pwO2PO+jr3OZkQmrVHIjy1BJif/HsklGyOB/BB6ObxvjHIIx7nSFPdXvqkyb
	 5Erph0PhGTzjDcRmV1btOQs1y3mUqPBRiJeWarUbQuIxfMW3UEf/aSRXiFACO6MOLkLFj
	 4P8wBO3lIbb8lm0Kz6QXnmYiyHFimwxfVfkwotphmbUO8df2dkTvzpKPRifr7Wmztig==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873579;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RPsZLLtsWGg+ic6yYtTM63iblOdKJ8K7D+b83X5lUQY=;
	b=ioYx9jYCP2j4Htk8KVPAHwQrCBtySN2cyzCvs5zXfLVJgRlJ1iaIsvvCVQysekBKZJLI
	 RNiq6WL+VrE1h3xmc1XioC94XERVNX3nNuAqAGXe0O/i8ujaRMxKa2m2lQRJQHLzelvC9
	 TvNMfgEj7nydRuOxmsVrAlhLFmqJE0CGV8UVOsSxFawuhWLiy3tZ1ssWEnrS9aAIGo73Q
	 4eaMEIdE6QIj/JjuyQeDZ5xM9wl1IgaduxKLA5XqMDaz2nntpCUOmKAdsGnMzJovVXK3X
	 BKrlDRvBHvhIb4HR9zl8nBwkot1monOwGPx5OeCQ8tDHxjoB6FsiiQT/apkFp8ujrLQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b="Z/8jvhKl";
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 59D84F8060D
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:19:38 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 59D84F8060D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Z/8jvhKl
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1504452B6;
	Mon, 21 Dec 2026 17:19:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4521F1F000E8;
	Mon, 21 Dec 2026 17:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873576;
	bh=N10UdvSSi6ADFt8bTcHJLjGO98Wfb9d3rMkEKbZ/qoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z/8jvhKlqOCDPahXP7dDzpZRlcs+Pxjys/NEi0owgWK8aSvI7NIV8cq/ULHdr1sCl
	 PuHsi9MWRoaN//x5QAtTvyDTsdqtC4f3BrRiQsPB0L3k7aw3WwytS5/CgRkrn/6x4D
	 zjcW0FcvyftKFCF9zazuH18oB18ESHeQOH2xZ5NoWQdJrHVEK/3ILZnEP8ZDeO+lgF
	 /g/KTyj+Kr4JZSZfC4KdEzuO66Seb6449i69rEiqMBJ3Ic9aAgKbVesZd3nCdi+5tv
	 m6vjrKRtpuVZhFyJus7lRsvt76OISrvW0ubQjL1OxPcS+uW6wogMCR2lhfHBNAMa7b
	 VeeIRlTjb1HFA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cezary Rojewski <cezary.rojewski@intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	pierre-louis.bossart@linux.intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: Intel: avs: Verify sizes of configs
 coming from topology
Date: Mon, 21 Dec 2026 11:51:58 -0500
Message-ID: <20261221171316.1184659-203-sashal@kernel.org>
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
Message-ID-Hash: F6MOQRXM6F2CRBPOV3LSW4LNMWNVGADP
X-Message-ID-Hash: F6MOQRXM6F2CRBPOV3LSW4LNMWNVGADP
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/F6MOQRXM6F2CRBPOV3LSW4LNMWNVGADP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Cezary Rojewski <cezary.rojewski@intel.com>

[ Upstream commit 6e6aedb1f8767e343707d89651a2051bff28be07 ]

Before operating on the init_config or NHLT-blob entries check whether
their sizes are within bounds of the block being parsed.

Signed-off-by: Cezary Rojewski <cezary.rojewski@intel.com>
Link: https://patch.msgid.link/20261015190240.729793-3-cezary.rojewski@intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Summary:** I recommend backporting this to 7.3.6. It is a 6-line
bounds check that stops the AVS driver from reading past the topology
firmware buffer when the file is malformed. It applies cleanly, and the
other two patches from the same series are already in this tree.

## Phase 1: Commit message

- **Step 1.1** Record: subsystem `ASoC: Intel: avs`; action verb
  "Verify"; intent is to bounds-check the sizes of init_config and NHLT-
  blob entries that come from the topology file.
- **Step 1.2** Record: tags are the author's Signed-off-by (Cezary
  Rojewski, AVS maintainer per MAINTAINERS:12989), `Link: https://patch.
  msgid.link/20261015190240.729793-3-cezary.rojewski@intel.com`, and
  Mark Brown's Signed-off-by. There is no Reported-by, Tested-by,
  Reviewed-by, Fixes: or Cc: stable.
- **Step 1.3** Record: the body says sizes must be checked against the
  block being parsed before use. The cover letter says the patch fixes
  "problems found by static analyzers". It gives no stack trace and no
  version information.
- **Step 1.4** Record: this is a bug fix worded as hardening. A length
  field taken from the file drives a `memcpy` / `devm_kmemdup` with no
  bounds check, which is an out-of-bounds read.

## Phase 2: Diff analysis

- **Step 2.1** Record: one file, `sound/soc/intel/avs/topology.c`,
  +6/-0. Functions: `avs_tplg_parse_initial_configs()` and
  `avs_tplg_parse_nhlt_configs()`. A single-file surgical change.
- **Step 2.2** Record:
  - **Hunk 1 (init configs).**
    - Before: the return value of `parse_dictionary_entries()` was
      ignored. `config->length`, read from the file, was then used
      directly in `devm_kmemdup(init_config_data, config->length)`.
      After that, `block_size -= esize` could wrap, because `block_size`
      is a u32.
    - After: a parse error is returned, and `config->length >
      block_size` gives -EINVAL.
  - **Hunk 2 (NHLT).**
    - Before: `memcpy(config->blob->capabilities, tuples + esize,
      capabilities_size)`, where `capabilities_size` comes from the file
      through `avs_parse_nhlt_config_size()`.
    - After: -EINVAL if `capabilities_size > block_size`.
- **Step 2.3** Record: bounds check / OOB read (category d). The
  destination buffers are sized from the same length field, so this is
  not a heap write overflow. The read source can run past the end of the
  firmware buffer. In the init-config path the u32 `block_size` can also
  wrap, which lets the loop keep walking `tuples` out of bounds.
- **Step 2.4** Record: the fix is obviously correct, and only invalid
  topologies take the new error paths. One thing to know: the check
  compares against `block_size` before the tuple size is subtracted, so
  it is somewhat loose. It still stops arbitrary large lengths. A valid
  topology always has length ≤ the remaining block, so the regression
  risk is negligible.

## Phase 3: Git history

- **Step 3.1** Record:
  - The init-config parser comes from 1b4217ebbb3e9, "Add topology
    parsing support for initial config", released in v6.9. It was
    adjusted by e9ca3db9f01a7 in v6.14.
  - The NHLT parser comes from dd9896d41fdf1, "Allow the topology to
    carry NHLT data", released in v6.19.
  - Both are in this tree.
- **Step 3.2** Record: there is no Fixes: tag. The implicit targets,
  1b4217ebbb3e9 and dd9896d41fdf1, are both ancestors of HEAD.
- **Step 3.3** Record:
  - The upstream commit is 6e6aedb1f8767, first in next-20261016 and in
    v7.4-rc1. It is patch 2/3 of a series.
  - Patches 1/3 (85bc213f96ac0) and 3/3 (05c2975b42672) are already in
    v7.3.x as 4d5918f0ada39 and dada72f660b69.
  - 681e91035dc79, "Refactor and fix init_config access", is already in
    v7.3.
  - The patch is standalone.
- **Step 3.4** Record: the author is the AVS driver maintainer.
- **Step 3.5** Record: no prerequisites. `git apply --check` of the
  upstream patch on v7.3.6 returns rc=0.

## Phase 4: Mailing list

- **Step 4.1** Record: `b4 dig` found one revision (v1) at the
  patch.msgid.link URL above. The only reply on the thread is Amadeusz
  Sławiński's comment on 1/3. Patch 2/3 received no comments and no
  NAKs. Mark Brown applied the series to for-7.4.
- **Step 4.2** Record: sent To broonie and linux-sound, Cc tiwai, perex,
  amade and LKML.
- **Step 4.3** Record: there is no bug report. The cover letter
  attributes the finding to static analysis.
- **Step 4.4** Record: the two sibling patches are already in stable;
  this one was left out, presumably because it has no Fixes: tag.
- **Step 4.5** Record: both lei searches timed out, so the results are
  partial. The partial results show the subject only in the 7.4 merge-
  window pull requests, with no stable discussion.

## Phase 5: Semantic analysis

- **Step 5.1** Record: the modified functions are
  `avs_tplg_parse_initial_configs()` and
  `avs_tplg_parse_nhlt_configs()`.
- **Step 5.2** Record: both are called only from `avs_manifest()`, at
  topology.c:2110 and :2129. `avs_manifest()` is the `.manifest`
  callback that soc-topology calls while loading the AVS topology
  firmware.
- **Step 5.3** Record: the callees are `parse_dictionary_entries()`,
  `devm_kmemdup()` and `memcpy()`. `avs_parse_nhlt_config_size()`
  allocates the blob using the size taken from the file.
- **Step 5.4** Record: the path is component probe → topology load from
  /lib/firmware → manifest parse. soc-topology checks the outer header
  against `fw->size`, but these inner lengths are only checked by the
  AVS driver. Triggering the bug needs a malformed or corrupted topology
  file, which is root-controlled, so unprivileged users cannot reach it.
- **Step 5.5** Record: sibling parsers already use bounded helpers such
  as `avs_tplg_vendor_array_lookup_next()`, which checks `tuples_size >
  block_size`. These two raw-data paths were the gaps.

## Phase 6: Local tree

- **Step 6.1** Record: the tree is v7.3.6, and the buggy code is present
  there byte-for-byte.
- **Step 6.2** Record: the patch applies cleanly.
- **Step 6.3** Record: no equivalent fix is already in this tree.

## Phase 7: Subsystem

- **Step 7.1** Record: Intel AVS audio driver, PERIPHERAL to IMPORTANT.
  It is the default audio stack on a range of Intel platforms.
- **Step 7.2** Record: the driver is actively maintained and gets
  regular hardening fixes.

## Phase 8: Impact and risk

- **Step 8.1** Record: affects users of the AVS driver.
- **Step 8.2** Record: triggered only by a malformed topology file at
  load time. Not reachable by unprivileged users.
- **Step 8.3** Record: an out-of-bounds read of the firmware buffer. It
  can oops if the read crosses the end of the buffer's mapping, and
  garbage data can end up in configs sent to the DSP. Severity MEDIUM.
- **Step 8.4** Record: low-to-moderate benefit, very low risk. The ratio
  favors backporting.

## Phase 9: Synthesis

**For:**
- It is a real OOB-read and size-underflow bug in code that has shipped
  since v6.9 and v6.19.
- The fix is 6 lines, comes from the maintainer, has been in mainline
  since v7.4-rc1, and applies cleanly.
- Its two sibling patches are already in this tree.

**Against:**
- It needs a malformed, root-supplied file to trigger.
- It came from static analysis, not a user report.

**Unresolved:**
- The lei searches timed out, so the stable-list search is incomplete.
- I did not check how the firmware buffer is allocated, so whether an
  over-read faults or silently reads adjacent memory is unverified.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct | PASS |
| 2 | Real bug | PASS: an unchecked length from the file is used in
memcpy/kmemdup |
| 3 | Important | PASS, borderline: memory-safety hardening of firmware
parsing |
| 4 | Small | PASS: +6 lines |
| 5 | No new features | PASS |
| 6 | Applies | PASS: clean |

**Exception category:** none.

**Decision:** Firmware and topology parser bounds checks of this kind
are routinely taken into stable. The fix carries essentially no
regression risk, closes an OOB read, and fills the gap left when its
siblings were picked.

## Verification

- [Phase 1] Read the upstream commit 6e6aedb1f8767: no Fixes:, Reported-
  by or review tags. The cover letter (from the b4 mbox) says the issues
  were found by static analyzers.
- [Phase 2] Read both functions in the local tree. Confirmed that
  `config->length` and `capabilities_size` come from topology tokens,
  and that `avs_parse_nhlt_config_size()` allocates the blob from the
  same size, so the hazard is a source over-read.
- [Phase 3] `git blame` attributes the code to 1b4217ebbb3e9 (v6.9),
  dd9896d41fdf1 (v6.19) and e9ca3db9f01a7; all are ancestors of HEAD.
  Siblings 4d5918f0ada39 and dada72f660b69 are in v7.3..HEAD. `git log
  --grep=6e6aedb1f876` on origin/master found no follow-up fix.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6: rc=0.
- [Phase 4] `b4 dig -a`: single v1 revision. The mbox shows no comments
  on 2/3 and Mark Brown's "Applied to for-7.4".
- [Phase 4] lei searches timed out; partial results show the subject
  only in the 7.4 pull requests.
- [Phase 5] Callers: only `avs_manifest()`. soc-topology validates the
  outer header payload against `fw->size` (soc-topology.c:1994) but not
  these inner lengths.
- [Phase 6] `git describe` gives v7.3.6. `git merge-base --is-ancestor
  6e6aedb1f8767 v7.4-rc1` returns true.
- UNVERIFIED: how the firmware buffer is allocated, and therefore
  whether an over-read faults or silently reads adjacent data.
- UNVERIFIED: complete lore and stable-list coverage, because the
  searches timed out.

**YES**

 sound/soc/intel/avs/topology.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/intel/avs/topology.c b/sound/soc/intel/avs/topology.c
index 5d70be63a4a7c..3134a331e23f9 100644
--- a/sound/soc/intel/avs/topology.c
+++ b/sound/soc/intel/avs/topology.c
@@ -1720,6 +1720,10 @@ static int avs_tplg_parse_initial_configs(struct snd_soc_component *comp,
 					       AVS_TKN_INIT_CONFIG_ID_U32,
 					       mod_init_config_parsers,
 					       ARRAY_SIZE(mod_init_config_parsers));
+		if (ret)
+			return ret;
+		if (config->length > block_size)
+			return -EINVAL;
 
 		block_size -= esize;
 
@@ -1790,6 +1794,8 @@ static int avs_tplg_parse_nhlt_configs(struct snd_soc_component *comp,
 		/* With tuples parsed, the blob shall be allocated. */
 		if (!config->blob)
 			return -EINVAL;
+		if (config->blob->capabilities_size > block_size)
+			return -EINVAL;
 
 		/* Consume the raw data and move to the next entry. */
 		memcpy(config->blob->capabilities, (u8 *)tuples + esize,
-- 
2.53.0

