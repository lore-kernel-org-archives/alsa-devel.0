Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D726C61AC69C
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mV6JZUxB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSRnkfPf
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 61BCF60627;
	Mon, 21 Dec 2026 18:51:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 61BCF60627
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875481;
	bh=okGQaXZwQj15LJ375Fwp1B/buoQU3mIIXqq78Vq6YnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mV6JZUxB3jK0M/l4Du63hMfW7hiMBBbe6dBY/sxrOxI+CfLK5FWs+vgJXhcXgHc68
	 7VdBTSiJR/jQB0ahv2fGi66uwo1tmTMZq4H07YN84bVUhCq/HUxkLaoGgaUBtg0O0C
	 YE80ivVX+HNq+aJFWVf1nttz/OXsIgg1skkKxCUc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2B3D8F89747; Mon, 21 Dec 2026 18:40:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id F1C2AF8974B;
	Mon, 21 Dec 2026 18:40:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4FC62F806F7; Mon, 21 Dec 2026 18:40:24 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874818;
	b=S0cdx+1/kHn32F1LCrXjrEuC0/QDXZmNYojKs7dQluBDwOstaSMut7ljaWY5f7Oic9Zd
	 02LxUkN59B9VxMyfpMx81ee3nb/xrUtWNExDlE0MpLJAo8FtowaqMpXjg6XYFdUgfsUWb
	 sfTIbvf+Tbt79OQam9dwAjq3oD1svHdghXhKVgdLiJBloqfPt4oP8jMm2bKcA6rzBn69l
	 2dYXdkPKN6UrokkhGIwbWmP8HQANfSLYeE6r94lU1jHWfvhpkTvPfg+lLXPcNtgCFhakc
	 f2ZEUxTF+j9+IEflALiBJnX4/KdGHqsmnGv4F0zEHU+97bKBOQFUjjQ6qS4oVRsBPUA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874818;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=okGQaXZwQj15LJ375Fwp1B/buoQU3mIIXqq78Vq6YnU=;
	b=UMmtiLfDwbG3I3PNrATDic/PNntmFBK+xgSIlb16te4Z83gJx3gYcA811pbuWB1o5d/+
	 FJhMk1im7RlQvtsrIeAXtj8fl/diHHj6FM7Z0aHdHjWWucXT0VNa4xArjwkSVs7kHBvFS
	 CiwcQYZigsCX1n9udSOr29ZdIaYk2FWBa4mrgRb7DHyawLODcHLMeHX+mJ4Milk84P7aE
	 DJ6eP+r0aagEDfkOcaXH6tNGcNas8n+uxve1waZGUxadmcW/GofPz621Ns7MEAqb5ETd9
	 ZWd7drfrel1CjiPTIjruE1MElsy9OZrj6mR13zcXrf26VAkYcYhEq9zqJLl1ej3CLMw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=MSRnkfPf;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 71AE2F806D4
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:40:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 71AE2F806D4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=MSRnkfPf
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45A8340A43;
	Mon, 21 Dec 2026 17:40:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161CD1F000DA;
	Mon, 21 Dec 2026 17:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874816;
	bh=sSEG8g6zOdCUqdm8IvNEiEq8vL9FNkouYO/PojVlvnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MSRnkfPfnEZooQv/yCVOFpktlu3JKqX1/uTOii/Bdd1D6q0V7AQTIWvpN59YzFm6d
	 Uo3ZO8g0W32zYTZRIFao16+TtGZerlDG+uk+4gTDnArR9qSUWpu9uzk+T6jUI8adSZ
	 aYYEomdP01DSmwyHycdWVxvwdURqm3Jj8lnDpl9fc3P7PDqvaphHAxjDiazHUryPWz
	 PowlQYlxbj+ElZCzJzJx7d5HKM3d0k9i136scMkVv3v9jc6C1x1eilwz+CJBvTqZcg
	 C2R/mYgyhGQoh+Zf8sKgQ2r/5wcYcupvg37Q/DgdQ4TDp9QgIZBxLHUFr8r0sWBBsv
	 QqISpWt/yqP9w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ASoC: codecs: es8328: Move clk acquisition to
 the bus probe
