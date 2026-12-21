Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E2D617B100
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=IW55B2oe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAHiMNMu
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 912BB60520;
	Mon, 21 Dec 2026 18:44:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 912BB60520
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875086;
	bh=Up7P5OzoTeMcNj6wkG7TxTqBT+C4I9O5BWRloIOkA9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=IW55B2oeWB6vJPpWxwqWpY569KR5clQMOFohRIfXnEnSwRbdvBs311V0maCZyDDbX
	 eUE2D9vtC6g6+JRNSFeyVy1HzvemEQBx2vPz7dAFsPnsl6IEfm1kfeX+oQDEkVSmo4
	 5dJ9+Ze4QDKwRM9vKE4d7cL4mmgzAGV01G1dByIk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A4B8BF806D3; Mon, 21 Dec 2026 18:35:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5AF6FF89A05;
	Mon, 21 Dec 2026 18:35:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C33F6F899FA; Mon, 21 Dec 2026 18:35:15 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874514;
	b=UArHcJBq+/myOGNXcpCmszbU0XHqVaWRNEGYr4UvbPdjBTOrgz5hu0QSHBSsphmYxJqf
	 nxhiFMxbqPEyp3MJNnxEaFLpAgx8Ugygu1HYAneaCd6H5pfhIpt2cw76MQfoxv/WCY3+W
	 nAu8nZtH/78dhoASkhX1hqsdUGXmALBBRYVr2lzyp1j0/26AyRFMdczfLvkcZZ84O2e86
	 nnvdxkkj26rixjBl2PAUAuvshsekLj2DzzreQz7aoEG/TTDUPffb6em6Nj+6ZrNMyCMWp
	 9vB3UuVkZ1OGMWZs4Hrl+PjtqP+wts2ZxUEf9zkge41zz384DcxCIrCOvOz6Di78iQw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874514;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Up7P5OzoTeMcNj6wkG7TxTqBT+C4I9O5BWRloIOkA9w=;
	b=gWVX6YvJb9nSZu8XMPTnV+S63z1QIT+iV3xJcYICf2ry3nzHKMJMcD4Kx8bQG789FDqQ
	 /i5BeQZ1g/zXEuKnWwh3pUT/Szesod9LSsajJ6kPD14fFsemuOK16IkEZ9C16KNf/clI5
	 BkTZAXBRI5SfRxZ9R6dvZUIlp6lINUI39phRTYxOeVniOenpYGxl5sIb92GstnsrbdpMe
	 tSvcx2FECglkIt1MgC/K6SeEB9VpEZxZ/P+YZhv2noTxUooAdelP54kLGTpO4YPNQcQpL
	 jXD0/4xSjB7PEZ4Or4+ji65gax05i1OuRvq2hf2EgLj3KqaCgZWhfxGPgQHkgAFUeZQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SAHiMNMu;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 6C87BF89892
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:35:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6C87BF89892
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SAHiMNMu
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7489862526;
	Mon, 21 Dec 2026 17:35:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97CB61F000DB;
	Mon, 21 Dec 2026 17:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874512;
	bh=0Brir6d70JJLCn/Gud0dfgyNFVIQz71/GSNfot7xJoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SAHiMNMuDnHtSNyi0C1bJqi4ak8VCXILyn1BK2U5bsTrZHcE4M6MfcMxUpYr8fODW
	 WhsopqZn64JQ2cPyC39iCQ1oKqwzJozlewSBzSFGigCPDp4hq8o/kTJrXWMn4ox4Hc
	 P/3T4P4FRTqBo2AgSjWZvHLE3d0shlzwyWZdmBg2LE7kZHXHGgw7DYhzaxEraEf2i3
	 rdGP3bB7yoPk5f8QKrbJ84AagKgASXozbukLHX72xEojrktg3kzpRrxSn1hh/AYvRz
	 YBX9U8y5v3LjlqrDrN5Ic2K80RbWJYF8/v+bZFZRlpu7kdFsArBjyP2CW+DSmqE/5E
	 h2MFjCAwohoEQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
	Patrick Daether <daether@pd-digital.de>,
	=?UTF-8?q?P=C3=A9ter=20Ujfalusi?= <peter.ujfalusi@linux.intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	cezary.rojewski@intel.com,
	pierre-louis.bossart@linux.intel.com,
	liam.r.girdwood@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: soc-acpi-intel-arl-match: add rt712 on link
 0 config
