Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6C860894D4
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Gc3/sqPA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrZDVncs
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B36D5602CA;
	Mon, 21 Dec 2026 18:18:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B36D5602CA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873502;
	bh=yVjwl06a9Zq+Qk51QFTRK/KmZJNNyCFciZxKiIuXbjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Gc3/sqPADwWUOH7tvhBNyxBvdIa2hfgADpO3yWqBH+lUIPDQ69d9mRn57Lxqz/sb/
	 3YEKxvOW+HisYEuR5lG4kcZDoESknGPsKj+pVPVUA3YwRH7Kmob6NmF4QYAmta+frP
	 Sm8hMfSD7VSLamjxDYr84xbZkYUlpzJO4sbx3KA8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5D58CF806EF; Mon, 21 Dec 2026 18:17:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 14575F806E9;
	Mon, 21 Dec 2026 18:17:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F10D5F8064F; Mon, 21 Dec 2026 18:16:59 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873416;
	b=b7mTdvULQUPrvJQ+IJD+mQ/8L9Dbf1/CosQJp7ZslH6KnmHl1xPwEqXQrpiicpLST22V
	 bMg2qv0ySN1UiRcXbQt7gz4BI9yxzetQogZOUy8EwoHbDz5MwP7vUy29eSk7nwfTc8Qzf
	 1ONbdIb/IIBVwvSzs5aBVDF2eb3ToJB1qLvg1j5OnfZlYMG9HV6Ycz9Pc96jA2cCkRhzY
	 DCkR3PjoVrePJrLkpuqgVUlOBmiJUvNEqAJKHngOsRziTX0phHc4VDgXWNZ0IqiLY8BzN
	 ehQk0X8y7nq7JzMmuR6K9DuIJU0s1bCn6VAypr9YqwIzFmzjq5dwvX2hf1F5g4nli5Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873416;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=yVjwl06a9Zq+Qk51QFTRK/KmZJNNyCFciZxKiIuXbjY=;
	b=pDbQ3OzIruu/Wko9J9l37wF+Fx5+n6GJXipH4mDyrJSMx3IIpJRIk8fDORzc0k/VlIfT
	 5G7zW4ALauvB6tCP2mxgRNOBiGcFURHhH0A1IND7SBUPLmlGyWhJl0Hlr9ixrL6z5BeoM
	 bYELNFLTkYJed/OA+ZQ9J055+BpbTXX/OCBMxYYRcpwzVTHOYL+DE4Ipgah/aSON0kLLU
	 V54jJMdOUNprRgpwHvdzoqmATm9gmAJn6taKiRLEe3nxzvQHAxfN/6GUy60fWOreziMMe
	 1Vaq+5K3iVj3SFn4ELoCALoW35ZMn7aHtNIelckrCvvNWH5UO/RmSIZjuGxF02cz4zg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RrZDVncs;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A52FFF806C7
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:16:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A52FFF806C7
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RrZDVncs
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E4FE640DF4;
	Mon, 21 Dec 2026 17:16:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FAE71F008B4;
	Mon, 21 Dec 2026 17:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873412;
	bh=MEfduFthg6Cnq3tWIVeJAPj4kK5XJ0v6QB6GO0iLiCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RrZDVncs2W2O92FsBmzltYUws45Z+OAoA+ftpA1rxeuOi6wNUyzqh1KpGMgxu1oF6
	 5VgcCnDbKHYHAhjbWozkUdGBDkqJeC+FscUBD72nPuNavSexbEFif0m9hknMfb15TK
	 PYi1sd/+0ZfoVAtODIYHUkYZnj2s74OXXiajdgr6Uvjc47Nzl0aXXBZD2WL/ZVZn2z
	 AKSLIBXaksNiaxGD8EOs5aHduS28GBkgC0Q4u2hfZMaXW5D4Odq2kZ71YXZAHsvlzX
	 xXQMrTxV+uhlS6/ddX+Qkegz4h/O+W5debDk0Dwrp7qlQek5LpLojhwps9tjOn52wQ
	 36EDAoZtF7Wqw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Baojun Xu <baojun.xu@ti.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: amd: acp: Add support for more
 projects on ACP7.0
