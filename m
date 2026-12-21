Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BABA606A33D
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=V1zZc6Zi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTswlWYO
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 59E05607E5;
	Mon, 21 Dec 2026 19:01:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 59E05607E5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876112;
	bh=RgDJ4F2cwJmWyiYORW68WRJZ5J0m2hFN3ceQL7gL+/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=V1zZc6ZiESlTNLPYr6pFxUPXOpFmAdJhQWCIYJIIYg5AXQE3YJRuoEUJf/JrLj1Yl
	 cVTqQP3HacTpxoyrfy8Nh8sb1ETlYLpUueQb7e30tBS2X97U008N/qvt0CoKQxY8fk
	 yjJ3FZndCQORUfEldu32GzKuSG3Y9laS0hlnXA00=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BBAA3F80CBE; Mon, 21 Dec 2026 18:47:36 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 46933F89C70;
	Mon, 21 Dec 2026 18:47:36 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8066BF80C7E; Mon, 21 Dec 2026 18:47:27 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875245;
	b=LfKrVxQ/dBTv80FLh/C9C1tLHZ2CivojxeQsMHSGi63KDYqD/Lh4h/hqki0dbgPbdRXc
	 aFUM1ade0xXvti1LeydZO5dp3ysn8HLKo8kkzIEWy5rQGnbxxem0EENROfP+VZZncP717
	 TkSLwHXxkxfa9sTLudkkzpX13D62KQUM56SPgmGftusZswE9cOtGGnkCgrVDkS/m33LNB
	 imRRvh/R+6zmU1hteR8ReBl3fkyL3lfsgVFk3B2eOdz1qNcsYTF6dz2/A0jMmxZSy5wSz
	 QT/INE+vPE/iNhHzAI04XnQv1UMvEUh0vI8JP7Q5a5pG7irfpnkGLM17iMpWXMRekDA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875245;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RgDJ4F2cwJmWyiYORW68WRJZ5J0m2hFN3ceQL7gL+/0=;
	b=gHV1uiGEv432RHM/Jeg5XlW2jdHfGujM6a8IF6jDo6lqyCQpQ5u42xoHS60yLCjlt6XS
	 A1+NDsa352oH7CvX+OtrSM8DY9BjeBeg3TOU5oXTw4FThDvUTLBle70E/G9dPDKU/t0k6
	 p2jT/FjUkYtMD4D7lhEEzqF7BsAhwjx1VTCZOREXmNfOU8/l0okvoY6cVlXGHcmtDE4X3
	 MUksOuMgtbro3mEWnd3KPzwJsC75W2Sv7v+7xo01WwJICpxmGj66BknMM6wFgaENxU2TF
	 gJpei8OFEmKDctkaGtk7ietMjREL4LY4P3TyZd8r/gRR9tF4fiDX+5Bj/2isd/DlnlA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KTswlWYO;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 6202FF8062D
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:47:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6202FF8062D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=KTswlWYO
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 308FD4591E;
	Mon, 21 Dec 2026 17:47:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27E01F000E8;
	Mon, 21 Dec 2026 17:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875243;
	bh=cYUoZE/43SfTtajmqQRWHkpeUpfZH7G2Jc0TfM6jO5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KTswlWYOh3D+3a/k8z4L9fXaV/NfVYR629z2tuDymHn/ESLOzZfZGzQP/qqPOdcO2
	 76FWn51LfJTS9NIyPTD9svM7LRzBwi3z8be6MpBTWd/r1kvhu0GanEAIz9BFbC6f3s
	 faWPsaWtFB1aiiEy77fyclAHYivIkyfWszpnR16Q+cMaban/6tUAKlj7JIde8GXv3w
	 677hz+2CcLbccWqn15MrOpbxudh9O3Ab/C/LigWhk3mL11w6Ud5rHPZF9KtXuI9twc
	 3F1uih5anh9Y6D3bQVq4Xhjqb2rMzJC+gy/OArSn6sGvcie3zZBMSoTEyIID+Gbazs
	 Zl2Cx7ExLH26A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Markus Paltian <paltian@gmx.de>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: amd: acp: Add Lenovo IdeaPad Slim 5 16AKP10
 to ACP70 override table
