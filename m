Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A21606BA72
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ojqg+v8M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcJ80PdN
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DD713601F3;
	Mon, 21 Dec 2026 18:18:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DD713601F3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873536;
	bh=wdcxUVcuze3tXJPLSBLQKcco8OD1KGn3VGgO9tSX7RY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ojqg+v8MFy18CoTsmVryXvY9aXPy8nascCqRwJs6w7dHSaB6E1J9a/SQp44xCRmtz
	 GinVnCKGvePgXgYVeK41WY4JDUpMfHeTJupXUKuS4OCAhxoPHMIXU7zM7/bm967mdX
	 wfytiFDmg/2DavYoXjJMlPiiPlSrs8hVgs6L3dY0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C4F9AF80694; Mon, 21 Dec 2026 18:17:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 48E96F80730;
	Mon, 21 Dec 2026 18:17:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2FF17F805E3; Mon, 21 Dec 2026 18:17:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873444;
	b=Xm0T+p9Rr+4A4rQiQN+VR838Sr1BgAvz2AnSJTYZFME0vz8Gc1yAiaX71JaAEx9zQLmX
	 PeWdO9/sU9XDZhM99Iic3RPIOrG/tm+rvv9hRlr+CXoRN6EnrU6E4vpVssTYhapyHen9Q
	 SI6BJoZadfC+zuW20mDf2rAHYQpnwWSLx/HtaOdXlk66LIUcUB7W+rzeJROkzmju7VCq3
	 uyCXujeE32Scw6Oao4slfEaFsSNllK0Z8fBJrXTbNE2dLB+JU0fc7tGjWr6xpMRpfYTDf
	 sowT/Q5WfBjSMW+6nK9e717ZMk9pz0Kakt5azwPdE/ucBqR97nEsINvQwZb4eHid6rw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873444;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=wdcxUVcuze3tXJPLSBLQKcco8OD1KGn3VGgO9tSX7RY=;
	b=CKZ6Q77NNZUztMfyXrVa7xtRziP50vqhKNdg/+dsH6GmHviFr2BOpmeG6J7oVgOAYHwR
	 1gUc4G0LdmubPkhgV29awHJH4dAPQNYB+bkBWTB8bvGtRCN4lbsxIM3S9ONZNHbuXtjRs
	 ee2+G+VxzKMqICb+wxMfb1egtZe9+X9RwXov8gsTLVabeLuofCO4t6kSPg5wLEAs1Z6Mv
	 a9aKbp71OvIsuYv4O5gDpl66gLHT5qRnQ1nMU/VO7l+tHjj7u+rstEv07x75Uf+sLOKpP
	 p8h7G/gp0bBl1Ye3gthe4io4f3RtCSInjnxuAABEeb3a6B5Z7IFFuSL05RDiEF8vRgw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IcJ80PdN;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 49C05F8049C
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:17:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 49C05F8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IcJ80PdN
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D66B438DF;
	Mon, 21 Dec 2026 17:17:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B751F000DB;
	Mon, 21 Dec 2026 17:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873442;
	bh=GKrKRlemyGtb4Q/kxDH0UnHLi4tEOboQSA8LrYOhrC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IcJ80PdNEu2A0fSvoTcRNzapi2s9ucf2mVQ/5rwBY6DmcVJYooiuO9+JksRpe/ak+
	 dA5TW24lh5pMG6IPDIAlxwHEi/jM3GUCzAPKWOMXo2M/RkvInD+4Bd1WKlnPQKT3hh
	 VoczmNH8y1IgTkafpwxo++VrU5aWQGNbB4CSedVjJn4m45PePKljRISiGNaugsbjjg
	 w6QVq/vTGHB16URSLDul+5CaHAR1UGtU7WfmEM4K+PyoA3iDEpRQ4aIcQZcjhw81NI
	 L+QMceNkCcnBmGL0VqDD/wJ7DwPCx7JPMkdA/7mOnkz4We7B7JBO1CcIK7qNqIwD4p
	 x3Nk+IaJQ+Otw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Samuel Leyva <samuelslg03idk@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: amd: acp: Add DMI quirk for Huawei
 MateBook D 14 (NBM-WXX9)
