Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACAE606A692
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=m1HUC5Nk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfFVB6y+
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DEDCD60750;
	Mon, 21 Dec 2026 18:58:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DEDCD60750
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875905;
	bh=4Y512YEeo/tLtNq0o7wttKYIOTikKoz98E6lh7IvSuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=m1HUC5Nkll7JoeKergcfoMdnMxRMy2rq7x9tRPmZr9kIFLOJGO46R77gmSC2YLuqR
	 8TsOpV/5PTMcnE9ugGsfBe5T61XBQZSsY1Ho0CE114tTeBKta+x0Gbs2/mkP8sW9gs
	 9H2DEy0BKQP3l/VHYTd5qQiQT9OV976SZKW0vruw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 791AFF898A3; Mon, 21 Dec 2026 18:44:43 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E0D41F899DA;
	Mon, 21 Dec 2026 18:44:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D427CF89884; Mon, 21 Dec 2026 18:44:15 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875051;
	b=iqm8GzKI3iS7zfk/5JWdacbzajEKnUu8gyL0gEIALxsUOLvjIKBYaipYqXjY2U9v2cSz
	 u+r4guOn0NSkBt8h0Nw+9qxHUAASF2wcc7ZNRMs7J2vZzvGe9oVjyDKqzoH2IX0BAu1se
	 aVv3O+bzDk1mImxaQQ/dtPIyiQTpyw9DOJAlT2rBEpQaAKT1XrStYK4hwCg6ECoakqEgF
	 Wj6dJjVhoSIuayURJq2P6igxCuS6sfJjexvZyMUuUWvEvFiZRQTW37L+rXZ8HyMwIOXpH
	 +nH0mowIGNg9YzfNa4IthHAvhagXXXwPS9Obcw/9obl/eV9oxmZr53XzeX+GW7HB0gg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875051;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4Y512YEeo/tLtNq0o7wttKYIOTikKoz98E6lh7IvSuE=;
	b=pHNzwrNcqUeJo1qNQzTJ5fMHyWiHd6vMfHX730nW1wpd5EPfZwKrkTAMCyXMe6EEXt6n
	 9hhYdlA/phW2x0oYf9HLJWXyE+wsZkJxudrUHjgiM1GYL7NxjhBTYYhFRRnCaua7qaqcl
	 e/DJkp7Q3CCr6Mlybbvk0ofbVtDThnqcgWZCoJdyH4kQydryL1OlnZeUXZDnMIwNnjoB0
	 AnTu9OUGsAj3n7RRyi5IBTqHMVS6LyWdWpp1pxclXO+0LPKMZSTSxAgQ8vSz6X/JrepUD
	 wJluejpQy1coP9Myz4ZVehbUnCUjmhJaVM0KoCJkfsjkSnIj3B+TYOXE5jp4D0ZGW+w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TfFVB6y+;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1A004F899D2
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:44:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1A004F899D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TfFVB6y+
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A127062704;
	Mon, 21 Dec 2026 17:44:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BEA71F000D9;
	Mon, 21 Dec 2026 17:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875048;
	bh=MjwJJkaywWehVzWA3R8K8gdjURAUbbmIy02au4Dmlso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TfFVB6y+TFMSY1hKE1rnqpyGCgnC32gXhmvqdpTceKyuxyPuj9n5gdzGWItSFq5tm
	 apvPyJUF/cHDuxlvWreDBS4Acwzm5ejqRIL6AwrIuvuAO9mWu4XiTeMRC1ADYOjUq5
	 BF2JD0OzGhsf9uAY53gas1NVr6f58UjMo6uqM+1ZggSViPD/ZzKNAlF5O3LEB7KKky
	 vJw77oLenom+zFKehc0pGrQBItXdzmYqR3FZ/USrCwgtUEHA7/V0XtROO8aNo7Zif4
	 t8Q59gWvrzVA2tQT8PjSsqOA2RM0GOwYNVBTatby8GU59AjFrd4Rgg6U+pIxThOEgC
	 2I+/uSpFCfWtQ==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: codecs: es8389: Move regulator and mclk
 acquisition to the i2c probe
Date: Mon, 21 Dec 2026 12:05:26 -0500
Message-ID: <20261221171316.1184659-1011-sashal@kernel.org>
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
Message-ID-Hash: TSWMHYS2JGGX33GAKKFXNADFMICG2MEF
X-Message-ID-Hash: TSWMHYS2JGGX33GAKKFXNADFMICG2MEF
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TSWMHYS2JGGX33GAKKFXNADFMICG2MEF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Chancel Liu <chancel.liu@nxp.com>