Date: Mon, 21 Dec 2026 11:50:30 -0500
Message-ID: <20261221171316.1184659-115-sashal@kernel.org>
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
Message-ID-Hash: WLRDXZDAV5D2FGPQYWBYD55ONXKHW3SH
X-Message-ID-Hash: WLRDXZDAV5D2FGPQYWBYD55ONXKHW3SH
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WLRDXZDAV5D2FGPQYWBYD55ONXKHW3SH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Baojun Xu <baojun.xu@ti.com>

[ Upstream commit a08578200344eb4b700d273b3b316f44bb8fcde1 ]

Add ACPI match table entries to support additional projects using the
TAS2783 codec on the ACP7.0 platform.

Signed-off-by: Baojun Xu <baojun.xu@ti.com>
Link: https://patch.msgid.link/20261103131755.1558-1-baojun.xu@ti.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a08578200344` to the checked-out **Linux v7.3.6** tree
(`1a0388846138`). It adds five HP board IDs to an existing audio-driver
quirk. The tree already has the SoundWire machine tables and TAS2783
codec driver, the patch applies cleanly, and the patched source
compiles. Before-and-after tests confirmed the intended driver-selection
change for all five IDs. End-to-end playback on those five models
remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: amd: acp`. Action `Add`. The claimed
  intent is to support additional ACP7.0 systems using TAS2783 speaker
  amplifiers.
- **1.2 Record:** The complete trailers are `Signed-off-by: Baojun Xu
  <baojun.xu@ti.com>`, `Link:
  https://patch.msgid.link/20261103131755.1558-1-baojun.xu@ti.com`, and
  `Signed-off-by: Mark Brown <broonie@kernel.org>`. There are no
  reporter, tester, reviewer, fixes, or stable trailers. [Original submi
  ssion](https://patch.msgid.link/20261103131755.1558-1-
  baojun.xu@ti.com)
- **1.3 Record:** The body identifies the codec and platform. It gives
  no kernel version, board-specific BIOS flag, playback symptom,
  reproduction procedure, or test result. Its description of “ACPI match
  table entries” is imprecise. The diff adds DMI entries that override
  an ACPI-derived decision.
- **1.4 Record:** This is a hardware workaround under an enablement
  subject. A matching board bypasses a firmware flag that can prevent
  the SoundWire-capable PCI driver from probing.

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, **35 additions and zero
  deletions**. Only `acp70_acpi_flag_override_table[]` changes. No
  function body changes. [Local override table](/home/sasha/linux-
  cve/sound/soc/amd/acp-config.c:26)
- **2.2 Record:** On ACP revision `0x70` or later, the five boards
  previously fell through to `snd_amd_acp_acpi_find_config()`. After the
  patch, HP board vendor plus one of the following board names returns
  configuration flag `0` before the ACPI lookup. This is a probe-time
  decision. [Local selector](/home/sasha/linux-cve/sound/soc/amd/acp-
  config.c:263)

  | HP project | DMI board name |
  |---|---|
  | Cashmere-A | `8EF5` |
  | Sundae | `8F6D` |
  | SundaeWhip UMA | `8FA4` |
  | SundaeWhip DSC | `8FA5` |
  | Kata-A | `9056` |

- **2.3 Record:** The mechanism is driver selection. The ACPI helper
  reads `acp-audio-config-flag` and defaults to
  `FLAG_AMD_LEGACY_ONLY_DMIC` when the property cannot be read.
  `snd_acp63_probe()` returns `-ENODEV` for a nonzero flag. Returning
  zero lets that driver proceed to its hardware checks and SoundWire
  discovery. [ACPI lookup](/home/sasha/linux-cve/sound/soc/amd/acp-
  config.c:263) · [PCI probe](/home/sasha/linux-
  cve/sound/soc/amd/ps/pci-ps.c:574)
- **2.4 Record:** The entries follow the adjacent HP quirks and
  introduce no callback, allocation, locking, or API. Regression risk is
  low. Both vendor and board name must match, but `DMI_MATCH` uses
  substring comparison, so the strings do not guarantee exact model
  identity. [DMI matcher](/home/sasha/linux-
  cve/drivers/firmware/dmi_scan.c:847)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the ACPI flag path to `8527ecc6cf25`,
  first released in v6.8, and the DMI override to `d0426510a9e1`, first
  released in v7.0. Both are ancestors of local `HEAD`. The evidence
  identifies when the mechanism appeared. It does not date the first
  affected HP firmware.
