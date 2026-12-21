Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0284606A6B6
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ucPcBEo8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOShB6Fs
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3F5C2606B6;
	Mon, 21 Dec 2026 18:54:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3F5C2606B6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875666;
	bh=hpn1eTy9pMVUe9lzm4iVJ+iLQn1GXlKBWQUsToYUwDM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ucPcBEo8Q0gFSTaRaZSbcCVzr8QmQkct5Ma6P283ffQc+Dz1Po4I1nCn2T+jF1QrA
	 oocf8eBBCszJhfTmHrdmRJg0jpSPGX3YSSXgrYxV3Ynrnkvcz1fAOfHRT5+e67+EdH
	 3d0fVE9qEeK7QyTVBTo+pXCkVBXDTESTZG7U4X1I=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BC87EF899DE; Mon, 21 Dec 2026 18:42:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8077CF89AF6;
	Mon, 21 Dec 2026 18:42:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0120AF80680; Mon, 21 Dec 2026 18:42:47 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874966;
	b=nfdMfsZU4lvBE0qTzXU2afge5peSGTEbORaUK2Yai9dlR1MAbvZHi8pxA5S6/+l4aCP1
	 3haDhXTq7zqsUqmHAzucgHC/9pfPfDiOxaaIdBg0lD+jUQlP/R3KColsgj505pLZXkiFF
	 r6bJoXDCfyZRVCqQKr6dlr0urjCkJ7NyoOcd2SIc6O73tYRNRqd3rnjsYY2+ga9gGLcYf
	 G6REV7VXQJnAkpKf4SDUw0mKQkxwHl36MlZ+548XFyh3MIS7fBVBngQLReOHBs2VcDDVQ
	 hyIpIpA9Z3lXoCwRSoccQObwHSRbJcFYR5bDYfCnLi6wInIo2v99ngsBMwPcPrGnWVQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874966;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hpn1eTy9pMVUe9lzm4iVJ+iLQn1GXlKBWQUsToYUwDM=;
	b=afEoxMU2yLEr2bT4HdvKBYD7u3e639Ty1mEKxYBBQAAA4mgLulYd37nIK2AkP9U4ipnI
	 yMGJ8fRrUkZRLC9Sq1405D80H6SBfkMRxAGj+3feSyKgSAjp9SkbSqXRKTKJES3VzEZU/
	 yGQq35eHGyoyGMxrf97gpIGmrE/R7y5fq3MNvnK8gTklk2Ge+8OPjYJWXL24e0YiZ2Q25
	 s2c6bX00qopFYganLMR4PyRa25OW3MZ466xi4QwwJNntHrfPU1h7zzwFKBy3lvoPeIOPk
	 VSGj1iDDuUaLHAHVZp4MQPkRpONXW/+PfH17KXpfuoXUEJPJjoqqDh9+S3unjRzLcvA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HOShB6Fs;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DC77DF8060B
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:42:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DC77DF8060B
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HOShB6Fs
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7D5C626A1;
	Mon, 21 Dec 2026 17:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75321F000DE;
	Mon, 21 Dec 2026 17:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874963;
	bh=O/Ci0CYVLkTJzWvfVEQobD9jHfs1g+HFU5kP4pUp7sA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HOShB6FsgSVYCPsbjhSUQN/0/InWmHTxg+gN642kVNZi7MooO2un1zrOphUyj0VII
	 96R3ThAQdchmmmXSbDzYTWBISYnYobjwdA176g+aKQeh5LMuJNFbNSj2SbNdR9TpnO
	 D0xiUmqT4UhCmvP5G1wT+JXHRzJnbqlMqWPdimfY46yyeruSoxotXGRLs+i8jHPI6t
	 mWf17bKoYfytjRujpvtVATYzx8BYxR6Me4+Vw7Pte1IO9Nci5v5VhG8PCYAL7EmY35
	 Sydy5u+p9KvDLWCGrsA5qMeAt0JklvCUX80ABeRf1PDv+ObseQTUXhJ790rMHEZ+eg
	 4j3Jz1sEJ5++w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: pcmtest: Use
 platform_device_register_simple()
