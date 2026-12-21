Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5E5609DFBA
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=AS5bkzWo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PyGdx3AI
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 36E1D60228;
	Mon, 21 Dec 2026 18:32:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 36E1D60228
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874386;
	bh=/knGUO9pWNuoKw1pnbnT0tsJZEgwlk8ziDTvx/Kpw04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=AS5bkzWojG707nQgjoaJsvqscflt+MmbP0B9BH61XFjJJMNAMEz8+QaeZrqtj0BRW
	 9idILrmelWeCfz4J8dtJbBnnYRGC1it9BoBvqNOwYVxlEdsNTEXJeZaTUtMknTLOcK
	 2D9kaU1MIhfl3DE0hJZhB64EZ+3K5m5AgRnykLvw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 620C4F897D9; Mon, 21 Dec 2026 18:27:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DD603F897CC;
	Mon, 21 Dec 2026 18:27:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DEB82F806ED; Mon, 21 Dec 2026 18:27:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874056;
	b=RetDNWl8wj0ytnkAsdoLpjtL/4pubdZcI5gHES909iHSOq5ZCmTvoEsPt4FTXpxS8Ywz
	 uwH8FZ/i9tbGK3Lv/g7JzAdshltud5N8HhPH9DP4OIp50qKS3P8aUkiRdilvvB0v928zf
	 EIy6pIp1flp7eBFNuLwBeU1K9SLoaSq+qJchKFn9GwWEWvE3iCACxI2LXNe/BeiT74FzO
	 FYvKmD50CZJgDp62+WsXoFXJwf4mJiC+M9cV2m7gjke+hj+Fr0XLGXBXr/+UI1JwKn7gC
	 E3HMMMPUUvQAr/t8mSvqovKlt383iA0JkkkYzvVR+cd17ww5omMDOib39Bs5qWmqEiQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874056;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/knGUO9pWNuoKw1pnbnT0tsJZEgwlk8ziDTvx/Kpw04=;
	b=Tf0XfugHJ0AF3+U7NuQFdDBxL9uuc0bERaMaFinFDVIDfuiZj+FS7f9SaGw9Wy1axNMv
	 kyFMPZ8eyWB4qZ2K3sc13xLel7ptQl+hT/tnOEBDEHQgcY96cEKWH0QuwNN9vRkKZHfZP
	 SRY/OjNAOBuBmYjYbr4ncfk/srmo/hCO595gxg6BIMwqHdZ5FENrgdL+tyXdB13246HAW
	 iF0eAL+WlD2BAtaLiBUuK14qmGvz8LI1z1CQ+7QgUrGOXkHR3QldS8fihLIiwJ4KX8oG0
	 KTxDENDuBN2+5sYl5idnm8RpdqjoiyugmPxfiZYIWzBUxeEV/ywVdF7hPCcthy4c2Lg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=PyGdx3AI;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8EBDFF8976C
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:27:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8EBDFF8976C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=PyGdx3AI
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9717662264;
	Mon, 21 Dec 2026 17:27:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A001F008B4;
	Mon, 21 Dec 2026 17:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874054;
	bh=L9zHLM/1tUmRRHwQY6JWEiPrOZOfU0szP3IQiaJh9ss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PyGdx3AIk3/qEhq0byM9wOxaEeD2P8GfDkRLaoOkuvrfYGbLptdaJcP/OgYWR6hT/
	 MBiwtXQjijfB1TRwBssuspS71sShZSISpJgaZYFysUlbgCH1Oh77TOFwYPW0TuY4Qt
	 y2Nr7KkMrgfxLeRQ6UrZ8u0T1JWwwnImb3v24+hJDdVH+UYpc4/IGDHM0y7jXYn6Gj
	 iJGkwSwy7P5wiYmmHwjo1MNxjEAqDYS+vfvIhgw0tdijc29sEXgAT7TJltLZ1hnStr
	 ma9wX0toSTng4qOfm1EP0c+BVTEPFSesx7Lr+umtndl7nj75xWBbzz9h8an32tSrGm
	 0zwK0PnFau/SA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Chancel Liu <chancel.liu@nxp.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oder_chiou@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ASoC: codecs: rt5514-spi: Free the DSP
 context on component remove
Date: Mon, 21 Dec 2026 11:56:09 -0500
Message-ID: <20261221171316.1184659-454-sashal@kernel.org>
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
Message-ID-Hash: NU7BTA33J3E375UBNKN6VQDZRWWJWJAY
X-Message-ID-Hash: NU7BTA33J3E375UBNKN6VQDZRWWJWJAY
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NU7BTA33J3E375UBNKN6VQDZRWWJWJAY/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Chancel Liu <chancel.liu@nxp.com>