[ Upstream commit 5ef6e7ff52db85556ef1fcca393366dfdd6452f9 ]

component->dev is the underlying i2c device whose devres is only
released on physical device removal, not on ASoC card unbind. Getting
the core regulator supplies and the mclk with devm_*(component->dev, ...)
in the component probe therefore leaks those references on every card
bind/unbind cycle.

Move the devm_regulator_bulk_get() and devm_clk_get_optional() into the
i2c probe so the resources are tied to the physical device lifetime.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-18-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `5ef6e7ff52db8` to the checked-out **Linux v7.3.6** tree. Each
ES8389 card rebind currently acquires fresh regulator consumers and,
when present, another master-clock reference on the same I²C device. The
patch makes those acquisitions once per I²C probe. It applies without
edits, compiles, and passed a mocked callback test covering repeated
binds and probe failures. ES8389 hardware testing remains unverified.

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is `ASoC: codecs: es8389`. The verb is
  *Move*. The stated intent is to give regulator and clock acquisition
  the lifetime of the physical codec.
- **1.2 Record:** The complete trailers are `Signed-off-by: Chancel Liu
  <chancel.liu@nxp.com>`, `Link: https://patch.msgid.link/20260923061305
  .4041197-18-chancel.liu@oss.nxp.com`, and `Signed-off-by: Mark Brown
  <broonie@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers.
- **1.3 Record:** The message identifies card unbind/rebind while the
  I²C codec stays bound as the trigger. The component probe runs again
  while the previous device-managed acquisitions remain live. The
  message gives no affected version, stack trace, or observed audio
  failure. [Original submission](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-18-chancel.liu@oss.nxp.com/)
- **1.4 Record:** The subject describes code movement, but the body
  explicitly identifies a recurring resource leak. The local regulator
  implementation independently confirms how earlier consumer handles are
  lost.

## Phase 2 — Diff analysis

- **2.1 Record:** One file changes, `sound/soc/codecs/es8389.c`, with 18
  insertions and 18 deletions. Only `es8389_probe()` and
  `es8389_i2c_probe()` change.
- **2.2 Record:** Of the four default-context hunks, the first removes
  the component probe’s loop variable. The second removes supply-name
  setup, regulator acquisition, optional-clock acquisition, and their
  diagnostics from that probe. The third adds the loop variable to I²C
  probe. The fourth performs both acquisitions after regmap setup and
  before component registration. Regulator lookup errors now use
  `dev_err_probe()` and propagate from I²C probe. Clock and regulator
  *enablement* still occurs at card probe. [Upstream
  diff](https://git.kernel.org/broonie/sound/c/5ef6e7ff52db)
- **2.3 Record:** This is a resource-lifetime bug. Bulk regulator devres
  stores a pointer to the driver’s `core_supply[]` array. A subsequent
  bulk get clears and repopulates that same array, so older cleanup
  records lose access to the original consumers. Clock devres stores
  each acquired handle separately and retains it until device cleanup.
  Moving the gets prevents both forms of accumulation. [Regulator
  devres](/home/sasha/linux-cve/drivers/regulator/devres.c:241) · [Bulk
  regulator get](/home/sasha/linux-cve/drivers/regulator/core.c:5330) ·
  [Clock devres](/home/sasha/linux-cve/drivers/clk/clk-devres.c:22)
- **2.4 Record:** Both probes use the same device for lookup. The main
  behavior change is the timing of failure or deferral when a provider
  is unavailable. The static-clock fallback and the clock rollback on
  regulator-enable failure are preserved. One limitation matters here:
  the local component remove callback does not disable the regulators
  enabled at card probe. This patch fixes repeated **acquisition**;
  regulator enable-count balancing remains a separate issue. [Codec
  probe and remove](/home/sasha/linux-
  cve/sound/soc/codecs/es8389.c:1059) · [I²C
  shutdown](/home/sasha/linux-cve/sound/soc/codecs/es8389.c:1167)

## Phase 3 — Git history

- **3.1 Record:** Blame and release-tag ancestry place component-scoped
  clock acquisition in the original driver, `0319c26889f79`, first
  released in v6.16. `59e447ca608bf` added component-scoped bulk
  regulator acquisition in v7.0. `8ed3311131077` made the clock optional
  in v7.1. All three commits are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. Inspection of those three
  commits establishes the origin of each affected path independently.
- **3.3 Record:** Local file history includes `c1e01ea350937`, which
  addresses clock enable-count underflow, and `e588e2a1bab05`, which
  reports resume restore errors. Both managed gets remain in component
  probe. The candidate belongs to a multi-codec series.
- **3.4 Record:** Author-filtered history shows Chancel Liu is a
  recurring ASoC contributor, including work on `fsl-asoc-card` and
  `fsl_sai`, and sibling clock-lifetime fixes for ES8328 and RT5640. The
  local ASoC maintainer entry lists Liam Girdwood and Mark Brown.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** No prerequisite was identified. The difference between
  the local ES8389 source and the candidate’s parent is confined to DAI
  format declarations outside the probes. The candidate applies and
  compiles independently.

## Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the commit by patch ID to **v2, patch
  17/21**. It found v1 on September 21 and v2 on September 23. For
  ES8389, v2 removed the unused loop variable flagged by Sashiko. Mark
  Brown acknowledged application of the series upstream. I found no
  ES8389-specific objection or stable nomination in the retrieved
  threads. [v1 patch](https://lore.kernel.org/linux-
  sound/20260921104640.1941554-18-chancel.liu@oss.nxp.com/) · [v2
  changelog](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/) · [Maintainer
  reply](https://lore.kernel.org/linux-
  sound/179016644123.322763.10859857651424691180.b4-ty@b4/)
- **4.2 Record:** `b4 dig -w` confirmed that both ASoC maintainers,
  Jaroslav Kysela, Takashi Iwai, `linux-sound`, and `linux-kernel` were
  among the recipients. Review tags in replies for sibling codecs do not
  establish a review of ES8389.
- **4.3 Record:** The commit links to the patch submission. The cover
  letter says the author observed the lifetime pattern during repeated
  WM8962 card binds and identified ES8389 by code inspection. The author
  explicitly reports no hardware testing for these individual fixes. No
  ES8389 user report or affected-user count was found. [Series cover
  letter](https://lore.kernel.org/linux-
  sound/20260923061305.4041197-1-chancel.liu@oss.nxp.com/)
- **4.4 Record:** Other series members address separate drivers,
  including ES8316 clock acquisition and WM8985 regulator acquisition.
  Patch 17 uses no code introduced by those patches.
- **4.5 Record:** Stable-list searches for ES8389 with the patch subject
  and with rebind/leak terms returned no matching discussion. This
  search result carries no weight in the technical verdict.

## Phase 5 — Code semantics

- **5.1 Record:** The modified callbacks are `es8389_i2c_probe()` and
  `es8389_probe()`. The diff’s neighboring `resume` and `shutdown` hunk
  labels identify context only.
- **5.2 Record:** `i2c_device_probe()` invokes the ES8389 I²C driver’s
  `.probe`. ASoC invokes the separate component `.probe` through
  `snd_soc_component_probe()` from `soc_probe_component()`. The latter
  serves both linked and auxiliary card components. [I²C
  dispatch](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:593) ·
  [ASoC dispatch](/home/sasha/linux-cve/sound/soc/soc-component.c:328)
- **5.3 Record:** I²C probe allocates codec state, initializes regmap,
  and registers the component. Registration passes the I²C device
  through to `snd_soc_component_alloc()`, which assigns `component->dev
  = dev`. Card probe reads `everest,mclk-src`, enables the clock and
  supplies, and initializes the codec. [Component
  registration](/home/sasha/linux-cve/sound/soc/soc-core.c:2796) ·
  [Device assignment](/home/sasha/linux-cve/sound/soc/soc-
  component.c:32)
- **5.4 Record:** `snd_soc_bind_card()` probes link components.
  `snd_soc_unbind_card()` cleans up card resources, invokes component
  removal, and clears the component’s card association. A subsequent
  bind can therefore reach `es8389_probe()` again without a new I²C
  probe. A machine-driver rebind is one administrative route. [Card bind
  and unbind](/home/sasha/linux-cve/sound/soc/soc-core.c:1995) ·
  [Component removal](/home/sasha/linux-cve/sound/soc/soc-core.c:1425)
- **5.5 Record:** The local ES8326 driver already acquires its optional
  MCLK in I²C probe. WM8960 likewise gets its bulk supplies in I²C
  probe. Both provide local examples of the candidate’s placement.
  [ES8326](/home/sasha/linux-cve/sound/soc/codecs/es8326.c:1329) ·
  [WM8960](/home/sasha/linux-cve/sound/soc/codecs/wm8960.c:1458)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports **v7.3.6**, at
  `1a0388846138e`. The Makefile agrees. The two affected gets are
  present at local lines 1072 and 1078. [Local ES8389
  source](/home/sasha/linux-cve/sound/soc/codecs/es8389.c:1072)
- **6.2 Record:** `git apply --check --verbose` accepted all four hunks
  with a nine-line offset. I applied the unmodified patch to a temporary
  copy of the local source and built `sound/soc/codecs/es8389.o` with
  ES8389, I²C regmap, regulators, and common-clock support enabled.
- **6.3 Record:** File-scoped history searches found no equivalent
  handle-lifetime fix. Direct inspection confirms that the local
  component still reacquires both resources.

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** under the requested scale. The changed
  file implements the Everest ES8389 ASoC codec. `CONFIG_SND_SOC_ES8389`
  depends on I²C. [Kconfig](/home/sasha/linux-
  cve/sound/soc/codecs/Kconfig:1314)
- **7.2 Record:** The latest 20 local codec-subsystem commits show
  active maintenance, including fixes for unbind, powerdown GPIOs, and
  clock gating. ES8389’s own history establishes the age of this
  particular bug.

## Phase 8 — Impact and risk

- **8.1 Record:** Exposure is hardware- and configuration-specific. It
  concerns cards using a bound ES8389. A clock-provider reference is
  involved when the optional MCLK exists.
- **8.2 Record:** The trigger is another card bind while the same codec
  I²C driver remains bound. It requires no race. The traced sysfs
  bind/unbind attributes have mode `0200`. I found no unprivileged
  trigger or evidence establishing how often affected systems rebind.
  [Driver bind controls](/home/sasha/linux-cve/drivers/base/bus.c:235)
- **8.3 Record:** **MEDIUM** severity. Repeated binds demonstrably
  accumulate managed acquisitions, and regulator cleanup loses access to
  earlier consumer handles. No ES8389 crash, OOM, data loss, or playback
  failure was verified.
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  removes recurring resource loss for affected devices. Its principal
  risk is earlier provider lookup during I²C probe. The local build and
  mock tests cover that change, including deferral and the absent-clock
  case.

## Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting is the verified ownership
  mismatch, a reachable rebind path, clean application, and successful
  build and callback tests. The limitations are the narrow trigger,
  earlier probe timing, lack of ES8389 hardware results, and the
  separate regulator enable-count issue.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Device identity and release
  paths traced. Patched object built and mocked callbacks passed.
  Hardware unverified. |
  | Fixes a real user-affecting bug | PASS | Rebinding a card reacquires
  resources against the surviving I²C device. |
  | Important issue | PASS | Repeated resource loss, including
  overwritten regulator consumer handles. |
  | Small and contained | PASS | One driver, two callbacks, +18/−18. |
  | No new features or APIs | PASS | Uses the same supply names, clock
  name, and existing APIs. |
  | Applies to this tree | PASS | All hunks applied without edits and
  the patched driver compiled. |

- **9.3 Record:** No exception is needed. This qualifies as a resource-
  leak fix.
- **9.4 Record:** The verified acquisition leak and low-risk, standalone
  correction justify backporting to this checkout.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git describe HEAD`, `git rev-parse
HEAD`, and the Makefile. Located the exact subject in path-limited
upstream history and checked the full commit message and trailers. |
| 2 | Inspected `git show`, the diff statistics, both probes, component
remove, I²C shutdown, regulator bulk get/free, clock devres, and driver-
core cleanup. Confirmed the array reuse and the distinction between
acquisition and enablement. |
| 3 | Blamed the affected lines, inspected the introducing commits, and
checked ancestry against adjacent release tags and local `HEAD`.
Reviewed file- and author-scoped logs, later upstream file history, and
the parent-to-local diff. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the v1 and v2
discussions and searched the stable archive. Direct web access failed
and direct HTTP returned 403. `b4` retrieved the messages. Initial
archive-library calls failed during configuration setup and succeeded
after initialization. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace I²C dispatch, component registration, card bind/unbind, device
cleanup, and sibling drivers. |
| 6 | Dry-applied the upstream diff, applied it to a scratch copy, and
built the patched object. `nm` confirmed references to the real
regulator and optional-clock APIs in that build. |
| 7 | Checked `Kconfig`, the codec Makefile, `MAINTAINERS`, the ES8389
binding, and the 20 most recent codec-subsystem commits. |
| 8 | Ran the patched probe/remove callback bodies against mocked
providers. Three binds each with MCLK present and absent produced one
bulk get and one optional-clock lookup per I²C probe. Separate tests
passed for regulator deferral, clock deferral, and clock rollback after
regulator-enable failure. Temporary inode exhaustion interrupted the
first harness attempt. The rerun passed and both scratch directories
were removed. |
| 9 | Checked each criterion against the local rules. **Unverified:**
ES8389 behavior on physical hardware, field frequency, and user count.
None is assumed in the verdict. |