Date: Mon, 21 Dec 2026 11:50:45 -0500
Message-ID: <20261221171316.1184659-130-sashal@kernel.org>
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
Message-ID-Hash: WTQAHNQFKT43E2WJYF26Y4DVT7UQ75OF
X-Message-ID-Hash: WTQAHNQFKT43E2WJYF26Y4DVT7UQ75OF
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WTQAHNQFKT43E2WJYF26Y4DVT7UQ75OF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Samuel Leyva <samuelslg03idk@gmail.com>

[ Upstream commit fd10c1c1d506fc2db2f4a680d97fb024c635d447 ]

The Huawei MateBook D 14 AMD (NBM-WXX9, Lucienne) uses an Everest
ES8336 codec connected to the ACP3x, like the already supported
BOM-WXX9. Without a DMI match the ACP falls back to the DMIC-only
driver, so the speakers and the headphone jack do not work.

Add the system to the ACP config table and to the acp3x-es83xx quirk
table, with the same quirks as BOM-WXX9 (internal DMIC and 48 MHz
MCLK).

Tested speakers and internal microphone; the headphone jack could not
be tested.

Signed-off-by: Samuel Leyva <samuelslg03idk@gmail.com>
Link: https://patch.msgid.link/20261107232225.3838-2-samuelslg03idk@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `fd10c1c1d506` to the checked-out Linux v7.3.6 tree.** This
Huawei MateBook falls back to a capture-only driver, leaving its built-
in speakers unusable. The patch adds the two exact DMI matches needed to
bind the existing ES8336 machine driver with the correct clock and
microphone settings. It applies cleanly, and both patched source files
compiled against this checkout. The author verified speakers and the
internal microphone on the affected laptop. [Original patch](https://lor
e.kernel.org/all/20261107232225.3838-2-samuelslg03idk@gmail.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: amd: acp`. Action `Add`. The stated
  intent is to select the correct audio driver and board configuration
  for the Huawei MateBook D 14 `NBM-WXX9`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Samuel Leyva
  <samuelslg03idk@gmail.com>`, `Link: https://patch.msgid.link/202611072
  32225.3838-2-samuelslg03idk@gmail.com`, and `Signed-off-by: Mark Brown
  <broonie@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers. The author
  records hardware testing in the body.
- **1.3 Record:** The author identifies an ES8336 codec attached to
  ACP3x and reports that the missing DMI match leaves speakers and the
  headphone jack unavailable. Speakers and the internal microphone
  worked with the fix. The author could not test the jack. The message
  gives no affected kernel version or crash trace. [Patch submission](ht
  tps://lore.kernel.org/all/20261107232225.3838-2-
  samuelslg03idk@gmail.com/)
- **1.4 Record:** The subject says “Add,” but the body identifies a
  concrete failure of an existing laptop audio function. Both additions
  supply board data to drivers already in the checkout.

### Phase 2 — Diff

- **2.1 Record:** `sound/soc/amd/acp-config.c` gains 14 lines in
  `config_table[]`. `sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c`
  gains 8 lines in `acp3x_es83xx_dmi_table[]`. Total **22 additions,
  zero deletions, zero function bodies changed**.
- **2.2 Record:** The first hunk makes ACP configuration lookup return
  `FLAG_AMD_LEGACY` for `ACP_PCI_DEV_ID` and the exact `HUAWEI` / `NBM-
  WXX9` / `M1010` tuple. Previously the lookup fell through to zero. The
  second lets the ES83xx machine probe recognize that tuple and load
  `ES83XX_ENABLE_DMIC | ES83XX_48_MHZ_MCLK`. An unrecognized machine
  reaching that probe gets `-ENODEV`. Both hunks affect normal device
  initialization. [ACP selector](/home/sasha/linux-
  cve/sound/soc/amd/acp-config.c:275) · [ES83xx
  probe](/home/sasha/linux-
  cve/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c:414)
- **2.3 Record:** This is a hardware-identification bug with two
  separate checks. Passing the PCI driver-selection check alone would
  still leave the machine driver unable to register the card. The second
  entry also supplies the 48 MHz codec clock and internal digital-
  microphone configuration.
- **2.4 Record:** I compared the patched rows against the neighboring
  `BOM-WXX9` rows. Each is byte-for-byte identical after substituting
  the product name, and every pre-existing row is preserved. The three
  exact DMI comparisons keep the regression surface narrow. [DMI
  matching implementation](/home/sasha/linux-
  cve/drivers/firmware/dmi_scan.c:864)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the existing `BOM-WXX9` entries in
  both files to `54fcd9dd44b2`, which introduced the ES8336 machine
  driver. Release-tag ancestry places its first mainline release at
  **v6.7** and confirms it is in local `HEAD`. That dates the driver and
  its original coverage gap. The evidence does not identify a later
  commit that broke previously working NBM audio.
- **3.2 Record:** The candidate has no `Fixes:` target to follow. I
  checked the driver-introduction commit directly.
- **3.3 Record:** `5513c5d0fb3d5` documents a prior Huawei fix where
  updating only the ACP table left machine-driver support incomplete.
  Local commits `032bb633e0c34` and `c1a39c228acee` likewise add the two
  entries for `HVY-WXX9/M1060`. The candidate includes both entries in
  one commit.
- **3.4 Record:** The path-limited author history shows Samuel Leyva
  contributed this quirk and its companion amplifier fix. Local
  `MAINTAINERS` lists Vijendar Mukunda for AMD ASoC and Mark Brown among
  the ASoC maintainers. Brown signed and committed the candidate. [AMD
  ASoC maintainers](/home/sasha/linux-cve/MAINTAINERS:1047) · [ASoC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** Both tables, both quirk bits, the legacy selector, and
  the ES8336 machine mapping exist locally. The companion `f392763d7335`
  follows the candidate and changes amplifier power sequencing. The DMI
  fix applies and compiles independently.

### Phase 4 — Mailing list and hardware reports

- **4.1 Record:** `b4 dig` matched the commit by patch ID to **v2 1/2**.
  It found v1 and v2, both posted November 7, 2026. The v2 cover letter
  says patch 1 was unchanged. Review feedback about headphone
  sequencing, braces, and a `Fixes:` tag concerned patch 2. Brown
  acknowledged taking the series upstream. I found no technical
  objection or stable nomination for patch 1 in the retrieved thread.
  [v2 cover letter](https://lore.kernel.org/all/20261107232225.3838-1-
  samuelslg03idk@gmail.com/) · [Maintainer reply](https://lore.kernel.or
  g/all/179424320916.3711751.4073109130655151045.b4-ty@b4/)
- **4.2 Record:** `b4 dig -w` identified Mark Brown, Vijendar Mukunda,
  Venkata Prasad Potturu, Liam Girdwood, Jaroslav Kysela, Takashi Iwai,
  `linux-sound`, and `linux-kernel` among the recipients. Brown’s reply
  and sign-off establish maintainer involvement. The commit carries no
  formal `Reviewed-by`.
- **4.3 Record:** There are **two firsthand hardware accounts**. Leyva
  tested speakers and the internal microphone using an out-of-tree DKMS
  build on `NBM-WXX9`. Independently, Andres Ballesteros Gallegos
  reported working speakers, headphones, and microphone with the same
  flags on an `NBM-WXX9` running Fedora 43. His earlier patch matched
  vendor and product only, so his headphone result corroborates the
  settings without verifying the jack on Leyva’s exact `M1010`
  configuration. Brown’s reply to the earlier patch addressed mail
  formatting and sign-off placement. [Earlier hardware report](https://l
  ore.kernel.org/all/CAOFJBMEqXqcwzUBNv0VJqw9eZ4vfbeXZBPJrKaUpyaL1-
  VVsXQ@mail.gmail.com/) · [Reply](https://lore.kernel.org/all/3a076c9f-
  14cd-467b-948b-c576c890cd7a@sirena.org.uk/)
- **4.4 Record:** Patch 2 addresses an audible pop when the speaker
  amplifier powers up. The cover letter explicitly identifies it as
  independent, consistent with its diff. The DMI candidate fixes driver
  binding on its own. [Companion patch](https://lore.kernel.org/all/2026
  1107232225.3838-3-samuelslg03idk@gmail.com/)
- **4.5 Record:** Stable-list searches for the model, commit ID, and
  MateBook/ES8336 terms returned no matching discussion. This result
  carries no weight in the technical decision.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** No functions change. The direct table readers are
  `snd_amd_acp_find_config()` and `acp3x_es83xx_probe()`.
- **5.2 Record:** On the relevant Renoir-family path, the ACP PCI probe,
  the Renoir DMIC PCI probe, and the SOF Renoir PCI probe consult the
  shared selector. With a zero result, the full legacy ACP probe
  declines the device and the DMIC driver can bind. With
  `FLAG_AMD_LEGACY`, the full ACP probe accepts it and the DMIC-only
  probe declines. The machine probe is called through `acp_ops_probe()`
  during platform-device initialization. [Full ACP
  probe](/home/sasha/linux-cve/sound/soc/amd/acp/acp-pci.c:106) · [DMIC
  probe](/home/sasha/linux-cve/sound/soc/amd/renoir/rn-pci-acp3x.c:205)
  · [SOF probe](/home/sasha/linux-cve/sound/soc/sof/amd/pci-rn.c:66)
- **5.3 Record:** The selector calls `dmi_check_system()`. Machine
  selection maps ACPI ID `ESSX8336` to `acp3x-es83xx`. Its probe calls
  `dmi_first_match()` and stores the quirk bits. Codec startup uses the
  clock bit to request **48 MHz** through `snd_soc_dai_set_sysclk()`.
  Microphone setup uses the DMIC bit to omit the analog internal-mic
  route. [ACPI mapping](/home/sasha/linux-cve/sound/soc/amd/acp/amd-
  acpi-mach.c:45) · [Clock selection](/home/sasha/linux-
  cve/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c:82) · [Microphone
  routing](/home/sasha/linux-
  cve/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c:258)
- **5.4 Record:** The chain is PCI probe → `acp_machine_select()` →
  `acp3x-es83xx` platform device → `acp_asoc_probe()` → ES83xx DMI probe
  → sound-card registration. Hardware enumeration triggers the failure.
  A user encounters it through ordinary audio playback, without needing
  to initiate a privileged operation. [Machine
  selection](/home/sasha/linux-cve/sound/soc/amd/acp/acp-legacy-
  common.c:467) · [Card registration path](/home/sasha/linux-
  cve/sound/soc/amd/acp/acp-legacy-mach.c:164)
- **5.5 Record:** `BOM-WXX9/M1010` supplies an existing example with
  both identical flags. The `HVY-WXX9` history independently confirms
  the need to update both tables.

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The Makefile independently reports `7.3.6`. The local
  sound tree contains the driver and sibling Huawei entries but has no
  `NBM-WXX9` entry. [Local Makefile](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** Both hunks passed `git apply --check`. I then applied
  the supplied-context diff to temporary copies from `HEAD` and verified
  that both new rows landed beside `BOM-WXX9`. Both patched translation
  units compiled as x86-64 kernel objects. **No backport adjustment is
  needed.**
- **6.3 Record:** A path-limited history search and direct inspection of
  both tables found no alternate NBM fix. Recent local changes to codec-
  device references leave the DMI requirement in place.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in reach. This is AMD ASoC board
  support, scoped by ACP device ID and specific laptop firmware
  identifiers. The affected function is the laptop’s built-in audio
  output.
- **7.2 Record:** The subsystem is active. The last 20 local AMD ASoC
  commits include November 2026 probe, codec-reference, PCM cleanup, and
  board-quirk changes. The Huawei table pattern itself dates to the
  original ES8336 driver.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is platform- and
  configuration-specific: Huawei `NBM-WXX9/M1010` systems using the AMD
  ACP3x/ES8336 audio stack. [Legacy driver build
  configuration](/home/sasha/linux-cve/sound/soc/amd/acp/Kconfig:128)
- **8.2 Record:** Normal device probe is sufficient. The missing static
  entry consistently selects the wrong audio path on the reported
  hardware. A timing race, error injection, or unusual workload is
  unnecessary.
- **8.3 Record:** **HIGH functional impact on this model.** The capture-
  only fallback cannot provide built-in speaker playback. The author
  verified speaker recovery. Headphone recovery on the exact candidate
  remains unverified.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** Three exact matches bound the change, and the patch reuses
  tested settings. One configuration caveat follows directly from the
  probe guards: a kernel shipping only the fallback DMIC driver can no
  longer bind that driver on the matched laptop. The full legacy audio
  stack must be available. The local `.config` disables ASoC, so the
  local build verifies the two objects only.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for inclusion is the verified coverage gap in
  this checkout, the two necessary and tightly scoped entries, firsthand
  speaker and microphone testing, independent corroboration, and clean
  application and compilation. The remaining limitations are the driver
  configuration requirement and the absence of an exact-candidate
  headphone test or local hardware run.
- **9.2 Record:** The checkout’s stable rules explicitly include
  hardware quirks that fix real user problems. The candidate is also an
  ancestor of the local mainline reference. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Existing board configuration
reused exactly. Author tested speakers and internal microphone. Both
local objects compiled. |
| Fixes a real user bug | PASS | Missing matches produce the reported
capture-only fallback. |
| Important issue | PASS | Loss of built-in speaker playback on the
affected laptop qualifies as a hardware quirk. |
| Small and contained | PASS | 22 added lines across two static tables.
The standard diff is 44 lines including context and headers. |
| No new feature or API | PASS | Uses existing drivers, match fields,
and quirk flags. |
| Applies to the local tree | PASS | Both hunks applied to v7.3.6 and
both resulting objects compiled. |

- **9.3 Record:** The stable exception is a **model-specific hardware
  quirk for an existing driver**.
- **9.4 Record:** Include this candidate on v7.3.6 as a standalone fix.
  The confirmed speaker recovery is sufficient to justify it
  independently of the headphone result or the separate amplifier
  change.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `fd10c1c1d506` with a path-limited subject search. Read
`git show` metadata, body, and trailers and matched the supplied blob
IDs. |
| 2 | Inspected both complete hunks, ran `--numstat` and `--check`, and
compared the temporary patched files with `HEAD`. Confirmed 14 + 8
additions, identical sibling settings, and preservation of every
existing row. |
| 3 | Blamed the neighboring lines in both files. Read the driver-
introduction and later Huawei fixes. Checked release and `HEAD` ancestry
with `git merge-base --is-ancestor`. Reviewed path-limited file,
subject, and author histories. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Read the
original series, cover letter, maintainer reply, and earlier two-message
thread. Direct web views failed, some archive requests returned 503, and
an initial programmatic `b4` lookup failed during initialization.
Retried through `b4` and the archive’s mbox search, recovering both
revisions, recipients, and hardware reports. The stable archive returned
“No results found.” |
| 5 | No semcode tool was available. Used `git grep` and source reads to
trace the PCI probes, ACPI match, machine callback, registration, clock
setup, microphone routing, exact-match implementation, and sibling board
entries. |
| 6 | Checked the tag, Makefile, local files, index, and relevant
history. Ran working-tree and index apply checks. Applied the diff in
temporary source copies, compiled both objects with local Kbuild, and
confirmed both contain `NBM-WXX9`. Verified the tracked AMD sources were
untouched. |
| 7 | Read the relevant `MAINTAINERS` entries and inspected the latest
20 local commits under `sound/soc/amd/`. |
| 8 | Cross-checked the reported symptom against the fallback driver’s
capture path, the two PCI probe guards, the Kconfig options, and the
author’s test scope. **Unverified:** runtime behavior on a locally
booted patched v7.3.6 and headphone operation with this exact candidate.
|
| 9 | Checked the local stable rules, mainline ancestry, patch size with
context, and the companion commit’s parent and diff. The recommendation
rests on the independently applicable DMI change and the tested speaker
result. |

**YES**

 sound/soc/amd/acp-config.c                    | 14 ++++++++++++++
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c |  8 ++++++++
 2 files changed, 22 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index b89e3e6172f2c..22ab20802f995 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -237,6 +237,20 @@ static const struct config_entry config_table[] = {
 			{}
 		},
 	},
+	{
+		.flags = FLAG_AMD_LEGACY,
+		.device = ACP_PCI_DEV_ID,
+		.dmi_table = (const struct dmi_system_id []) {
+			{
+				.matches = {
+					DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "HUAWEI"),
+					DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NBM-WXX9"),
+					DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "M1010"),
+				},
+			},
+			{}
+		},
+	},
 	{
 		.flags = FLAG_AMD_LEGACY,
 		.device = ACP_PCI_DEV_ID,
diff --git a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
index 80985d044896c..66b0b3ffab5cd 100644
--- a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
+++ b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
@@ -366,6 +366,14 @@ static const struct dmi_system_id acp3x_es83xx_dmi_table[] = {
 		},
 		.driver_data = (void *)(ES83XX_ENABLE_DMIC|ES83XX_48_MHZ_MCLK),
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NBM-WXX9"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "M1010"),
+		},
+		.driver_data = (void *)(ES83XX_ENABLE_DMIC|ES83XX_48_MHZ_MCLK),
+	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "HUAWEI"),
-- 
2.53.0