[ Upstream commit 3943b84e063f036ce919effa834a51d582812b9f ]

component->dev is the underlying SPI bus device, whose devres lifetime
follows the physical device's probe/remove rather than the ASoC card's
bind/unbind. The rt5514_dsp context was allocated in
rt5514_spi_pcm_probe() via devm_kzalloc(component->dev, ...) and its
delayed work and wakeup source were never torn down on component remove,
so the context leaked and the pending copy work / wakeup source were
left dangling on every card bind/unbind cycle.

Allocate the context with plain kzalloc() and add a component .remove
callback that cancels the copy work, undoes device_init_wakeup(),
destroys the mutex and frees the context.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
Link: https://patch.msgid.link/20260923061305.4041197-22-chancel.liu@oss.nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3943b84e063f` to the checked-out Linux v7.3.6 tree.** When
an ASoC card is unbound while its RT5514 SPI device stays bound, the
driver retains the old DSP context and its non-shared IRQ. On the next
card bind, the IRQ core returns `-EBUSY`. Component probe still
succeeds, but the interrupt handler belongs to the previous context. The
patch fixes that concrete rebind failure, applies without adjustment,
and compiles for arm64. [Local driver](/home/sasha/linux-
cve/sound/soc/codecs/rt5514-spi.c:255) · [IRQ sharing
check](/home/sasha/linux-cve/kernel/irq/manage.c:1635)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **ASoC / codecs / rt5514-spi**. The action verb is **Free**. The
stated intent is to release the DSP context on component removal. |
| 1.2 | `Signed-off-by: Chancel Liu <chancel.liu@nxp.com>` and `Signed-
off-by: Mark Brown <broonie@kernel.org>`. The third trailer is the
submission `Link`. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or stable `Cc` trailers. [Submission](https:/
/patch.msgid.link/20260923061305.4041197-22-chancel.liu@oss.nxp.com) |
| 1.3 | The author describes an allocation made at card bind whose
devres owner is the longer-lived SPI device. Card removal lacks matching
cleanup for the context, delayed work, and wakeup state. The message
gives no affected version, crash trace, or RT5514 hardware result. |
| 1.4 | This is an explicit resource-lifetime fix. The diff reveals an
additional functional consequence beyond the memory leak: the old IRQ
registration prevents the rebound component from registering its own
handler. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `sound/soc/codecs/rt5514-spi.c` is the only file changed,
**+29/−8**. The patch changes `rt5514_spi_pcm_probe()`, adds
`rt5514_spi_pcm_remove()`, and updates the private context and component
callback table. |
| 2.2 | **Hunk 1** adds an `irq` field. **Hunk 2** replaces device-
managed allocation with zeroed `kzalloc_obj()`. **Hunk 3** requests the
IRQ explicitly, records it only on success, and adds teardown. Teardown
clears drvdata, frees an acquired IRQ, disables wakeup, drains delayed
work, destroys the mutex, and frees the context. **Hunk 4** registers
`.remove`. |
| 2.3 | The bug is a mismatch between resource ownership and callback
lifetime. Each successful component probe allocates another context. If
an IRQ was acquired, the SPI device retains that registration across
card unbind. Its handler receives the old context as its `dev_id`. |
| 2.4 | The teardown order is sound for the IRQ and worker. `free_irq()`
waits for the handler, then `cancel_delayed_work_sync()` drains work
before the mutex or context is freed. A failed IRQ request leaves the
saved IRQ zero, so removal skips IRQ and wakeup teardown. Probe retains
its existing success return in that case. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and introducing diffs trace the allocation to
`6eebf35b0e4a` in v4.8, the managed IRQ to `173f4612690a` in v4.14,
wakeup enablement after IRQ success to `20220945b1a8` in v4.15, and the
present component-probe form to `9fe3b2bac02c` in v4.17. All four are
ancestors of local `HEAD`. |
| 3.2 | No `Fixes:` target was supplied. The introducing diffs and
release-tag ancestry checks establish provenance independently. |
| 3.3 | Recent file history includes mutex-guard conversion
`ed2e18138f18` and PCM callback renaming `a1f956d85199`. Neither
supplies component teardown. The candidate is patch 21 of a series, with
a standalone change to this file. |
| 3.4 | Chancel Liu has prior codec contributions, including
`3ca507bf9961` and `3158f585f4f2`. The listed Realtek codec maintainer
is Oder Chiou. Mark Brown and Liam Girdwood are listed ASoC maintainers.
[Realtek entry](/home/sasha/linux-cve/MAINTAINERS:22991) · [ASoC
entry](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 | No prerequisite was identified. The local driver is byte-for-
byte identical to the candidate’s parent version of the file. The local
allocation, IRQ, workqueue, wakeup, and component APIs compiled the
patch directly. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v2 by patch ID and found v1 and v2. Mark Brown
pointed out that v1 made IRQ-request failure fatal. Liu agreed to retain
the original behavior, and v2 does so. No later revision or outstanding
objection to this patch was found in the retrieved threads. [Review
exchange](https://lists.openwall.net/linux-kernel/2026/09/22/278) · [v2
patch](https://lists.openwall.net/linux-kernel/2026/09/23/614) |
| 4.2 | `b4 dig -w` confirmed that Brown, Girdwood, Chiou, Jaroslav
Kysela, Takashi Iwai, Charles Keepax, and Cezary Rojewski were among the
recipients, along with `linux-sound` and `linux-kernel`. Brown provided
substantive v1 feedback. No formal review or test trailer for this patch
was found. |
| 4.3 | The author explicitly says the RT5514 finding came from code
analysis. Repeated card rebinds verified the broader lifetime problem on
**WM8962**. An RT5514 hardware reproduction and affected-user count
remain unverified. [Author’s cover
letter](https://lists.openwall.net/linux-kernel/2026/09/23/611) |
| 4.4 | The 21 patches address resource lifetimes in individual codecs.
Patch 11 changes the RT5514 **I²C** clock path, and patch 18 changes the
RT5677 SPI driver. Neither is required to apply or compile patch 21. |
| 4.5 | The retrieved review threads contained no stable nomination or
stable-specific objection for this patch. A stable-list search returned
release-announcement threads. Narrower archive searches were
inconclusive, so an exhaustive absence of prior discussion is
unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The affected callbacks are `rt5514_spi_pcm_probe()` and the new
`rt5514_spi_pcm_remove()`. The SPI bus probe registers their component
against `&spi->dev`. [SPI probe](/home/sasha/linux-
cve/sound/soc/codecs/rt5514-spi.c:439) |
| 5.2 | Card bind reaches the driver through
`soc_probe_link_components()` → `soc_probe_component()` →
`snd_soc_component_probe()`. Unbind reaches `.remove` through
`soc_cleanup_card_resources()` → `soc_remove_link_components()` →
`soc_remove_component()` → `snd_soc_component_remove()`. The core also
calls remove when later initialization fails after a successful
component probe. [ASoC probe and unwind](/home/sasha/linux-
cve/sound/soc/soc-core.c:1442) |
| 5.3 | The threaded IRQ, PCM `hw_params`, and SPI resume can call
`rt5514_schedule_copy()`. The worker can reschedule itself. PCM
`hw_free` clears the substream and cancels work, but it releases neither
the IRQ nor the context. Resume checks device drvdata before using it.
[Scheduling paths](/home/sasha/linux-
cve/sound/soc/codecs/rt5514-spi.c:152) · [Resume](/home/sasha/linux-
cve/sound/soc/codecs/rt5514-spi.c:466) |
| 5.4 | An administrative machine-driver unbind reaches card teardown
while the separate SPI device can remain bound. ASoC disconnects the
ALSA card and waits for open files before removing components. Its
generic work flush covers `rtd->delayed_work` and does not drain the
codec’s private `copy_work`. [Card cleanup](/home/sasha/linux-
cve/sound/soc/soc-core.c:1944) · [Runtime work flush](/home/sasha/linux-
cve/sound/soc/soc-core.c:612) |
| 5.5 | The local RT5677 SPI sibling also allocates DSP state in
component probe with `devm_kzalloc()`. The series addresses it
separately in `57d1e55c7b5a`. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
local probe contains both managed acquisitions, and the local callback
table has no `.remove`. [Local callback table](/home/sasha/linux-
cve/sound/soc/codecs/rt5514-spi.c:294) |
| 6.2 | **Clean application.** `git apply --check` passed. Applying the
patch to an isolated copy produced blob `bcc2ff28b1253`, exactly
matching the candidate. The patched driver object compiled with arm64
`defconfig`, `CONFIG_SND_SOC_RT5514_SPI=m`, and `CONFIG_PM_SLEEP=y`. |
| 6.3 | File history and direct inspection found no equivalent fix.
Earlier changes to wakeup initialization, resume scheduling, and mutex
usage leave the old IRQ and context owned by the SPI device. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL**, limited to the Realtek RT5514 SPI DSP capture
component. A concrete in-tree consumer is the Rockchip RK3399 Gru
machine driver’s “Wake on Voice” link. [Machine-driver
link](/home/sasha/linux-cve/sound/soc/rockchip/rk3399_gru_sound.c:380) |
| 7.2 | The latest 20 local codec-directory commits show active
maintenance, including unbind and power-management fixes. The RT5514 SPI
file’s own history shows that the faulty ownership spans multiple
releases. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are those with a card using the RT5514 SPI
component. Context retention occurs with or without an IRQ. Loss of IRQ-
driven operation on rebind requires a previously successful IRQ request.
|
| 8.2 | The trigger is card teardown and rebind while the SPI driver
stays attached. It requires no narrow timing window. The verified manual
bind/unbind controls have mode `0200`. No ordinary unprivileged PCM
operation was identified that initiates card rebind. Deployment
frequency is unknown. [Driver controls](/home/sasha/linux-
cve/drivers/base/bus.c:235) |
| 8.3 | **MEDIUM severity** for this driver. Contexts accumulate until
SPI detach, wakeup enablement can outlive the card, and the new DSP
context cannot receive the old handler’s IRQ-driven copy notifications.
Since PCM `hw_free` already cancels work, the evidence does not
establish pending work on every unbind. No crash or security impact is
needed for the decision. |
| 8.4 | **High benefit for affected rebinds, low backport risk.** The
patch restores IRQ ownership, releases each per-bind allocation,
preserves optional-IRQ probe behavior, and changes no userspace
interface. Physical interrupt delivery and suspend/resume on RT5514
hardware remain untested. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the
deterministic exclusive-IRQ conflict on this exact tree. The retained
memory, clean application, maintainer-reviewed error-path behavior, and
successful checks reinforce the case. The principal limitations are
hardware-specific scope and the lack of an RT5514 runtime result or
field-frequency data.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Ownership and teardown order
checked in source. The patched arm64 object compiled. A host test of the
actual patched callbacks with mocked kernel services passed allocation-
failure, absent-IRQ, failed-IRQ, and successful-IRQ cases, including
repeated probe/remove. |
| Fixes a real user-affecting bug | **PASS** | The old non-shared IRQ
prevents the new context from registering its handler. |
| Important issue | **PASS** | Functional loss of IRQ-driven DSP capture
after rebind, plus repeated resource retention. |
| Small and contained | **PASS** | One driver, +29/−8, with one private
field and a paired remove callback. |
| No new feature or API | **PASS** | The change uses existing component
and kernel resource-management APIs. |
| Applies to the local tree | **PASS** | Exact parent blob, clean apply,
matching result blob, successful object build. |

**9.3 Record:** No exception category is needed. This is a driver
correctness fix.

**9.4 Record:** The verified rebind failure and the contained, tested
ownership change justify inclusion in v7.3.6.

### Verification

- **Phase 1:** Located the exact subject in path-limited history, then
  checked the original commit body, author, committer, and trailers with
  `git show`.
- **Phase 2:** Checked `git show --numstat` and every diff hunk against
  the full local driver. Read the implementations of `free_irq()`,
  synchronous delayed-work cancellation, and wakeup disable.
- **Phase 3:** Ran line-limited `git blame`, inspected introducing
  diffs, and checked ancestry against `HEAD` and adjacent historical
  release tags. Inspected path-limited file, author, and function
  histories and the local `MAINTAINERS` entries.
- **Phase 4:** Ran `b4 dig` with the default, `-a`, `-w`, and `-m`
  modes. Read both revision threads, the cover letter, and the linked
  earlier codec series. Direct Lore web requests failed, and some
  recipient lookups returned HTTP 503. The retrieved mailboxes and list
  mirror supplied the patch and review exchange. The broader stable-list
  query returned release threads; narrower queries returned HTTP 404.
  Exhaustive stable-list coverage is **unverified**.
- **Phase 5:** Semcode was unavailable. Traced callers and callees in
  the local ASoC core, ALSA disconnect path, SPI driver, device core,
  IRQ core, and workqueue source. Checked the sibling RT5677 diff.
- **Phase 6:** Checked `git describe`, `HEAD`, Makefile version fields,
  source blob IDs, file history, and `git apply --check`. Verified the
  patched object is AArch64 and contains both component callbacks. The
  tracked driver remained unchanged.
- **Phase 7:** Checked codec Kconfig and Kbuild entries, the Gru
  machine-driver link, and the latest 20 path-limited codec commits.
- **Phase 8:** Checked sysfs control permissions, the IRQ mismatch
  return, the handler’s context argument, and the PCM work-cancellation
  path. RT5514 hardware behavior and the number of affected users are
  **unverified**.
- **Phase 9:** Compared the results with the local stable rules. The
  callback test checked acquisition, conditional release, teardown
  ordering, and zero outstanding mock resources after each remove. It
  did not exercise hardware or concurrent kernel execution. [Stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:6)

**YES**

 sound/soc/codecs/rt5514-spi.c | 37 +++++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/sound/soc/codecs/rt5514-spi.c b/sound/soc/codecs/rt5514-spi.c
index 91290bfe8daac..bcc2ff28b1253 100644
--- a/sound/soc/codecs/rt5514-spi.c
+++ b/sound/soc/codecs/rt5514-spi.c
@@ -43,6 +43,7 @@ struct rt5514_dsp {
 	struct snd_pcm_substream *substream;
 	unsigned int buf_base, buf_limit, buf_rp;
 	size_t buf_size, get_size, dma_offset;
+	int irq;
 };
 
 static const struct snd_pcm_hardware rt5514_spi_pcm_hardware = {
@@ -257,8 +258,7 @@ static int rt5514_spi_pcm_probe(struct snd_soc_component *component)
 	struct rt5514_dsp *rt5514_dsp;
 	int ret;
 
-	rt5514_dsp = devm_kzalloc(component->dev, sizeof(*rt5514_dsp),
-			GFP_KERNEL);
+	rt5514_dsp = kzalloc_obj(*rt5514_dsp);
 	if (!rt5514_dsp)
 		return -ENOMEM;
 
@@ -268,21 +268,41 @@ static int rt5514_spi_pcm_probe(struct snd_soc_component *component)
 	snd_soc_component_set_drvdata(component, rt5514_dsp);
 
 	if (rt5514_spi->irq) {
-		ret = devm_request_threaded_irq(&rt5514_spi->dev,
-			rt5514_spi->irq, NULL, rt5514_spi_irq,
-			IRQF_TRIGGER_RISING | IRQF_ONESHOT, "rt5514-spi",
-			rt5514_dsp);
-		if (ret)
+		ret = request_threaded_irq(rt5514_spi->irq, NULL,
+					   rt5514_spi_irq,
+					   IRQF_TRIGGER_RISING | IRQF_ONESHOT,
+					   "rt5514-spi", rt5514_dsp);
+		if (ret) {
 			dev_err(&rt5514_spi->dev,
 				"%s Failed to request IRQ: %d\n", __func__,
 				ret);
-		else
+		} else {
+			rt5514_dsp->irq = rt5514_spi->irq;
 			device_init_wakeup(rt5514_dsp->dev, true);
+		}
 	}
 
 	return 0;
 }
 
+static void rt5514_spi_pcm_remove(struct snd_soc_component *component)
+{
+	struct rt5514_dsp *rt5514_dsp =
+		snd_soc_component_get_drvdata(component);
+
+	snd_soc_component_set_drvdata(component, NULL);
+
+	if (rt5514_dsp->irq) {
+		free_irq(rt5514_dsp->irq, rt5514_dsp);
+		device_init_wakeup(rt5514_dsp->dev, false);
+	}
+
+	cancel_delayed_work_sync(&rt5514_dsp->copy_work);
+
+	mutex_destroy(&rt5514_dsp->dma_lock);
+	kfree(rt5514_dsp);
+}
+
 static int rt5514_spi_pcm_new(struct snd_soc_component *component,
 			      struct snd_soc_pcm_runtime *rtd)
 {
@@ -294,6 +314,7 @@ static int rt5514_spi_pcm_new(struct snd_soc_component *component,
 static const struct snd_soc_component_driver rt5514_spi_component = {
 	.name			= DRV_NAME,
 	.probe			= rt5514_spi_pcm_probe,
+	.remove			= rt5514_spi_pcm_remove,
 	.open			= rt5514_spi_pcm_open,
 	.hw_params		= rt5514_spi_hw_params,
 	.hw_free		= rt5514_spi_hw_free,
-- 
2.53.0