Date: Mon, 21 Dec 2026 12:00:25 -0500
Message-ID: <20261221171316.1184659-710-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit
Message-ID-Hash: XBS6T7SILDJ3PCYZHDEGNTLY3V4CPQK5
X-Message-ID-Hash: XBS6T7SILDJ3PCYZHDEGNTLY3V4CPQK5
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XBS6T7SILDJ3PCYZHDEGNTLY3V4CPQK5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Bard Liao <yung-chuan.liao@linux.intel.com>

[ Upstream commit d25ac9e30cab579c1c99b8f541e092b40ee53012 ]

Add rt712 on link 0 configuration on ARL platform. Export all supported
endpoints and the endpoint will be skipped if it is not listed in the
SDCA DisCo table.

Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Tested-by: Patrick Daether <daether@pd-digital.de>
Reviewed-by: Péter Ujfalusi <peter.ujfalusi@linux.intel.com>
Link: https://patch.msgid.link/20261002011532.3468261-2-yung-chuan.liao@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: ASoC: soc-acpi-intel-arl-match: add rt712 on link 0 config
(upstream d25ac9e30cab5)

The local tree is **v7.3.6**. The commit adds one SoundWire machine-
match entry so that Arrow Lake laptops with only an RT712 codec on
SoundWire link 0 get a working sound card. Today in v7.3.6 those
machines match nothing, and the fallback that would cover them is
disabled on Arrow Lake (ARL). It is a 16-line, data-only change, in the
same category as a device-ID or quirk addition, and it applies cleanly.

### Phase 1: Commit message
- **1.1** Record: subsystem `ASoC: soc-acpi-intel-arl-match`; verb
  "add"; it adds an RT712-on-link-0 match configuration for ARL.
- **1.2** Record: tags are SoB Bard Liao (Intel SOF/SoundWire
  developer), **Tested-by: Patrick Daether** (a tester outside Intel),
  Reviewed-by: Péter Ujfalusi (Intel SOF), Link to the patch.msgid, and
  SoB Mark Brown (ASoC maintainer). There is no Fixes:, Reported-by: or
  Cc: stable, which is expected for this review.
- **1.3** Record: the body says to "export all supported endpoints; an
  endpoint is skipped if it is not listed in the SDCA DisCo table". It
  describes no symptom. The user-visible effect only shows up in the
  code (Phase 5): without the entry, these machines get no SoundWire
  audio card.
- **1.4** Record: this is hardware enablement for an existing driver and
  codec, not a disguised bug fix. Functionally it behaves like a device-
  ID or quirk entry.

### Phase 2: Diff
- **2.1** Record: one file, +16/−0. It adds a static `arl_rt712_l0[]`
  link table and one `snd_soc_acpi_intel_arl_sdw_machines[]` entry,
  placed after `arl_cs42l43_l2_cs35l56_l3` and before `arl_cs42l43_l0`.
  Classification: surgical, data only.
- **2.2** Record: before the patch, an ARL machine with RT712 on link 0
  and no RT1320 on link 3 matched no entry. After it, the machine
  matches the new entry: `drv_name` "sof_sdw", topology `sof-arl-
  dummy.tplg`, with function topologies via `sof_sdw_get_tplg_files`.
- **2.3** Record: category (h), a hardware-enablement match-table entry.
  It reuses the existing `rt712_0_agg_adr`, which has three endpoints
  (jack, amp, DMIC).
- **2.4** Record: the change is obviously correct and is an exact copy
  of the pattern already used in this table.
  - The only regression path would be a board that matches a *later*
    entry today and also has RT712 on link 0. I checked:
    - `arl_cs42l43_l0`, `arl_rvp` and `arl_sdca_rvp` all need a
      different codec on link 0.
    - `arl_cs42l43_l2` and es9356-on-link-1 would mean a second headset
      codec, which is implausible.
  - The RT712-VB + RT1320 entry comes earlier, so it still wins. An
    RT712-VA + RT1320 board, which matches nothing today, would now get
    a partial card (no amps) instead of no card.