- **3.2 Record:** No `Fixes:` target exists to follow. The identifiable
  omission in this checkout is the five board matches.
- **3.3 Record:** The same table already covers HP boards `8EA1` and
  `8EA2` through `8393e0bf593b` and `4d6642d64cd0`. The latter records a
  controlled hardware comparison on `8EA2`: without the override there
  was no internal speaker PCM, and with it the TAS2783 amplifiers
  enumerated and the playback PCM appeared. This verifies the mechanism
  on a related HP model. [HP hardware test](https://patch.msgid.link/202
  60825224640.13662-1-hskmahde@gmail.com)
- **3.4 Record:** Baojun Xu is a listed TI audio maintainer and authored
  `dedf4ccbcbd2`, which added ACP7.x SoundWire machine data for TAS2783.
  Vijendar Mukunda is the listed AMD ASoC maintainer. [TI
  maintainers](/home/sasha/linux-cve/MAINTAINERS:26997) · [AMD
  maintainers](/home/sasha/linux-cve/MAINTAINERS:1047)
- **3.5 Record:** The override, Baojun’s machine data, and
  `28114992dd2f`, which added another TAS2783 machine configuration and
  codec selection, are all in local `HEAD`. The entire ACP70 SoundWire
  machine-table file is byte-identical here and in the candidate’s
  upstream parent. I found no missing kernel prerequisite for this
  patch. [Local machine table](/home/sasha/linux-
  cve/sound/soc/amd/acp/amd-acp70-acpi-match.c:795)

### Phase 4 — Mailing-list and hardware evidence

- **4.1 Record:** `b4 dig` matched v2 by patch ID and found two
  revisions. V1 proposed 296 additions and one deletion across two
  files. Automated review questioned link IDs, ASUS matching, and
  machine-table ordering. Andy Shevchenko flagged a stray blank-line
  removal. V2 dropped all topology edits and ASUS entries. Its automated
  review flagged the inaccurate commit description. Mark Brown applied
  v2 upstream. I found no v2 NAK or reviewer request for stable in the
  retrieved thread. [V1 discussion](https://lore.kernel.org/all/20261103
  034415.1495-1-baojun.xu@ti.com/T/) · [V2 discussion](https://lore.kern
  el.org/all/20261103131755.1558-1-baojun.xu@ti.com/T/)
- **4.2 Record:** `b4 dig -w` showed Mark Brown, Takashi Iwai, Andy
  Shevchenko, AMD, HP and TI recipients, and the `linux-sound`, `alsa-
  devel`, and `linux-kernel` lists. Brown’s reply confirms maintainer
  acceptance. The retrieved thread contains no independent hardware-test
  acknowledgment. [Maintainer reply](https://lore.kernel.org/all/1793727
  13592.2270148.14622565162095930987.b4-ty@b4/)
- **4.3 Record:** The commit link leads to the patch submission.
  Searches found no independent failure report for these five boards.
  The `linux-firmware` manifest does corroborate TAS2783 firmware under
  four IDs, with link 0 and amplifier IDs `9`, `A`, `C`, and `D`
  matching the local topology. I found no `9056` entry. The driver
  constructs firmware names from the **PCI subsystem device ID**, so the
  missing DMI-numbered filename alone does not establish a Kata-A
  firmware failure. [Firmware manifest
  examined](https://gitlab.com/kernel-firmware/linux-
  firmware/-/blob/3c804b10fbda6f0f103cc9007cd7c6a6e5be4c0e/WHENCE) ·
  [Firmware-name construction](/home/sasha/linux-
  cve/sound/soc/codecs/tas2783-sdw.c:1190)
- **4.4 Record:** The maintainer identified v2 as `[1/1]`. The revision
  and author searches found no later submission or companion kernel
  patch for these five entries. [V2 thread](https://lore.kernel.org/all/
  20261103131755.1558-1-baojun.xu@ti.com/T/)