Date: Mon, 21 Dec 2026 12:07:11 -0500
Message-ID: <20261221171316.1184659-1116-sashal@kernel.org>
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
Message-ID-Hash: ABFCSKC4M4HOV5B5FCPE3WW5UJ62J55D
X-Message-ID-Hash: ABFCSKC4M4HOV5B5FCPE3WW5UJ62J55D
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ABFCSKC4M4HOV5B5FCPE3WW5UJ62J55D/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Markus Paltian <paltian@gmx.de>

[ Upstream commit 655e2421d693b8829da3ce79942be6f1275965c0 ]

The internal mic of the Lenovo IdeaPad Slim 5 16AKP10 (83HY) is wired to
the Conexant SN6140 HDA codec, but the BIOS still sets the ACP ACPI config
flag. Add 83HY to the override table, as for the Lenovo models 83W5, 83V9,
83HN and 83Q6.

Signed-off-by: Markus Paltian <paltian@gmx.de>
Link: https://patch.msgid.link/20261123213153.51026-1-paltian@gmx.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `655e2421d693` to the checked-out Linux v7.3.6 tree.** The
author tested the change on the Lenovo 83HY and confirmed that the
unusable ACP capture card disappeared and the internal SN6140 microphone
worked without blacklisting `snd_acp_pci`. The backport needs one
context adjustment: insert the seven upstream lines after `83HN`,
because this tree lacks the neighboring `83Q6` entry. I verified that
the adjusted patch applies and that the resulting source compiles.
[Author’s hardware
test](https://patch.msgid.link/20261123213153.51026-1-paltian@gmx.de) ·
[Verified v7.3.6 patch](/tmp/acp83hy.34Irpg9e/83HY-v7.3.6.patch)

### Phase 1 — Commit message

- **Record: 1.1** Subsystem `ASoC: amd: acp`. Action `Add`. The patch
  adds the IdeaPad Slim 5 16AKP10 to the existing ACP70 firmware-
  override table.
- **Record: 1.2** The complete trailer list is `Signed-off-by: Markus
  Paltian <paltian@gmx.de>`, `Link:
  https://patch.msgid.link/20261123213153.51026-1-paltian@gmx.de`, and
  `Signed-off-by: Mark Brown <broonie@kernel.org>`. There are no other
  trailers. The hardware test appears below the separator in the
  original email. [Original submission](https://patch.msgid.link/2026112
  3213153.51026-1-paltian@gmx.de)
- **Record: 1.3** The commit identifies a wiring mismatch. The BIOS sets
  the ACP audio configuration flag, while the internal mic connects to
  the Conexant SN6140 HDA codec. The commit names four Lenovo precedents
  and gives no affected kernel version. The submission supplies the
  user-visible symptom and test result. [Original submission](https://pa
  tch.msgid.link/20261123213153.51026-1-paltian@gmx.de)
- **Record: 1.4** This is a hardware fix under an “Add” subject. The new
  entry prevents the legacy ACP driver from exposing a capture device
  that cannot record this microphone.

### Phase 2 — Diff

- **Record: 2.1** One file, one hunk, seven insertions, zero deletions.
  The only changed object is `acp70_acpi_flag_override_table[]` in
  `sound/soc/amd/acp-config.c`. No function changes.
- **Record: 2.2** Before the patch, an 83HY reaches the ACP70 firmware-
  property lookup. With the entry, matching board vendor `LENOVO` and
  product name `83HY` makes `snd_amd_acp_find_config()` return zero
  before reading the property. This happens during normal PCI probe.
  [ACP configuration selector](/home/sasha/linux-cve/sound/soc/amd/acp-
  config.c:275)
- **Record: 2.3** The bug is incorrect driver selection caused by
  firmware describing the wrong microphone path. The legacy PCI probe
  accepts only `FLAG_AMD_LEGACY` or `FLAG_AMD_LEGACY_ONLY_DMIC`. A zero
  result makes it return `-ENODEV` before it initializes hardware or
  creates audio devices. [Legacy PCI probe](/home/sasha/linux-
  cve/sound/soc/amd/acp/acp-pci.c:106)
- **Record: 2.4** The fix reuses the existing override, preserves the
  table terminator, and changes no shared algorithm or API. Regression
  risk is low. `DMI_MATCH` uses substring matching, so the precise scope
  is systems satisfying **both** vendor and product substrings within
  the ACP70-or-later branch. [DMI matching
  implementation](/home/sasha/linux-cve/drivers/firmware/dmi_scan.c:847)

### Phase 3 — Git history

- **Record: 3.1** Blame and release-tag ancestry trace firmware flag
  selection to `8527ecc6cf25` in v6.8, the legacy probe’s support for
  the reported PCI revision `0x72` to `a3b0e80428c8` in v6.17, and the
  override table to `d0426510a9e1` in v7.0. All three are ancestors of
  local `HEAD`. These dates establish when the code existed. The first
  kernel on which this laptop exhibited the symptom is unverified.
- **Record: 3.2** There is no `Fixes:` target to follow. Inspection of
  the commits identified by blame confirms that the original selector
  reads the BIOS flag and the later DMI override can bypass it.
- **Record: 3.3** Local file history contains the same kind of
  workaround for `83W5` (`fc12cf16df9a`), `83V9` (`9ad4c2331d23`), and
  `83HN` (`5d35f9be9b54`). The upstream `83Q6` entry, `8f356232d0d5`,
  supplies patch context only.
- **Record: 3.4** A path-limited author search through the candidate
  found this commit as Markus Paltian’s only change under
  `sound/soc/amd/`. `MAINTAINERS` lists Vijendar Mukunda for AMD ASoC
  and Mark Brown as an ASoC maintainer. Brown committed the patch. [AMD
  ASoC maintainers](/home/sasha/linux-cve/MAINTAINERS:1048) · [ASoC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **Record: 3.5** The entry depends on the existing DMI table and its
  zero-return behavior. Both are present. No sibling laptop quirk needs
  to be imported.

### Phase 4 — Mailing lists and hardware evidence

- **Record: 4.1** `b4 dig` matched the submission by patch ID. It found
  one revision, v1. The two-message thread contains the patch and
  Brown’s application reply. It records no objection, requested change,
  or reviewer stable nomination. [Patch
  thread](https://lore.kernel.org/linux-
  sound/20261123213153.51026-1-paltian@gmx.de/T/)
- **Record: 4.2** Recipients included Mark Brown, Vijendar Mukunda,
  Venkata Prasad Potturu, Liam Girdwood, Jaroslav Kysela, Takashi Iwai,
  `linux-sound`, and `linux-kernel`. Brown’s reply confirms maintainer
  handling. The thread contains no independent `Reviewed-by` or `Tested-
  by`. [Patch thread](https://lore.kernel.org/linux-
  sound/20261123213153.51026-1-paltian@gmx.de/T/)
- **Record: 4.3** Paltian loaded the patched `snd-acp-config` on a
  physical 83HY running **7.2.12**. He reported that `snd_acp_pci`
  stopped binding, `acppdmmach` disappeared, and the SN6140 mic recorded
  successfully without a blacklist. Separately, Wolfgang Schanz reported
  silent recordings on an 83HY and identified ACP PCI revision `0x72`.
  Two forum participants also reported microphone failure on the named
  laptop. Only Paltian’s report verifies the result of applying this
  patch. [Hardware
  test](https://patch.msgid.link/20261123213153.51026-1-paltian@gmx.de)
  · [ALSA bug report](https://lore-kernel.gnuweeb.org/alsa-
  devel/ecd2f852-10f1-4e17-8e38-ac39bd8cf0c4@schanzis.de/T/) · [User
  reports](https://bbs.archlinux.org/viewtopic.php?id=309624)
- **Record: 4.4** `b4 dig -a`, the maintainer’s `[1/1]` reply, and the
  author/subject archive search identify a standalone submission. [Patch
  thread](https://lore.kernel.org/linux-
  sound/20261123213153.51026-1-paltian@gmx.de/T/)
- **Record: 4.5** Stable-list searches found discussion of the separate
  SN6140 pin quirk for this laptop. Searches for this ACP patch by
  subject, message ID, and capture-card terms returned no matching
  stable-specific discussion.

### Phase 5 — Code semantics

- **Record: 5.1** The patch modifies no function. The table’s sole
  consumer is `snd_amd_acp_find_config()`. [Table
  lookup](/home/sasha/linux-cve/sound/soc/amd/acp-config.c:289)
- **Record: 5.2** Source search found twelve callers of the selector,
  all PCI probes. Six are under AMD ASoC (`acp`, `acp7x`, `ps`,
  `renoir`, `vangogh`, `yc`) and six under AMD SOF (`acp63`, `acp70`,
  `acp7x`, `rmb`, `rn`, `vangogh`). The driver observed binding on the
  83HY uses `acp_pci_probe()`. [Legacy probe
  registration](/home/sasha/linux-cve/sound/soc/amd/acp/acp-pci.c:273) ·
  [Hardware report](https://lore-kernel.gnuweeb.org/alsa-
  devel/ecd2f852-10f1-4e17-8e38-ac39bd8cf0c4@schanzis.de/T/)
- **Record: 5.3** On ACP70 or later, the selector calls
  `dmi_check_system()`. A miss leads to
  `snd_amd_acp_acpi_find_config()`, which reads `acp-audio-config-flag`
  and defaults to `FLAG_AMD_LEGACY_ONLY_DMIC` when the property cannot
  be read. A match returns zero immediately. [Selector and firmware
  lookup](/home/sasha/linux-cve/sound/soc/amd/acp-config.c:263)
- **Record: 5.4** PCI enumeration invokes `acp_pci_probe()`. When the
  legacy DMIC flag is accepted and a PDM device is detected,
  `acp_machine_select()` can register `acp-pdm-mach`. The quirk makes
  the legacy probe exit before that point. Users encounter the failure
  when recording through ALSA. [Machine registration](/home/sasha/linux-
  cve/sound/soc/amd/acp/acp-legacy-common.c:468) · [Recorded
  symptoms](https://lore-kernel.gnuweeb.org/alsa-
  devel/ecd2f852-10f1-4e17-8e38-ac39bd8cf0c4@schanzis.de/T/)
- **Record: 5.5** The local `83HN` entry is a close precedent. Its
  commit describes an HDA-wired microphone and a nonfunctional ACP PDM
  capture device. It uses the same two DMI fields. [Local Lenovo
  entries](/home/sasha/linux-cve/sound/soc/amd/acp-config.c:47)

### Phase 6 — Applicability to this checkout

- **Record: 6.1** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The local tree contains the firmware selector, the
  relevant PCI revision, and the override table. Its table lacks `83HY`.
- **Record: 6.2** The upstream diff fails `git apply --check` because
  its leading context names `83Q6`. A three-way file merge also
  conflicts. Placing the identical seven-line entry after `83HN` passed
  `git apply --check`, applied to a scratch copy of the `HEAD` file, and
  produced the expected source byte for byte. The adapted `acp-config.o`
  compiled against the checkout’s prepared v7.3.6 headers. [Verified
  backport patch](/tmp/acp83hy.34Irpg9e/83HY-v7.3.6.patch)
- **Record: 6.3** Local commit `f7c4968ae3af` already configures SN6140
  pin `0x1a` for this laptop’s PCI subsystem ID `17aa:38b6`. That fix
  operates inside the HDA codec. The ACP probe still reads its own
  firmware flag and can register the unusable capture card. The two
  fixes address distinct parts of the observed problem. [HDA pin
  fix](/home/sasha/linux-cve/sound/hda/codecs/conexant.c:849) · [HDA
  subsystem match](/home/sasha/linux-
  cve/sound/hda/codecs/conexant.c:1155) · [ACP
  selection](/home/sasha/linux-cve/sound/soc/amd/acp-config.c:288)

### Phase 7 — Subsystem and maintainers

- **Record: 7.1** AMD ASoC platform audio. **PERIPHERAL** for this
  change because the behavioral effect is gated by PCI revision and
  laptop DMI fields.
- **Record: 7.2** The last 20 local commits under `sound/soc/amd/`
  include device quirks, DMA rollback fixes, and teardown fixes. Recent
  changes to `acp-config.c` include comparable ASUS and Dell overrides.

### Phase 8 — Impact and risk

- **Record: 8.1** The affected population is users of the matching
  Lenovo laptop with the relevant AMD audio drivers enabled. The
  checkout’s current build configuration disables `CONFIG_SND_SOC`. The
  source-tree decision covers configurations that enable it.
- **Record: 8.2** The trigger is ordinary PCI driver probing on affected
  hardware. A user with recording access can observe the failure during
  normal microphone use. The configuration decision requires no timing
  window or special userspace input.
- **Record: 8.3** **MEDIUM severity.** Users reported losing usable
  built-in microphone capture. The hardware test demonstrates a working
  microphone and removal of the dead capture card after the fix. [Bug
  report](https://lore-kernel.gnuweeb.org/alsa-
  devel/ecd2f852-10f1-4e17-8e38-ac39bd8cf0c4@schanzis.de/T/) · [Hardware
  test](https://patch.msgid.link/20261123213153.51026-1-paltian@gmx.de)
- **Record: 8.4** **High benefit for affected users, low regression
  risk.** The fix restores an everyday hardware function without
  requiring a module blacklist. The change is confined to one
  vendor/product entry, with the substring-match qualification noted in
  Phase 2.

### Phase 9 — Stable criteria and decision

- **Record: 9.1** Evidence for backporting includes a successful test on
  the exact model, independent failure reports, matching local probe
  logic, and an existing HDA pin fix that leaves ACP selection to this
  driver. The integration cost is a seven-line context adjustment.
  Runtime behavior on physical hardware under exactly v7.3.6 remains
  unverified.
- **Record: 9.2** The six requested criteria are assessed below. The
  local stable rules explicitly include hardware quirks. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Existing override semantics,
author’s exact-model hardware test, local object compilation |
| Fixes a real user bug | PASS | Silent microphone reports and a
verified working SN6140 capture path after patching |
| Important issue | PASS | Loss of built-in microphone capture qualifies
as a user-visible hardware quirk |
| Small and contained | PASS | One table entry, one file, seven added
lines |
| No new feature or API | PASS | Reuses existing DMI matching and probe
behavior |
| Applies to this tree | PASS | Context-adjusted patch applied
successfully to v7.3.6 source |

- **Record: 9.3** Exception category: **model-specific hardware quirk**.
- **Record: 9.4** The exact-model test and local driver behavior justify
  backporting the adjusted entry to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Compared the supplied message with `git show -s --format=fuller`
for `655e2421d693`. Verified author, committer, subject, body, and all
three trailers. |
| 2 | Inspected the parent source, full hunk, and `--numstat`. Confirmed
`+7/−0`, one table entry, and the unchanged selector. Read `DMI_MATCH`,
`dmi_matches()`, and `dmi_check_system()` to verify match scope. |
| 3 | Blamed the table, selector, and `case 0x72`. Inspected the
originating and sibling commits. Used `git merge-base --is-ancestor` for
release boundaries and local presence. Checked path-limited file,
function, and author histories and the applicable `MAINTAINERS` entries.
|
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both messages in the
resulting mbox, the ALSA report, and its linked forum thread. Direct web
fetches of some archive URLs failed, including an HTTP 403. The mbox,
archive mirrors, and list-filtered lore searches supplied the results
reported above. |
| 5 | Semcode was unavailable. Used `git grep` and source reads to
identify the sole table consumer and twelve probe callers. Checked the
legacy probe registration, accepted flags, revision switch, and PDM
machine registration. |
| 6 | Checked the Makefile and `git describe HEAD`, searched local sound
sources and path-limited history, and inspected the Conexant fix and its
ancestry. Tested the upstream hunk, three-way merge, and adjusted hunk.
Compiled the adapted object in scratch space and confirmed it contains
`83HY`. |
| 7 | Read the AMD and ASoC maintainer entries and the last 20 local AMD
ASoC commits to verify ownership and activity. |
| 8 | Cross-checked the reported PCI revision, ALSA capture devices,
hardware test outcome, Kconfig, Makefiles, and local `.config` against
the probe logic. Severity and risk are assessments based on those
observations. |
| 9 | Checked the candidate’s mainline ancestry and compared the
verified scope, hardware result, and applicability with the checkout’s
stable rules. **Unverified:** a physical v7.3.6 runtime test, the first
affected laptop kernel, and the total affected population. |

**YES**

 sound/soc/amd/acp-config.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index 841c94824efdf..a5be11e1b1b8f 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -72,6 +72,13 @@ static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "83Q6"),
 		},
 	},
+	{
+		/* Lenovo IdeaPad Slim 5 16AKP10 (Krackan Point, ACP 7.0) */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83HY"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC"),
-- 
2.53.0