### Phase 3: Git history
- **3.1** Record: `rt712_0_agg_adr` and `arl_rt712_l0_rt1320_l3` came
  from 242200c297030, and the context entries from 3f17f5a1e2b2b. Both
  are in v7.3. The file blob at HEAD is 1033f2d45c8ab, which is exactly
  the patch's pre-image.
- **3.2** Record: there is no Fixes: tag, so there is no target to
  follow.
- **3.3** Record: upstream order is 3f17f5a1e2b2b → 32f9c551a91a3
  (SN624x entries) → **d25ac9e30cab5** → 51dc835b59cac (RT713 + dual
  RT1320, patch 2/2). The commit needs neither 32f9c551a91a3 nor 2/2;
  the upstream patch passes `git apply --check` on HEAD.
- **3.4** Record: Bard Liao is a regular Intel author of these match
  tables (242200c297030 and 3f17f5a1e2b2b are both his).
- **3.5** Record: everything it relies on is in this tree:
  - `sof_sdw_get_tplg_files` (`sound/soc/intel/common/sof-function-
    topology-lib.c:31`).
  - The "dummy" no-fallback logic (`sound/soc/sof/topology.c:2525-2560`,
    `sound/soc/sof/fw-file-profile.c:72`).
  - SDCA endpoint skipping, `is_sdca_endpoint_present`
    (`sound/soc/sdw_utils/soc_sdw_utils.c:1975`, `:2137`).
  - The rt712 codec_info entry (`soc_sdw_utils.c:324`).

### Phase 4: Mailing list
- **4.1** Record: `b4 dig -a` finds a single revision, v1 `[PATCH 1/2]`,
  dated 2026-10-02. The cover letter is "add rt712 and rt713 + dual
  rt1320 configurations". Mark Brown's thank-you note (2026-10-26) says
  it was applied to broonie/sound **for-7.4**. There was no review
  discussion, no NAK and no stable nomination.
- **4.2** Record: the thread went to linux-sound. It was reviewed by
  Ujfalusi and applied by the ASoC maintainer.
- **4.3** Record: lei finds no mail from the tester and no separate bug
  report.
- **4.4** Record: patch 2/2 (RT713 + dual RT1320) is an independent
  configuration and is not needed.
- **4.5** Record: no stable discussion found. The lei subject search
  returned only unrelated noise.

### Phase 5: Code semantics
- **5.1** Record: no functions are modified; the change is data consumed
  by `hda_sdw_machine_select()`.
- **5.2–5.4** Record: call path:
  - `hda_sdw_machine_select()` (`sound/soc/sof/intel/hda.c:1310`) walks
    `alt_machines` = `snd_soc_acpi_intel_arl_sdw_machines` (`pci-
    mtl.c:64`, `:94`). It matches when the entry's link_mask is a subset
    of the hardware's and all listed peripherals are present.
  - When nothing matches, it falls back to a generated default SDW
    machine, but only for `hw_ip_version >= SOF_INTEL_ACE_2_0`
    (`hda.c:1398`).
  - ARL uses ACE 1.0 (`mtl.c:808`, `:837`), so with no entry it returns
    NULL and there is no SoundWire card: no speaker, headset or
    microphone audio. The path runs at boot and probe for any ARL laptop
    with this codec layout.
- **5.5** Record: the same "rt712 alone on link 0 with dummy/function
  topology" pattern exists for other platforms, and `hda.c:1438-1442`
  uses the same "dummy" approach.

### Phase 6: Local tree
- **6.1** Record: the file, `rt712_0_agg_adr` and the ARL SDW table are
  all present. The missing support has existed since the ARL table was
  added.
- **6.2** Record: applies cleanly (verified with `git apply --check`).
- **6.3** Record: there is no other RT712-only entry for ARL in this
  tree.

### Phase 7: Subsystem
- **7.1** Record: ASoC Intel SOF, laptop audio, PERIPHERAL to IMPORTANT
  (consumer Arrow Lake laptops).
- **7.2** Record: active subsystem. Match-table additions like this
  routinely go to stable.

### Phase 8: Impact and risk
- **8.1** Record: only ARL laptops whose ACPI reports RT712 on link 0
  and nothing that an earlier entry matches.
- **8.2** Record: triggered at every boot on such hardware.
- **8.3** Record: without the patch the internal sound card is missing.
  That is a hardware-enablement problem, MEDIUM severity.