- **4.5 Record:** Stable-list searches by exact subject and by board IDs
  plus TAS2783/ACP7.0 returned no candidate-specific discussion. A
  broader search found the related HP OmniBook quirk. I found no stated
  stable objection.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** No functions are added or modified.
  `snd_amd_acp_find_config()` is the sole reader of the changed table.
- **5.2 Record:** The selector has 12 direct callers, all PCI probe
  functions. Six are in AMD’s ACP, ACP7x, PS, Renoir, Vangogh, and YC
  drivers. Six are in the SOF drivers for ACP63, ACP70, ACP7x, Renoir,
  Rembrandt, and Vangogh. For this case, the PS probe accepts zero, the
  generic ACP probe requires a legacy flag, and the ACP70 SOF probe
  requires a SOF flag. [PS probe](/home/sasha/linux-
  cve/sound/soc/amd/ps/pci-ps.c:585) · [Generic ACP
  probe](/home/sasha/linux-cve/sound/soc/amd/acp/acp-pci.c:113) · [ACP70
  SOF probe](/home/sasha/linux-cve/sound/soc/sof/amd/pci-acp70.c:86)
- **5.3 Record:** `dmi_check_system()` evaluates the table. On a miss,
  `snd_amd_acp_acpi_find_config()` calls `acpi_dev_get_property()`.
  After a successful probe, `acp63_sdw_machine_select()` checks
  discovered peripherals against the existing machine descriptions.
  [Machine selection](/home/sasha/linux-cve/sound/soc/amd/ps/pci-
  ps.c:309)
- **5.4 Record:** PCI probe → configuration check → SoundWire discovery
  → machine selection and registration → ALSA card registration.
  Hardware enumeration triggers the changed code. Users encounter the
  result through the available audio devices. [Discovery and
  registration](/home/sasha/linux-cve/sound/soc/amd/ps/pci-ps.c:647) ·
  [ALSA card registration](/home/sasha/linux-cve/sound/soc/amd/acp/acp-
  sdw-legacy-mach.c:573)
- **5.5 Record:** The neighboring `8EA1` and `8EA2` entries use the same
  HP vendor/board-name pairing and the same zero-return path. [Existing
  HP entries](/home/sasha/linux-cve/sound/soc/amd/acp-config.c:87)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned `v7.3.6`,
  consistent with the Makefile. All five IDs are absent from the local
  AMD ASoC code. The selector, SoundWire probe, machine table, and
  TAS2783 driver are present.
- **6.2 Record:** `git apply --check --verbose` accepted the upstream
  diff without adjustment. I applied it to a temporary copy of the local
  source and compiled `acp-config.o` successfully against the checkout’s
  prepared x86-64 kernel headers.
- **6.3 Record:** File history, board-name searches, and the before-
  patch selector test found no equivalent override. The candidate itself
  is not an ancestor of `HEAD`.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in scope. The change affects AMD ASoC
  platform-audio selection on matching machines. The local legacy
  SoundWire machine configuration selects the TAS2783 driver when its
  SDCA and EFI conditions are satisfied. [Machine
  Kconfig](/home/sasha/linux-cve/sound/soc/amd/acp/Kconfig:168)
- **7.2 Record:** The subsystem is active. The latest 20 local AMD ASoC
  changes include SoundWire fixes, board quirks, and TAS2783 Kconfig
  dependency corrections `68ad2892b7f0` and `febeaa22ec3d`.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of matching HP boards
  with the relevant ACP and SoundWire audio configuration.
- **8.2 Record:** The decision runs at PCI probe. A nonzero firmware
  flag, or an unreadable property that defaults to the legacy DMIC-only
  flag, makes the override consequential. A firmware flag already equal
  to zero yields the same selection result. Ordinary playback does not
  invoke the selector.
- **8.3 Record:** **MEDIUM severity** for hardware functionality. The
  verified failure mechanism can leave the internal speakers without a
  playback PCM. The related `8EA2` hardware test demonstrated that
  outcome. The exact pre-patch symptoms on the five candidate boards
  remain unverified.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** Restoring eligibility for SoundWire probing can restore a
  missing audio function. The main residual risks are an unintended DMI
  substring match and a board whose actual firmware or topology differs
  from the author’s description.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the narrow hardware quirk,
  existing local dependencies, clean application, successful
  compilation, before-and-after selector tests, and measured precedent
  on related HP hardware. Evidence limiting confidence is the absence of
  per-board BIOS readings and playback tests, especially for `9056`.
