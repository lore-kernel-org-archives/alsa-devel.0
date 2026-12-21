Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652D560C2195
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=nnKSdZg+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9UD9AIA
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D4CC4604D0;
	Mon, 21 Dec 2026 18:41:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D4CC4604D0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874915;
	bh=F/Ygq1+Oc2/AFjlCRgYuuxNGSt+i+JOJUKt3TGWg+h4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=nnKSdZg++Ue4xTJIOuQZBk8GT3RbaHO9PycnxnZ6IxXNgdlMFwM+4kAXGgWK26clK
	 PxlEQ2MhxVBFx14c4ll29qRsP9TUxXcKO8wsPjEoy114lJIdVkGCpHR4+kKpRdvS78
	 OYDINeRsFCDATbDCbRiahfUsI279umeVA5uFgTEY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A238EF8998D; Mon, 21 Dec 2026 18:33:18 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 658CCF89997;
	Mon, 21 Dec 2026 18:33:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 39D92F8977F; Mon, 21 Dec 2026 18:33:11 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874389;
	b=QGnLhThjUuHA6ISvXJzjYAS2U1ivYtmuxXtaDbJPHqtSS56Pr+LFBbM2EFntiZ4kdJIL
	 v9hwhQqA2sJWD+gB52pXHT6xARc19wz2uaxWim4ywCqutZ8YF5tf8WkuNljIyoT9bkg6+
	 TnnoBi/zKh6QxHlQ0woMNEhVr9/FUurh1VyqDKLn2fzOikCb6SVHuuJqKon2cfDPgsT7i
	 3TIn23ggtLd6PV9zoeegRq9eYnhBa5/pBaaUe8m9YqAhS440OjE2ttFj0ppI+8B8Yd0o5
	 44ERrsCUujpyBfhNv3WXoY7BM6yEnylm1Q3d05MbPW3Aetlu6q6xSAM5z/aUFEFLDWQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874389;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=F/Ygq1+Oc2/AFjlCRgYuuxNGSt+i+JOJUKt3TGWg+h4=;
	b=UlCcgMzwEQwbCaBKQc8yonOg+eg7iX8P8Z9uVGnSMvRCyss4p67Ng4l6dDi0dLA0OU08
	 FuPILd0kFkho8Ifzza5DqZO6Pc8G2oZauAdIUhykJ6G/ynVjMiTVb6hZkajOPjV7Rs6IS
	 33MWSH7e7EgTQmBi6NAw6h6yNKEtrvrECan8TGiNosaKyV2iWIuXYrNJKcoPRvHqizc73
	 1DG1QHcypucw3Z6L0NQXxPMq8kWN9SjEFHrHJdivCjz3Q2YdIgmJ3ZyF65TDB6diUU6gW
	 bbJYeC02t5YmlQNR0rgt9iMwckDM6RwcNM7thsPayLZ1BOvhPgbP1XU8nff+oTlCK+A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=X9UD9AIA;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 386D5F80724
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:33:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 386D5F80724
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=X9UD9AIA
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E82A62385;
	Mon, 21 Dec 2026 17:33:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7331F008B4;
	Mon, 21 Dec 2026 17:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874386;
	bh=2zgPOj3Zvq7wF+agH2m3crew3sThE+cfQ0baYN8LABc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X9UD9AIA7AsYqPub2iSrVTBA6nk8BzqP7ltfuo/GPI2tlk2uRWPTwFkcsDJMsX0i1
	 kWwKlhbfsHmgoMUQ/rQ+zJIiriKqdCRl9TTz9cWs2y0YhKQ6KIvVjnt9HMJh36G7v4
	 2HwQDnlQ1Ebw17JGLSa8dMr0qecxz98eyWrK9jPzLfDDeR4922pNZ+h/H666GULZA4
	 VZ9Xa4DEhKiGY0c4iEkhH5W2qiLCBBOoo6hx5TgLuWZp9gaovwM3pUm76YhEKKJwBm
	 fshzfeUAATptpyt2Z99z3OMvPCPHQNW6bemdOoXgaOI0upSOzWYAnmcgOkHsGhjo/h
	 FDoVt4ypmmvJg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oder_chiou@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ASoC: codecs: rt5514: Move clk acquisition
 to the i2c probe
Date: Mon, 21 Dec 2026 11:59:09 -0500
Message-ID: <20261221171316.1184659-634-sashal@kernel.org>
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
Message-ID-Hash: DKWLYA3ION75WREBW6EBDSMDGBMCDP2A
X-Message-ID-Hash: DKWLYA3ION75WREBW6EBDSMDGBMCDP2A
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DKWLYA3ION75WREBW6EBDSMDGBMCDP2A/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Chancel Liu <chancel.liu@nxp.com>