Date: Mon, 21 Dec 2026 12:03:11 -0500
Message-ID: <20261221171316.1184659-876-sashal@kernel.org>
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
Message-ID-Hash: 7HZ6C3UP5IC6Q4K7QOBLIZMMVSTQ66BH
X-Message-ID-Hash: 7HZ6C3UP5IC6Q4K7QOBLIZMMVSTQ66BH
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7HZ6C3UP5IC6Q4K7QOBLIZMMVSTQ66BH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Chancel Liu <chancel.liu@nxp.com>

[ Upstream commit 10a45015665e8cb4f865106015246d472d7d7a3d ]

component->dev is the underlying i2c/spi device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the codec clock with devm_clk_get(component->dev, ...) in the component
probe therefore leaks a clk reference on every card bind/unbind cycle.

Move the devm_clk_get() to es8328_probe() (the shared i2c/spi bus level
probe) so the clk reference is tied to the physical device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-9-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `10a45015665e` to the checked-out v7.3.6 tree.** Each
successful ES8328 card rebind acquires another clock consumer reference
on the codec’s bus device. Card removal disables the clock, but the
references and their managed-resource records accumulate until the bus
driver detaches. The patch fixes that mismatch by acquiring the clock
once per bus probe. It applies without edits, builds for both I²C and
SPI, and passed an isolated callback test. ES8328 hardware testing
remains unverified.

### Phase 1 · Commit message

- **1.1 Record:** Subsystem `ASoC: codecs: es8328`. Action `Move`. The
  stated intent is to acquire the codec clock in the shared bus probe.
- **1.2 Record:** The complete trailers are `Signed-off-by: Chancel Liu
  <chancel.liu@nxp.com>`, `Link: https://patch.msgid.link/20260923061305
  .4041197-9-chancel.liu@oss.nxp.com`, and `Signed-off-by: Mark Brown
  <broonie@kernel.org>`. The commit carries no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailer.
  [Original submission](https://patch.msgid.link/20260923061305.4041197-
  9-chancel.liu@oss.nxp.com)
- **1.3 Record:** The author identifies a resource lifetime mismatch.
  The component probe runs again when the card rebinds, while
  `component->dev` continues to own resources from the previous bind.
  The message describes accumulating references and gives no crash,
  affected version, or user incident.
- **1.4 Record:** The neutral verb “Move” understates the change. Moving
  this particular call changes how often a reference is acquired and
  fixes a recurring leak.

### Phase 2 · Diff analysis

- **2.1 Record:** One file, `sound/soc/codecs/es8328.c`, with 5
  insertions and 8 deletions across `es8328_component_probe()` and
  `es8328_probe()`.
- **2.2 Record:** The first hunk removes the clock lookup from component
  probe. That callback still enables the regulators, prepares and
  enables the saved clock, and disables the regulators if clock enable
  fails. The second hunk acquires the clock in bus probe before
  regulator acquisition and component registration. A lookup failure now
  returns the clock provider’s error from bus probe.
- **2.3 Record:** This is a clock-reference and devres leak.
  `devm_clk_get()` allocates a managed record whose release callback
  calls `clk_put()`. `es8328_remove()` calls `clk_disable_unprepare()`,
  which performs no put. On the next bind, the driver overwrites
  `es8328->clk` while the previous record remains on the bus device.
  [ES8328 probe and remove](/home/sasha/linux-
  cve/sound/soc/codecs/es8328.c:811) · [Managed clock acquisition and
  release](/home/sasha/linux-cve/drivers/clk/clk-devres.c:12)
- **2.4 Record:** The fix is surgical. It uses the same device and
  unnamed clock. The material behavior change is earlier detection of a
  missing or deferred clock provider. The binding requires `clocks`, and
  `dev_err_probe()` preserves the provider’s errno, including
  `-EPROBE_DEFER`. [ES8328 binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/sound/everest,es8328.yaml:57) ·
  [Probe error handling](/home/sasha/linux-cve/drivers/base/core.c:5151)

### Phase 3 · Git history