- **8.4** Record: benefit is moderate (audio works on affected laptops,
  confirmed by a tester). Risk is very low: 16 lines of data, it only
  matches configurations that match nothing today, and if the function
  topologies are absent the result is an error message and no card,
  which is the same as now.

### Phase 9: Synthesis
- **For:** quirk/ID-style enablement for an existing driver and codec;
  Tested-by from real hardware; maintainer-reviewed; pure data; clean
  apply; all infrastructure present; ARL has no fallback machine, so
  affected users have no audio today.
- **Against:** it is not a crash or corruption fix; it went in through
  for-7.4 rather than fixes; no explicit bug report was found.
- **Unresolved:** I could not confirm which specific laptop model the
  tester has.

Stable-rules checklist:

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (Tested-by, data only) |
| 2 | Fixes a real problem for users | PASS (no audio on affected ARL
hardware) |
| 3 | Important issue | PASS through the hardware-enablement/quirk
exception |
| 4 | Small and contained | PASS (+16 lines, one file) |
| 5 | No new features or APIs | PASS (match entry only) |
| 6 | Applies to the local tree | PASS |

Exception category: hardware match-table entry, equivalent to a device
ID or quirk for an existing driver.

### Verification
- [Phase 1] Read the upstream commit d25ac9e30cab5 in origin/master:
  same tags as the candidate.
- [Phase 2] Diff is +16/−0 in one file, data only.
- [Phase 3] `git describe HEAD`: v7.3.6. HEAD blob 1033f2d45c8ab equals
  the patch pre-image. 3f17f5a1e2b2b is in v7.3. `git apply --check` of
  d25ac9e30cab5 succeeds. Mainline containment is v7.4-rc1. No commits
  upstream reference d25ac9e30cab.
- [Phase 4] `b4 dig -a`: single v1, patch 1/2. Saved the thread mbox:
  cover letter plus Mark Brown's "Applied to for-7.4"; no objections.
  `lei` search for the tester: no results.
- [Phase 5] `hda.c:1347-1376`: subset match. `hda.c:1397-1399`: the
  default machine needs ACE ≥ 2.0. `mtl.c:808`/`837`: ARL is ACE_1_0.
  `topology.c:2525-2560`: dummy/no-fallback handling exists.
  `soc_sdw_utils.c:2137`: SDCA endpoint skip exists.
  `soc_sdw_utils.c:324`: rt712 codec_info exists.
- [Phase 6] Listed every ARL SDW machine entry and checked the ordering
  and possible collisions for the new entry.
- UNVERIFIED: the specific affected laptop model and whether linux-
  firmware/sof-firmware already ship the RT712 function topologies.
  Without them the outcome is an error message and no card, the same as
  today.

**YES**

 .../soc/intel/common/soc-acpi-intel-arl-match.c  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/soc/intel/common/soc-acpi-intel-arl-match.c b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
index 1033f2d45c8ab..5a088005b2219 100644
--- a/sound/soc/intel/common/soc-acpi-intel-arl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-arl-match.c
@@ -482,6 +482,15 @@ static const struct snd_soc_acpi_link_adr arl_rt712_l0_rt1320_l3[] = {
 	{}
 };
 
+static const struct snd_soc_acpi_link_adr arl_rt712_l0[] = {
+	{
+		.mask = BIT(0),
+		.num_adr = ARRAY_SIZE(rt712_0_agg_adr),
+		.adr_d = rt712_0_agg_adr,
+	},
+	{}
+};
+
 static const struct snd_soc_acpi_codecs arl_essx_83x6 = {
 	.num_codecs = 3,
 	.codecs = { "ESSX8316", "ESSX8326", "ESSX8336"},
@@ -589,6 +598,13 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_arl_sdw_machines[] = {
 		.sof_tplg_filename = "sof-arl-cs42l43-l2-cs35l56-l3.tplg",
 		.get_function_tplg_files = sof_sdw_get_tplg_files,
 	},
+	{
+		.link_mask = BIT(0),
+		.links = arl_rt712_l0,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-arl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
 	{
 		.link_mask = BIT(0),
 		.links = arl_cs42l43_l0,
-- 
2.53.0