[ Upstream commit cc2977e802181ce6d239734be1ce02bfdbea2380 ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the codec clocks with devm_clk_get*(component->dev, ...) in the
component probe therefore leaks clk references on every card
bind/unbind cycle.

Move the mclk and dsp_calib_clk acquisition to rt5514_i2c_probe() so
the clk references are tied to the physical device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Reviewed-by: Cezary Rojewski <cezary.rojewski@intel.com>
Link: https://patch.msgid.link/20260923061305.4041197-12-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `cc2977e80218` to the checked-out **v7.3.6** tree. Each ASoC
card rebind can acquire fresh clock references while the RT5514 I²C
device still owns the previous ones. Moving the lookups to I²C probe
stops that accumulation. The patch applies without edits, the patched
codec object builds, and nine simulated probe cases passed. RT5514
hardware testing remains unverified.

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 Subject | `ASoC: codecs: rt5514` · `Move` · Acquire the codec
clocks when the I²C driver probes. |
| 1.2 Tags | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>` ·
`Reviewed-by: Cezary Rojewski <cezary.rojewski@intel.com>` · `Signed-
off-by: Mark Brown <broonie@kernel.org>` · `Link:` points to the [v2 sub
mission](https://patch.msgid.link/20260923061305.4041197-12-
chancel.liu@oss.nxp.com). These are all four trailers. |
| 1.3 Body | The author describes a cumulative clock-reference leak on
card unbind/rebind while the codec stays bound to I²C. The message gives
no affected release, crash trace, or measured memory loss. |
| 1.4 Hidden fix | The subject sounds like code movement. The body
explicitly identifies the ownership error, and the local acquisition and
teardown paths confirm it. |

### Phase 2 — Diff

| Step | Record: finding |
|---|---|
| 2.1 Inventory | One file, `sound/soc/codecs/rt5514.c`, with 11
insertions and 12 deletions across two probe functions. |
| 2.2 Hunks | `rt5514_probe()` loses both clock lookups and the
platform-device conversion. It still stores the component pointer and
initializes `pll3_cal_value`. `rt5514_i2c_probe()` gains both lookups
after platform data or firmware properties are read and before regmap
setup and component registration. |
| 2.3 Mechanism | The managed clock helper adds a devres entry to the
I²C device on success. ASoC card teardown clears `component->card` and
permits another probe, while the old entries remain on the I²C device. A
subsequent successful lookup of a real clock adds another consumer
reference. |
| 2.4 Quality and risk | The lookups still use the same device and clock
names. MCLK errors still propagate, and only `-EPROBE_DEFER` from the
named calibration clock aborts probe. The behavior change to weigh is
timing. These decisions now occur at I²C probe, so a card-only rebind no
longer retries an absent clock or an ignored calibration-clock error. |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 Blame and introduction | `c9506bb84b62` introduced managed MCLK
acquisition in codec probe, first released in v4.8. `fc9cab058376` added
the calibration-clock lookup, first released in v4.16. `67e9bf093372`
later converted MCLK to the optional helper. All three are ancestors of
local `HEAD`. |
| 3.2 Fixes target | There is no `Fixes:` trailer to follow. The
introducing diffs and release ancestry establish provenance directly. |
| 3.3 File history | Recent local changes include bias-restore error
propagation and device-ID initializer updates. The candidate parent also
has DAI-format metadata and a PM-ops naming change absent locally.
Neither affects clock acquisition. |
| 3.4 Author | Chancel Liu has multiple ASoC contributions in the local
history, including machine-driver and clock-handling changes. Cezary
Rojewski, the reviewer, authored the earlier RT5514 optional-MCLK
conversion. Mark Brown is a listed ASoC maintainer. |
| 3.5 Prerequisites | Both clock helpers, private fields, platform-data
parsing, and callbacks already exist locally. The patch uses no symbol
introduced by a sibling patch. |

### Phase 4 — Mailing-list evidence

| Step | Record: finding |
|---|---|
| 4.1 Submission and revisions | `b4 dig` identified patch 11/21 in v1
and v2. Both mailed diffs and the commit have the same patch ID. The
subject gained `codecs:` in v2. Rojewski’s direct reply gives his review
tag. I found no RT5514-specific objection or stable nomination in the
retrieved discussion. [v1](https://patch.msgid.link/20260921104640.19415
54-12-chancel.liu@oss.nxp.com) · [v2
review](https://lore.kernel.org/linux-
sound/061ae74c-6e3b-49e5-8725-09d104463d16@intel.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that ASoC maintainers Mark
Brown and Liam Girdwood, RT5514 contributor Oder Chiou, reviewer Cezary
Rojewski, `linux-sound`, and `linux-kernel` were included. |
| 4.3 Bug report and testing | The author explicitly says the individual
fixes came from code analysis and lacked hardware testing. The WM8962
tests confirmed the broader card-rebind lifetime problem. They covered
regulator notifiers and beep devices. I found no RT5514 field report or
affected-user count. [Series cover
letter](https://lore.kernel.org/linux-
sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) · [WM8962 test
context](https://lore.kernel.org/linux-
sound/20260913101531.2787654-1-chancel.liu@oss.nxp.com/) |
| 4.4 Series | The 21 patches address individual codec resources. Patch
21 changes DSP context teardown in `rt5514-spi.c`. Patch 11 applies and
builds independently. |
| 4.5 Stable discussion | The stable archive returned HTTP errors, and
the supplementary web search found no matching discussion. A separate
stable nomination or objection remains unverified. |

### Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 Functions | `rt5514_probe()` and `rt5514_i2c_probe()`. |
| 5.2 Callers | ASoC invokes `rt5514_probe()` through
`soc_component_dev_rt5514.probe` during card binding. The I²C core
invokes `rt5514_i2c_probe()` through `rt5514_i2c_driver.probe` during
device binding. |
| 5.3 Callees | The relevant clock helpers reach `__devm_clk_get()`. Its
release callback calls `clk_put()`. The I²C core releases its devres
group on failed probe and driver removal. Since the patched driver
acquires clocks before registering the component, reverse-order cleanup
unregisters the component before releasing its clocks. |
| 5.4 Reachability | The RK3399 Gru machine driver registers its card
against the platform device. Card binding reaches
`soc_probe_link_components()`, `soc_probe_component()`, then the RT5514
callback. Unbinding that machine driver tears down the card while the
separate I²C codec can stay bound. |
| 5.5 Similar patterns | Local RT5616 and RT5640 also acquire optional
MCLK in component probe. Separate patches in the series make the
corresponding change for those codecs. |

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. Both managed lookups are present in the [local component
probe](/home/sasha/linux-cve/sound/soc/codecs/rt5514.c:1099). |
| 6.2 Application | `git apply --check --verbose` succeeded. The second
hunk moved by 12 lines and required no edit. The exact patch applied to
a temporary copy of the local source, and that copy built with
`CONFIG_SND_SOC_RT5514=m` and `CONFIG_COMMON_CLK=y`. |
| 6.3 Equivalent fixes | The local driver still reacquires the clocks
and has no component `.remove` callback or explicit clock put. File
history and the card teardown implementation revealed no equivalent fix.
|

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in reach. The affected code is the
Realtek RT5514 I²C codec driver. Both Rockchip RK3399 Gru and MediaTek
MT8173 machine configurations select it. |
| 7.2 Activity | The latest 20 local codec-subsystem commits include
clock, power-down, and unbind fixes. The RT5514 file history shows that
these particular clock acquisitions predate that recent activity. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 Population | Systems using the RT5514 ASoC component and managed
clock implementation. A real clock lookup retains a consumer reference.
Even an absent optional MCLK can retain a devres allocation because the
optional helper returns `NULL` and the managed wrapper records that
successful result. |
| 8.2 Trigger | Rebinding the sound card while the codec stays bound, or
retrying card probe after a clock was acquired. Driver sysfs `bind` and
`unbind` are owner-write-only and root-owned by default. I verified no
ordinary unprivileged audio-operation trigger. Field frequency is
unknown. |
| 8.3 Severity | **MEDIUM.** Retained resources grow with repeated
probes and are reclaimed on I²C driver teardown. No RT5514 crash, OOM,
corruption, or security impact was established. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The fix
removes repeatable accumulation with a two-function change. Earlier
clock lookup is the material risk. The lookups occur after their
configuration is available, and the error and deferral cases passed the
focused test. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the demonstrable local
leak, correct cleanup ordering, independent review, clean application,
successful build, and focused callback tests. The considerations against
are the earlier lookup and limited trigger. RT5514 hardware behavior,
field incidence, and separate stable-list discussion remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Ownership matches I²C cleanup.
The configured object build and nine simulated probe cases passed.
Hardware coverage is unverified. |
| Fixes a real user-affecting bug | PASS | Card rebind can reacquire
resources still retained by the codec device. |
| Important issue | PASS | Repeated kernel resource retention on a
verified lifecycle path, with medium severity. |
| Small and contained | PASS | One driver, two functions, +11/−12 lines.
|
| No new features or APIs | PASS | The patch relocates existing lookups
and introduces no interface. |
| Applies to the local tree | PASS | Exact patch applied and compiled
against v7.3.6. |

**9.3 Record:** No exception is needed. This qualifies as a resource-
leak fix.

**9.4 Record:** The repeatable leak and low-risk, independently
applicable fix justify backporting to this checkout.

### Verification

- **Phase 1.** Matched the supplied subject, body, trailers, and diff to
  upstream commit `cc2977e802181ce6d239734be1ce02bfdbea2380`. [Upstream
  commit](https://git.kernel.org/broonie/sound/c/cc2977e80218)
- **Phase 2.** Checked `git show --numstat`, both diff hunks, property
  parsing, and clock consumers. The DSP path guards calibration-clock
  errors, and bias handling enables and disables MCLK. [Codec
  source](/home/sasha/linux-cve/sound/soc/codecs/rt5514.c:324)
- **Phase 3.** Ran line-limited blame, inspected the introducing
  commits, checked release-tag and `HEAD` ancestry, and searched path-
  limited file and author history. Compared the candidate parent
  directly with the local driver.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Retrieved both
  revisions and the earlier WM8962 thread, compared patch IDs, and read
  the cover letters and RT5514 review. `b4` recovered the messages
  despite intermittent HTTP 503 responses. Direct stable-archive access
  still failed on retry.
- **Phase 5.** With semcode unavailable, traced registration, callback
  dispatch, teardown, and clock release directly in source. [ASoC card
  teardown](/home/sasha/linux-cve/sound/soc/soc-core.c:1944) ·
  [Component dispatch](/home/sasha/linux-cve/sound/soc/soc-
  component.c:328) · [Managed clock acquisition](/home/sasha/linux-
  cve/drivers/clk/clk-devres.c:22) · [I²C cleanup](/home/sasha/linux-
  cve/drivers/i2c/i2c-core-base.c:583)
- **Phase 6.** Verified the tag, Makefile version, original source,
  forward application, and clean driver worktree. Built the patched
  `rt5514.o` in isolation and checked its references to both managed
  clock getters.
- **Phase 7.** Read `MAINTAINERS`, codec and machine Kconfig entries,
  and the latest 20 path-limited codec commits. [ASoC
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25662) · [Rockchip
  configuration](/home/sasha/linux-cve/sound/soc/rockchip/Kconfig:82) ·
  [MediaTek configuration](/home/sasha/linux-
  cve/sound/soc/mediatek/Kconfig:120)
- **Phase 8.** Checked sysfs ownership and permissions. A temporary
  harness exercised the patched probe bodies and local managed-clock
  helper with simulated devices, providers, and cleanup. All nine cases
  passed, covering present and absent clocks, fatal and deferred errors,
  and a later device-ID failure. Each successful case ran ten component
  probes without another clock acquisition. [Driver sysfs
  controls](/home/sasha/linux-cve/drivers/base/bus.c:233) · [Optional
  clock semantics](/home/sasha/linux-cve/include/linux/clk.h:1251)
- **Phase 9.** Compared the observed scope, test results, lifecycle
  behavior, and applicability with the checked-out [stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:6).

**YES**

 sound/soc/codecs/rt5514.c | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/sound/soc/codecs/rt5514.c b/sound/soc/codecs/rt5514.c
index 58aecd4c83a60..85c472ba2b1b9 100644
--- a/sound/soc/codecs/rt5514.c
+++ b/sound/soc/codecs/rt5514.c
@@ -1099,18 +1099,6 @@ static int rt5514_set_bias_level(struct snd_soc_component *component,
 static int rt5514_probe(struct snd_soc_component *component)
 {
 	struct rt5514_priv *rt5514 = snd_soc_component_get_drvdata(component);
-	struct platform_device *pdev = to_platform_device(component->dev);
-
-	rt5514->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(rt5514->mclk))
-		return PTR_ERR(rt5514->mclk);
-
-	if (rt5514->pdata.dsp_calib_clk_name) {
-		rt5514->dsp_calib_clk = devm_clk_get(&pdev->dev,
-				rt5514->pdata.dsp_calib_clk_name);
-		if (PTR_ERR(rt5514->dsp_calib_clk) == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
-	}
 
 	rt5514->component = component;
 	rt5514->pll3_cal_value = 0x0078b000;
@@ -1273,6 +1261,17 @@ static int rt5514_i2c_probe(struct i2c_client *i2c)
 	else
 		rt5514_parse_dp(rt5514, &i2c->dev);
 
+	rt5514->mclk = devm_clk_get_optional(&i2c->dev, "mclk");
+	if (IS_ERR(rt5514->mclk))
+		return PTR_ERR(rt5514->mclk);
+
+	if (rt5514->pdata.dsp_calib_clk_name) {
+		rt5514->dsp_calib_clk = devm_clk_get(&i2c->dev,
+						     rt5514->pdata.dsp_calib_clk_name);
+		if (PTR_ERR(rt5514->dsp_calib_clk) == -EPROBE_DEFER)
+			return -EPROBE_DEFER;
+	}
+
 	rt5514->i2c_regmap = devm_regmap_init_i2c(i2c, &rt5514_i2c_regmap);
 	if (IS_ERR(rt5514->i2c_regmap)) {
 		ret = PTR_ERR(rt5514->i2c_regmap);
-- 
2.53.0