Date: Mon, 21 Dec 2026 12:04:38 -0500
Message-ID: <20261221171316.1184659-963-sashal@kernel.org>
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
Message-ID-Hash: C3X72OJI2LD5EDE7OD552A7SMHUT3QI2
X-Message-ID-Hash: C3X72OJI2LD5EDE7OD552A7SMHUT3QI2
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/C3X72OJI2LD5EDE7OD552A7SMHUT3QI2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit 7973a5fb95d106369b8e77ac88c38136b2aeb865 ]

It's more standard for this kind of device that doesn't need any
special handling.  This allows us to delete the stub release callback.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261007172533.14667-4-tiwai@suse.de
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7973a5fb95d1` to the checked-out v7.3.6 tree, with one
adjustment: pass platform device ID `0` to preserve `pcmtest.0`.** The
commit fixes a missing reference drop on failed registration. It also
moves the device and its release callback out of module-owned storage,
which matters when final device cleanup runs after module unload. The
upstream ID `-1` would unnecessarily rename the device in sysfs. [Local
registration path](/home/sasha/linux-cve/sound/drivers/pcmtest.c:732) ·
[Platform device naming](/home/sasha/linux-
cve/drivers/base/platform.c:785)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ALSA: pcmtest:` · **Use** · Convert the virtual sound
card to `platform_device_register_simple()`. |
| 1.2 Tags | `Signed-off-by: Takashi Iwai <tiwai@suse.de>` and `Link:
https://patch.msgid.link/20261007172533.14667-4-tiwai@suse.de` are the
complete trailers. There are no reporter, tester, reviewer,
acknowledgment, `Fixes`, or stable trailers. |
| 1.3 Body | Iwai describes standardizing device registration and
removing an empty release callback. The message gives no symptom,
affected version, crash trace, or test result. |
| 1.4 Hidden fix | The conversion changes who owns the device until its
last reference is dropped. It also selects a registration helper that
balances the initial reference on failure. Both differences are
verifiable in v7.3.6. [Old registration contract](/home/sasha/linux-
cve/drivers/base/platform.c:888) · [New helper’s error
path](/home/sasha/linux-cve/drivers/base/platform.c:970) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/drivers/pcmtest.c`, **10 insertions
and 13 deletions**. Four hunks cover the release callback, declarations,
`mod_init()`, and `mod_exit()`. |
| 2.2 Before and after | **Hunk 1** removes the empty callback. **Hunk
2** replaces the static device object with a pointer and shares the
driver-name constant. **Hunk 3** registers a core-allocated device,
propagates `PTR_ERR()` on failure, and unregisters the returned pointer
if driver registration fails. **Hunk 4** uses that pointer at module
exit. |
| 2.3 Mechanism | The old `platform_device_register()` initializes a
reference even when adding the device fails. pcmtest then cleans up
debugfs and its pattern buffers but skips `platform_device_put()`. The
new helper drops that reference. On successful registration, the
platform core owns the allocated device, a copy of its name, and its
release function through final cleanup. [Driver
unwind](/home/sasha/linux-cve/sound/drivers/pcmtest.c:729) · [Platform
allocation](/home/sasha/linux-cve/drivers/base/platform.c:630) |
| 2.4 Quality and risk | The ownership change is contained. The
compatibility issue is the ID: the old static initializer gives it `0`,
producing `pcmtest.0`. Upstream passes `-1`, producing `pcmtest`. The
bus uses that name for its sysfs link. Passing `0` preserves the path
and both lifetime fixes. [Naming switch](/home/sasha/linux-
cve/drivers/base/platform.c:785) · [Bus link
creation](/home/sasha/linux-cve/drivers/base/bus.c:583) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `315a3d57c64c` introduced the static device, empty release
callback, and registration call with the original driver. It first
appeared in the v6.5 development cycle and is an ancestor of this
checkout. |
| 3.2 Fixes target | The candidate has no `Fixes:` target.
Independently, `4ff036f95238` identified the same missing put and added
it. `2724fbc90e5c` reverted that change while the maintainer pursued a
driver-core solution. The local core still explicitly requires the
caller to drop the reference. |
| 3.3 Related history | `d5d5f80416a3` fixed debugfs and pattern-buffer
unwind. `67285ef93662` fixed a sound-card leak in `pcmtst_probe()`.
Those fixes cover different resources. |
| 3.4 Author | `MAINTAINERS` lists Takashi Iwai as a sound subsystem
maintainer and Ivan Orlov as the pcmtest maintainer. Iwai’s local
history includes both the pcmtest probe-leak and PCM-pointer fixes.
[Sound maintainers](/home/sasha/linux-cve/MAINTAINERS:25610) · [pcmtest
maintainer](/home/sasha/linux-cve/MAINTAINERS:29087) |
| 3.5 Prerequisites | The helper and error-pointer APIs exist locally.
All four hunks apply, and the patched driver compiles against this tree
without importing another series member. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched **v3 3/7** by patch
ID. The cover letter says patch 3 was added in v2 as a simplification.
Its v2 and v3 diffs have identical patch IDs. The retrieved replies
discuss patch 7. I found no objection, test report, or stable nomination
for patch 3 in those threads. [Submission](https://lore.kernel.org/all/2
0261007172533.14667-4-tiwai@suse.de/) · [Revision history](https://lore.
kernel.org/all/20261007172533.14667-1-tiwai@suse.de/) |
| 4.2 Participants | `b4 dig -w` listed Iwai, `linux-
sound@vger.kernel.org`, and `linux-kernel@vger.kernel.org`. The
retrieved discussion establishes no independent review of this patch. |
| 4.3 Bug report | In April, Guangshuo Li reported the registration
reference leak from static analysis and manual review. Iwai’s replies
explain the subsequent revert. I found no runtime incident or affected-
user count in that thread. [Original report and discussion](https://lore
.kernel.org/all/20260415193138.3861297-1-lgs201920130244@gmail.com/) |
| 4.4 Series | Patch 2 fixes the separate `snd_card` probe leak. Its
reporter and evidence belong to patch 2. The cover letter explicitly
distinguishes the two changes. [Patch
2](https://lore.kernel.org/all/20261007172533.14667-3-tiwai@suse.de/) |
| 4.5 Stable history | The stable archive returned correspondence about
the earlier missing-put fix. The candidate-subject query returned no
match. Some archive requests failed, so an exhaustive absence of later
discussion is unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `mod_init()` and `mod_exit()` change.
`pcmtst_pdev_release()` is removed. No PCM operation or probe function
body changes. |
| 5.2 Callers | `module_init()` and `module_exit()` register the
lifecycle entry points. The device core calls the old callback through
`dev->release`. [Lifecycle declarations](/home/sasha/linux-
cve/sound/drivers/pcmtest.c:762) · [Device release](/home/sasha/linux-
cve/drivers/base/core.c:2616) |
| 5.3 Callees | `platform_device_register_simple()` delegates to
`platform_device_register_full()`, which allocates the device and
handles add failures. `platform_device_unregister()` deletes the device
and drops its reference. [Helper contract](/home/sasha/linux-
cve/include/linux/platform_device.h:208) · [Unregister
implementation](/home/sasha/linux-cve/drivers/base/platform.c:908) |
| 5.4 Reachability | With `CONFIG_DEBUG_KOBJECT_RELEASE`, the last put
schedules delayed cleanup using work embedded in the kobject. The module
unload path can free pcmtest’s data and text after `mod_exit()` returns,
before that work finishes. The old embedded device and callback
therefore have a concrete lifetime hazard. Direct module load and unload
require `CAP_SYS_MODULE`. [Delayed cleanup](/home/sasha/linux-
cve/lib/kobject.c:701) · [Module unload](/home/sasha/linux-
cve/kernel/module/main.c:804) · [Module memory
release](/home/sasha/linux-cve/kernel/module/main.c:1397) |
| 5.5 Similar patterns | The local ALSA dummy and loopback drivers both
use `platform_device_register_simple()` with explicit numeric instance
IDs. [Dummy](/home/sasha/linux-cve/sound/drivers/dummy.c:1181) ·
[Loopback](/home/sasha/linux-cve/sound/drivers/aloop.c:2052) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The static device, empty callback, and missing put are
present in this checkout. [Static device](/home/sasha/linux-
cve/sound/drivers/pcmtest.c:608) |
| 6.2 Application | `git apply --check --verbose` accepted all four
hunks with line offsets. I compiled both the upstream form and the ID-
preserving form as `pcmtest.o` against the local build tree. |
| 6.3 Equivalent fixes | The local driver still takes the unbalanced
registration-error path and unregisters a module-owned device. Neither
the probe fix nor the debugfs module-pin fix resolves those two issues.
|

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** `CONFIG_SND_PCMTEST` selects a
virtual ALSA test driver and depends on `DEBUG_FS`. The affected code
manages that driver’s device. [Kconfig](/home/sasha/linux-
cve/sound/drivers/Kconfig:112) |
| 7.2 Activity | The latest 20 commits under `sound/drivers/` include
pcmtest changes to its enable parameter, fill mode, debugfs file
ownership, probe cleanup, and PCM pointer handling. The device ownership
pattern dates to the driver’s introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems that enable pcmtest. The unload hazard
concerns modular builds. The workspace’s current `.config` disables
pcmtest, but the checked-out tree supports it as a module. |
| 8.2 Trigger | The reference leak needs a failed device registration
during initialization. The demonstrated source-level unload hazard
involves deferred final cleanup. Ordinary PCM reads and writes do not
call the changed functions. Trigger frequency in deployed systems is
unverified. |
| 8.3 Severity | **HIGH** for possible access to freed module storage
during deferred cleanup. **LOW** for the isolated failed-initialization
reference leak. The source establishes the lifetime mismatch. I did not
observe a crash or verify a security exploit. |
| 8.4 Trade-off | The affected population is narrow, but the conversion
removes a memory-lifetime hazard and gives the error path a balanced
reference. Regression risk is low with ID `0`. The verbatim upstream
patch carries the additional sysfs rename. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a previously documented reference leak, a
separately traceable deferred-release hazard, a small change, existing
helper support, clean application, and successful object builds.
**Against:** limited driver exposure and the upstream device rename.
**Unresolved:** runtime incidence, an in-kernel lifetime test, and
whether any external consumer relies on `pcmtest.0`. |
| 9.2 Stable criteria | **1. Correct and tested — PASS** for the ID-
preserving conversion at source, compile, and mocked control-flow level.
In-kernel execution remains unverified. **2. Real bug — PASS**,
confirmed reference imbalance and module/device lifetime mismatch. **3.
Important issue — PASS**, possible access to freed storage. **4. Small
and contained — PASS**, one driver, +10/−13. **5. No new feature or API
— PASS**, existing helper and preserved device name. **6. Applies
locally — PASS**, dry-run application and object compilation succeeded.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7) |
| 9.3 Exceptions | None applies. The justification is device lifetime
and error-path correctness. |
| 9.4 Decision | Take the conversion for v7.3.6 with
`platform_device_register_simple(SND_PCMTEST_DRIVER, 0, NULL, 0)`. |

### Verification

- **Phase 1.** Matched the supplied subject to
  `7973a5fb95d106369b8e77ac88c38136b2aeb865` and read its complete
  message and trailers.
- **Phase 2.** Inspected the Git diff and numstat, then read the
  platform allocation, naming, registration, rollback, and release
  implementations. Initial reads hit a sandbox space error and succeeded
  on retry.
- **Phase 3.** Ran line-limited blame, path-limited file and author
  history, and ancestry checks. The introducing commit is absent from
  v6.4 and present in v6.5-rc1 and `HEAD`. Read the earlier leak fix,
  its revert, the init-unwind fix, the probe fix, and the maintainer
  entries.
- **Phase 4.** Ran `b4 dig` with `-a`, `-w`, and `-m`. Read the v2 and
  v3 mailboxes and the six-message April thread. Compared patch IDs and
  queried the stable archive for both subjects. Direct web reads failed
  and some `b4` requests returned HTTP 503. The retrieved messages
  support the discussion findings above, while exhaustive archive
  coverage remains unverified.
- **Phase 5.** Semcode was unavailable. Traced the callers and callees
  directly through pcmtest, platform and device core, kobject release,
  module unload, and async synchronization. Checked sibling drivers, PCM
  operation tables, and sysfs link construction.
- **Phase 6.** Verified the tag, SHA, Makefile version, local source,
  and clean patch application. Built both temporary variants and checked
  their object references to platform registration and unregistration.
  The two variants differed only in the device ID.
- **Phase 7.** Checked Kconfig, the driver Makefile, `MAINTAINERS`, the
  pcmtest documentation and selftest, and the latest 20 subsystem
  commits.
- **Phase 8.** Checked the local `.config`, privilege checks, deferred-
  work implementation, and module memory release. The host ran a
  different kernel and the checkout lacked a bootable v7.3.6 image.
  Runtime failure, deployment frequency, and external sysfs consumers
  remain **unverified**.
- **Phase 9.** Compared the result with the local stable rules. A
  temporary harness exercised the actual patched `mod_init()` and
  `mod_exit()` bodies with mocked helpers. Both variants passed six
  cases covering disabled initialization, buffer failure, debugfs
  failure, device-registration failure, driver-registration failure, and
  successful initialization followed by teardown. These tests verify
  control flow and error propagation. Kernel-managed deferred release
  was assessed from source.

**YES**

 sound/drivers/pcmtest.c | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/sound/drivers/pcmtest.c b/sound/drivers/pcmtest.c
index a42d9d818e4ad..66bee8a2ce343 100644
--- a/sound/drivers/pcmtest.c
+++ b/sound/drivers/pcmtest.c
@@ -465,10 +465,6 @@ static snd_pcm_uframes_t snd_pcmtst_pcm_pointer(struct snd_pcm_substream *substr
 	return bytes_to_frames(substream->runtime, v_iter->buf_pos);
 }
 
-static void pcmtst_pdev_release(struct device *dev)
-{
-}
-
 static int snd_pcmtst_pcm_prepare(struct snd_pcm_substream *substream)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
@@ -605,15 +601,14 @@ static int pcmtst_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static struct platform_device pcmtst_pdev = {
-	.name =		"pcmtest",
-	.dev.release =	pcmtst_pdev_release,
-};
+#define SND_PCMTEST_DRIVER	"pcmtest"
+
+static struct platform_device *pcmtst_pdev;
 
 static struct platform_driver pcmtst_pdrv = {
 	.probe =	pcmtst_probe,
 	.driver =	{
-		.name = "pcmtest",
+		.name = SND_PCMTEST_DRIVER,
 	},
 };
 
@@ -729,12 +724,14 @@ static int __init mod_init(void)
 	err = init_debug_files(buf_allocated);
 	if (err)
 		goto err_free_patterns;
-	err = platform_device_register(&pcmtst_pdev);
-	if (err)
+	pcmtst_pdev = platform_device_register_simple(SND_PCMTEST_DRIVER, -1, NULL, 0);
+	if (IS_ERR(pcmtst_pdev)) {
+		err = PTR_ERR(pcmtst_pdev);
 		goto err_clear_debug;
+	}
 	err = platform_driver_register(&pcmtst_pdrv);
 	if (err) {
-		platform_device_unregister(&pcmtst_pdev);
+		platform_device_unregister(pcmtst_pdev);
 		goto err_clear_debug;
 	}
 
@@ -753,7 +750,7 @@ static void __exit mod_exit(void)
 	free_pattern_buffers();
 
 	platform_driver_unregister(&pcmtst_pdrv);
-	platform_device_unregister(&pcmtst_pdev);
+	platform_device_unregister(pcmtst_pdev);
 }
 
 MODULE_DESCRIPTION("Virtual ALSA driver for PCM testing/fuzzing");
-- 
2.53.0