**YES**

 sound/soc/codecs/es8389.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 7d6d47e3065bf..fcf5db7bfcdfd 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1058,7 +1058,7 @@ static int es8389_resume(struct snd_soc_component *component)
 
 static int es8389_probe(struct snd_soc_component *component)
 {
-	int ret, i;
+	int ret;
 	struct es8389_private *es8389 = snd_soc_component_get_drvdata(component);
 
 	ret = device_property_read_u8(component->dev, "everest,mclk-src", &es8389->mclk_src);
@@ -1067,22 +1067,6 @@ static int es8389_probe(struct snd_soc_component *component)
 		es8389->mclk_src = ES8389_MCLK_SOURCE;
 	}
 
-	for (i = 0; i < ARRAY_SIZE(es8389_core_supplies); i++)
-		es8389->core_supply[i].supply = es8389_core_supplies[i];
-	ret = devm_regulator_bulk_get(component->dev, ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
-	if (ret) {
-		dev_err(component->dev, "Failed to request core supplies %d\n", ret);
-		return ret;
-	}
-
-	es8389->mclk = devm_clk_get_optional(component->dev, "mclk");
-	if (IS_ERR(es8389->mclk))
-		return dev_err_probe(component->dev, PTR_ERR(es8389->mclk),
-			"ES8389 is unable to get mclk\n");
-
-	if (!es8389->mclk)
-		dev_err(component->dev, "%s, assuming static mclk\n", __func__);
-
 	ret = clk_prepare_enable(es8389->mclk);
 	if (ret) {
 		dev_err(component->dev, "%s, unable to enable mclk\n", __func__);
@@ -1170,7 +1154,7 @@ static void es8389_i2c_shutdown(struct i2c_client *i2c)
 static int es8389_i2c_probe(struct i2c_client *i2c_client)
 {
 	struct es8389_private *es8389;
-	int ret;
+	int ret, i;
 
 	es8389 = devm_kzalloc(&i2c_client->dev, sizeof(*es8389), GFP_KERNEL);
 	if (es8389 == NULL)
@@ -1182,6 +1166,22 @@ static int es8389_i2c_probe(struct i2c_client *i2c_client)
 		return dev_err_probe(&i2c_client->dev, PTR_ERR(es8389->regmap),
 			"regmap_init() failed\n");
 
+	for (i = 0; i < ARRAY_SIZE(es8389_core_supplies); i++)
+		es8389->core_supply[i].supply = es8389_core_supplies[i];
+	ret = devm_regulator_bulk_get(&i2c_client->dev, ARRAY_SIZE(es8389_core_supplies),
+				      es8389->core_supply);
+	if (ret)
+		return dev_err_probe(&i2c_client->dev, ret,
+				     "Failed to request core supplies\n");
+
+	es8389->mclk = devm_clk_get_optional(&i2c_client->dev, "mclk");
+	if (IS_ERR(es8389->mclk))
+		return dev_err_probe(&i2c_client->dev, PTR_ERR(es8389->mclk),
+				     "ES8389 is unable to get mclk\n");
+
+	if (!es8389->mclk)
+		dev_err(&i2c_client->dev, "%s, assuming static mclk\n", __func__);
+
 	ret =  devm_snd_soc_register_component(&i2c_client->dev,
 			&soc_codec_dev_es8389,
 			&es8389_dai,
-- 
2.53.0