- **3.1 Record:** Blame identifies `da4ce5607149` as introducing the
  current `component->dev` spelling in v4.17. The underlying acquisition
  pattern dates to the original driver, `567e4f98922c`, first present in
  v3.18. Its codec probe used `devm_clk_get(codec->dev, NULL)`, and
  remove only disabled the clock. Both commits are ancestors of local
  `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. Inspection of the
  original driver and its component conversion established the origin
  independently.
- **3.3 Record:** Recent local changes include resume error unwinding
  (`8232e6079ae6`) and DAPM routing (`5f988d622318`). The upstream file
  also gained DAI format declarations in `1427806905e4`. Those seven
  added lines explain the application offset and are independent of
  clock ownership.
- **3.4 Record:** Chancel Liu is a recurring ASoC contributor. Local
  history includes `fsl-asoc-card` component setup and clock-management
  work. Mark Brown, the committer and second signatory, is a listed ASoC
  maintainer. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:25662)
- **3.5 Record:** No prerequisite was identified. The shared bus probe,
  private clock field, managed clock API, and probe-error helper all
  exist locally. The isolated build used the ES8328 patch alone.

### Phase 4 · Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the commit to v2 patch 08/21. It
  found v1 on September 21 and v2 on September 23, 2026. The ES8328
  diffs have identical patch IDs. The cover letter credits review
  feedback for the subject-prefix change. The retrieved discussion
  contained no ES8328-specific objection, NAK, or stable nomination. [v1
  patch](https://patch.msgid.link/20260921104640.1941554-9-
  chancel.liu@oss.nxp.com) · [v2 patch](https://patch.msgid.link/2026092
  3061305.4041197-9-chancel.liu@oss.nxp.com)
- **4.2 Record:** `b4 dig -w` confirmed that both listed ASoC
  maintainers, Mark Brown and Liam Girdwood, received the patch, along
  with `linux-sound` and `linux-kernel`. Brown signed the commit. The
  retrieved v2 thread contained reviews of sibling patches, with no
  individual ES8328 review reply.
- **4.3 Record:** The author explicitly says the ES8328 finding came
  from code analysis. Repeated card binding had demonstrated the broader
  lifetime problem on WM8962. No ES8328 hardware result, reporter count,
  or field failure was verified. [Series cover letter](https://patch.msg
  id.link/20260923061305.4041197-1-chancel.liu@oss.nxp.com) · [Earlier
  WM8962 report](https://patch.msgid.link/20260913101531.2787654-1-
  chancel.liu@oss.nxp.com)
- **4.4 Record:** The 21-patch series fixes resource ownership in
  several codecs. ES8328 uses its existing shared probe and consumes no
  code from a sibling patch. [Series cover letter](https://patch.msgid.l
  ink/20260923061305.4041197-1-chancel.liu@oss.nxp.com)
- **4.5 Record:** No stable-specific technical discussion was verified.
  Exact archive queries returned errors. A broader stable-list query
  returned 996 messages, with no matching ES8328 clock or rebind
  subject. Archive coverage is incomplete, so this carries no weight in
  the verdict.

### Phase 5 · Code semantics

- **5.1 Record:** The two modified functions are
  `es8328_component_probe()` and `es8328_probe()`. The corresponding
  teardown callback is `es8328_remove()`.
- **5.2 Record:** `es8328_i2c_probe()` and `es8328_spi_probe()` both
  pass their physical device to `es8328_probe()`. ASoC stores that
  device in `component->dev`. Separately, card bind reaches
  `soc_probe_link_components()`, `soc_probe_component()`, and
  `snd_soc_component_probe()`, which invokes the codec callback. [I²C
  entry](/home/sasha/linux-cve/sound/soc/codecs/es8328-i2c.c:32) · [SPI
  entry](/home/sasha/linux-cve/sound/soc/codecs/es8328-spi.c:22) ·
  [Component device assignment](/home/sasha/linux-cve/sound/soc/soc-
  component.c:32)
- **5.3 Record:** Under the common clock framework, a successful lookup
  creates a consumer and takes a clock-core reference. Bus-driver
  cleanup releases managed resources in reverse order. Acquiring the
  clock before registering the component therefore keeps the handle
  valid through component teardown. [Clock consumer
  creation](/home/sasha/linux-cve/drivers/clk/clk.c:4261) · [Managed
  component registration](/home/sasha/linux-cve/sound/soc/soc-
  devres.c:29) · [Devres release order](/home/sasha/linux-
  cve/drivers/base/devres.c:540)
- **5.4 Record:** The i.MX ES8328 machine driver registers the sound
  card on its platform device. Unregistering that card reaches
  `snd_soc_unbind_card()`, component removal, and `es8328_remove()`. The
  separate I²C codec can remain bound throughout. The Novena device tree
  describes this exact card/codec arrangement. [Machine
  driver](/home/sasha/linux-cve/sound/soc/fsl/imx-es8328.c:221) · [Card
  unbind](/home/sasha/linux-cve/sound/soc/soc-core.c:1995) · [Novena
  sound card](/home/sasha/linux-
  cve/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts:190)
- **5.5 Record:** The local ES8311, ES8316, and ES8323 drivers also
  acquire managed clocks from `component->dev`. Their separate series
  entries corroborate the pattern. None is an ES8328 dependency.

### Phase 6 · Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The checked-out file matches the `HEAD` blob and
  contains the offending lookup at line 826. [Local
  lookup](/home/sasha/linux-cve/sound/soc/codecs/es8328.c:826)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks with
  a seven-line offset. A separate application to a temporary copy also
  succeeded with fuzz disabled. No backport adjustment is needed.
- **6.3 Record:** File history and the current probe/remove bodies show
  no equivalent fix. The local remove path balances clock enablement,
  while bus devres still owns every lookup.

### Phase 7 · Subsystem context

- **7.1 Record:** **PERIPHERAL** under the requested classification.
  This is a hardware-specific ASoC codec driver. I²C and SPI front ends
  share the affected implementation. [Codec
  configuration](/home/sasha/linux-cve/sound/soc/codecs/Kconfig:1297)
- **7.2 Record:** The codec subsystem is active. Its 20 most recent
  local commits include runtime-PM unbind, clock-gating, and power-down
  fixes. ES8328-specific blame establishes that this particular defect
  is longstanding.

### Phase 8 · Impact and risk

- **8.1 Record:** Exposure is driver- and configuration-specific. It
  includes ES8328 and devices matched by the same driver, including the
  I²C ES8388 ID, on systems using real clock acquisition. The checkout’s
  current `.config` disables `SND_SOC`. The tree supports affected
  builds, and the isolated build enabled both bus drivers and
  `COMMON_CLK`.
- **8.2 Record:** Accumulation requires repeated card binds while the
  codec bus driver stays attached. Ordinary PCM playback does not
  traverse the component probe. The verified userspace route is
  administrative driver rebinding through owner-writable `0200` sysfs
  attributes. No ordinary unprivileged trigger or field frequency was
  verified. [Driver bind and unbind attributes](/home/sasha/linux-
  cve/drivers/base/bus.c:235)
- **8.3 Record:** **MEDIUM** severity. Each successful acquisition
  retains a clock consumer and a devres record. Rebinds grow the
  retained state until bus-driver teardown. No ES8328 crash, OOM, data
  loss, or security consequence was verified.
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  eliminates recurring allocations on a supported lifecycle path. The
  main risk is the earlier clock dependency at probe. The clock is
  already mandatory, its error is propagated, and its enable/disable
  sequencing is preserved.

### Phase 9 · Stable-rule assessment

- **9.1 Record:** Evidence for backporting includes a verified local
  leak, a concrete machine-driver path, clean application, successful
  builds, and callback-level testing. The limitations are the narrower
  trigger, earlier provider lookup, and lack of ES8328 hardware
  validation. Field frequency and independent stable-list discussion
  remain unverified.
- **9.2 Record:**

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Ownership matches the bus
  lifetime. The patched objects compiled, and the isolated callback test
  passed. |
  | Fixes a real bug | PASS | Repeated card binding acquires references
  that card unbind leaves on the bus device. |
  | Important issue | PASS | A repeatable, cumulative kernel-resource
  leak on supported hardware, assessed as medium severity. |
  | Small and contained | PASS | One file, two functions, +5/−8 lines. |
  | No new feature or API | PASS | Uses existing driver fields and
  existing clock and driver-core APIs. |
  | Applies to this tree | PASS | Both hunks apply without edits and
  both bus variants compile. |

- **9.3 Record:** No exception is needed. This qualifies as a resource-
  leak fix under the ordinary stable rules. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)
- **9.4 Record:** The verified leak and low-risk standalone fix justify
  backporting to v7.3.6.

### Verification

- **Phase 1.** Checked the repository root, version tag, Makefile
  version, and `HEAD`. Located the exact commit by a path-limited
  subject search and read its full message and trailers.
- **Phase 2.** Inspected `git show --numstat`, both diff hunks, the
  surrounding clock and regulator paths, the DT binding, and
  `dev_err_probe()`. `git diff --check` passed.
- **Phase 3.** Ran line-limited blame, inspected the original driver and
  component conversion, and checked ancestry at the adjacent release
  tags and local `HEAD`. Reviewed path-limited file, subsystem, author,
  and function history and the ASoC maintainer entry.
- **Phase 4.** Ran `b4 dig`, `-a`, `-w`, and `-m`. Compared v1/v2 patch
  IDs, read the 28-message v2 mailbox, cover letter, and earlier report,
  and searched the stable archive. Direct web access and several exact
  archive queries failed. `b4` recovered the original submissions and
  review thread. An initial standalone `b4` library query needed
  configuration initialization and succeeded on retry.
- **Phase 5.** Semcode was unavailable. Used source searches and
  function-body inspection to trace both bus callers, card registration
  and teardown, callback dispatch, managed clock allocation and release,
  and sibling codec patterns.
- **Phase 6.** Compared the local file hash with `HEAD`, reviewed recent
  file history, and ran the clean-application checks. The checkout’s
  codec source remained unchanged.
- **Phase 7.** Read codec Kconfig, Makefile entries, device match
  tables, and the 20 most recent path-limited codec commits.
- **Phase 8.** Checked the Novena board description, machine driver,
  sysfs permissions, clock consumer allocation, and bus cleanup. Built
  patched `es8328.o`, `es8328-i2c.o`, and `es8328-spi.o` against v7.3.6
  with both bus variants and the common clock framework enabled.
- **Phase 9.** Ran the actual patched probe/remove callback bodies with
  mocked kernel services. Three card cycles made zero additional clock
  lookups and balanced clock and regulator enables. The test also passed
  deferred clock lookup, clock-enable failure, and regulator-enable
  failure cases. This was an isolated test. ES8328 hardware behavior,
  affected-user count, and field failure severity beyond the verified
  leak remain unverified.

**YES**

 sound/soc/codecs/es8328.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index aaa6646ad4c5e..e4d073ccb98e4 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -822,14 +822,6 @@ static int es8328_component_probe(struct snd_soc_component *component)
 		return ret;
 	}
 
-	/* Setup clocks */
-	es8328->clk = devm_clk_get(component->dev, NULL);
-	if (IS_ERR(es8328->clk)) {
-		dev_err(component->dev, "codec clock missing or invalid\n");
-		ret = PTR_ERR(es8328->clk);
-		goto clk_fail;
-	}
-
 	ret = clk_prepare_enable(es8328->clk);
 	if (ret) {
 		dev_err(component->dev, "unable to prepare codec clk\n");
@@ -899,6 +891,11 @@ int es8328_probe(struct device *dev, struct regmap *regmap)
 
 	es8328->regmap = regmap;
 
+	es8328->clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(es8328->clk))
+		return dev_err_probe(dev, PTR_ERR(es8328->clk),
+				     "codec clock missing or invalid\n");
+
 	for (i = 0; i < ARRAY_SIZE(es8328->supplies); i++)
 		es8328->supplies[i].supply = supply_names[i];
 
-- 
2.53.0