- **9.2 Record:** The six requested criteria are assessed below. The
  local rules explicitly admit hardware quirks and device ID additions.
  [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Compiled the patched source
  and tested the selector on all five IDs with simulated inputs.
  Hardware playback coverage remains unverified. |
  | Fixes a real user problem or adds a device ID | PASS | Adds five
  named board IDs to an existing driver-selection workaround. |
  | Important issue | PASS | A blocked SoundWire probe can remove
  internal speaker playback. Hardware quirks expressly qualify. |
  | Small and contained | PASS | One static table, 35 added lines, one
  file. |
  | No new feature or API | PASS | Reuses the existing driver, topology,
  and override behavior. |
  | Applies to this tree | PASS | Exact upstream diff passed the
  applicability check and the patched file compiled. |

- **9.3 Record:** The applicable exception is a **board-specific
  hardware quirk in an existing driver**.
- **9.4 Record:** The five entries are suitable for v7.3.6 as submitted.
  The recommendation rests on the verified driver-selection change and
  local hardware support. Successful playback on every listed board
  remains an open hardware-validation question.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Resolved the subject on `origin/master`. `git show` confirmed SHA,
author, committer, message, and all three trailers. |
| 2 | Compared the supplied blob IDs and upstream diff. Both showed the
same five entries and `+35/−0`. Read the local selector, DMI macros, and
matcher to verify revision gating, substring semantics, and fallback
behavior. |
| 3 | Ran line-limited `git blame`, path-limited file and author
histories, a selector-name history search, and `git merge-base --is-
ancestor` checks. Read the original selector, override, TAS2783 support,
and adjacent HP commits. Compared the machine-table blob IDs and checked
maintainer roles. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, and read both revision
mailboxes. Direct web access failed, and `b4` rejected combining `-w`
with `-m`. Separate calls recovered the recipients and full thread.
Repeated the archive searches through `lei` by subject, author, board
ID, and codec. Checked the TI firmware submissions and the pinned
firmware manifest. |
| 5 | Semcode was unavailable. `git grep` identified the sole table
reader and 12 probe callers. Read the relevant probe guards, SoundWire
discovery, peripheral matching, platform-device registration, and ALSA
card registration. |
| 6 | Checked the version tag, Makefile, target ancestry, local board
IDs, scoped history, and patch applicability. Built the patched
translation unit in a temporary directory. The tracked target file
remained unchanged. |
| 7 | Read AMD and TI maintainer entries, AMD and codec
Kconfig/Makefiles, and the latest 20 local AMD ASoC commits. |
| 8 | Compiled and ran the local DMI matcher and ACP selector with
simulated PCI, DMI, and ACPI inputs. **32 cases passed before and 32
after**. They covered all five IDs, nonzero and zero flags, an absent
property, mismatched vendors, an older revision, an existing quirk, and
an unrelated HP board. Compared the result with the published `8EA2`
hardware test. |
| 9 | Read the checkout’s stable rules and confirmed upstream ancestry.
**Unverified:** actual BIOS flag, installed firmware, runtime topology,
playback result, and affected-user count for each of the five boards. |

**YES**

 sound/soc/amd/acp-config.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index f190d3cdc81e3..b89e3e6172f2c 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -98,6 +98,41 @@ static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "8EA2"),
 		},
 	},
+	{
+		/* HP Cashmere-A */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8EF5"),
+		},
+	},
+	{
+		/* HP Sundae */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8F6D"),
+		},
+	},
+	{
+		/* HP SundaeWhip UMA */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8FA4"),
+		},
+	},
+	{
+		/* HP SundaeWhip DSC */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8FA5"),
+		},
+	},
+	{
+		/* HP Kata-A */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "9056"),
+		},
+	},
 	{
 		/* Dell 14S DS14265 */
 		.matches = {
-- 
2.53.0

