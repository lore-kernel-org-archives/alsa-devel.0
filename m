Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A81606F3A5
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Rl6ApJCF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYPd2EEc
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7AD7760222;
	Mon, 21 Dec 2026 18:21:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7AD7760222
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797873696;
	bh=QdeFFkiE45zjw/MF+Sylic0Spn1yVuPyt0Jfs/oqLTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Rl6ApJCFUeDmcrzx4xDroY1yODpoAL6lx6aHYR6/6+K/qv0vIjubYp9uxEVVrgu9e
	 +VauJ78GxdhJh7whd35++M9+REjGkQHQtZiHT6BIYGGCBMFyTaE5NQiUYK9GXEZFu5
	 VQEYH2u51ZyiOL+i4mGoP6HZ+EqKZlngqsu4kwOM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8B78BF80726; Mon, 21 Dec 2026 18:19:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D36B0F80693;
	Mon, 21 Dec 2026 18:19:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BC7C7F805D5; Mon, 21 Dec 2026 18:19:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873573;
	b=IEFBGaULAQGnUgvhhSk1K1muYuGKsxRRAtt9GpZZNmUv9oq1RhAb+/A5+U+0nmRbtQBL
	 8/xrf1gQcPdhBjvECW0c9Pkszenl+tyaHgj3vd24eouDoZfhF3HVXmqkg8fQa2KI5su+8
	 GfevoBotee4hQanj74y1bkoaX3z1jUahcp3MvqUeFXbtud/VAPMCyHxrJDgxNrOeU5pyp
	 /AWTL97YI3qK8GHv0EXNPzR5MdmdtGSr8PByH6T9KeY0B3YuZ6Sq0545dOXtmF9Vr1YD6
	 56u0Oy7YsJFO/jzQxkuOtMZ4uj4w9e+puyv2jMVE1gKyE/7Fq3xuf24mNcxINJ7DePw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873573;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=QdeFFkiE45zjw/MF+Sylic0Spn1yVuPyt0Jfs/oqLTs=;
	b=sCKFqpQ6loG6WrZey8NFt/QF+FUDwG9z8w7n8JTofaze8dvVGx4GGuztQd1WbM0Ft9t5
	 OVSYRakpBHvfWzZwrOsYKLhH0SuTmFLS33AvhyfP/rHPxTSDafD2eGxBUGqjcu8yXRMjc
	 CXC9tEA60ZJtKmz3Pz7Nqjoi+CzeD1oVXthGBDWCaMswbo2yQACGrUHh4apTiDD4wTN8d
	 QfTvk+HZau5ilWZYJ5mqp/GYcSbJ3irTEHN6MfEMFY74KvNFNaOIG/xyUq6lx+up3zycA
	 NfVshJ5ZXD77eXBC+GvQVrY0ekPA7PrHzivq1InYNQ+ZW8AHwXK0ydCXvi6ZPWHjYgw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CYPd2EEc;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id C66D9F8053D
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:19:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C66D9F8053D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CYPd2EEc
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D228B622A1;
	Mon, 21 Dec 2026 17:19:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7271F000DA;
	Mon, 21 Dec 2026 17:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873570;
	bh=+9JS86QIOW+AWKetDFvLF8zBqihf5BHMr6T+jVmwbec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CYPd2EEcek27IFsvI0vwyafbWdUqPa/c7KF4/6LslvjGsTOkRYY6WpcgSTPIx0GKS
	 /TCzbLcIqFcETd1yTX+k2/Qdy29OSERmMLYrjB/knvh07ZRwThhYBsLQwutCGOGbEB
	 iqj/rNik9+S7O7g4sRSCicJKD9llzG1v7IIR3u2vE5kbORTNBhbFUXUwqrt5nUzT49
	 H9OEFgRaVtzheUqiJNTXPSV4EL4tdS+n7jdBFBUQfJER7cUT6m6/ntBgaJOA/FSjVR
	 J92+zTBTpIGo1s+w+8/vZMWwej9X/DsQQJAl/Eh3li2UXde+walFW8ttfDoamHo8Fq
	 +UtMtilhf2roA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Shredrum <alex0plays007@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Fix quiet speakers on HP
 250 G6
Date: Mon, 21 Dec 2026 11:51:55 -0500
Message-ID: <20261221171316.1184659-200-sashal@kernel.org>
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
Message-ID-Hash: IIA54IMYAOSDNPO2HUMP2V3LIL5U5UGY
X-Message-ID-Hash: IIA54IMYAOSDNPO2HUMP2V3LIL5U5UGY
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/IIA54IMYAOSDNPO2HUMP2V3LIL5U5UGY/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit c7096486dc64d5226177f1f4f648ab2c0fa82d74 ]

The HP 250 G6 (ALC3227, subsystem 103c:832e) has much quieter internal
speakers than on Windows. The Windows driver writes coef 0x6d = 0x0900
and four EQ coefficients framed by 0x22 writes, while Linux leaves the
high nibble of 0x6d at its hardware default (0xe900) and never writes
the EQ coefficients. Add a fixup to apply the same coefficients on init.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222283
Tested-by: Shredrum <alex0plays007@gmail.com>
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261118033901.322505-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `c7096486dc64` to the checked-out **v7.3.6** tree, with one
adjustment: chain the new speaker fixup to
`ALC269_FIXUP_HP_MUTE_LED_MIC1`. The reporter tested the exact upstream
speaker patch on the affected HP 250 G6 and measured **+7.0 dB at 500
Hz** and **+5.4 dB at 1 kHz** after boot. The adjustment preserves the
mute-LED setup that this tree selects for the reporter’s pin
configuration. I compiled both forms against the local tree. [Hardware
test](https://bugzilla.kernel.org/show_bug.cgi?id=222283#c13) · [Local
pin quirk](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9001)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: hda/realtek`. Action `Fix`. The intent
is to restore internal-speaker volume on the HP 250 G6. |
| 1.2 Tags | `Closes:` [Bugzilla
222283](https://bugzilla.kernel.org/show_bug.cgi?id=222283). `Tested-by:
Shredrum <alex0plays007@gmail.com>`. `Signed-off-by: Zhang Heng
<zhangheng@kylinos.cn>`. `Link:` [original submission](https://patch.msg
id.link/20261118033901.322505-1-zhangheng@kylinos.cn). `Signed-off-by:
Takashi Iwai <tiwai@suse.de>`. These are all five trailers. |
| 1.3 Body | The author attributes the low volume to a difference in
codec initialization. Linux preserves the high nibble of coefficient
`0x6d` and omits four EQ values used by the Windows driver for this
machine. The message identifies the ALC3227 and subsystem `103c:832e`.
It gives no affected kernel version. |
| 1.4 Hidden fix | The subject directly identifies the user-visible
defect. The register writes implement a hardware workaround. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/hda/codecs/realtek/alc269.c`, **23
insertions, zero deletions**, four hunks. The sole new function is
`alc282_fixup_hp_250g6()`. `asus_tx300_automute()` appears as hunk
context. |
| 2.2 Before and after | **Hunk 1** adds an init-only callback. It
writes `0x6d=0x0900`, opens the filter block with `0x22=0x400a`, writes
`0x24=0x1ec4`, `0x39=0x1ea9`, `0x44=0x1f61`, and `0x4f=0x1fb0`, then
closes with `0x22=0xe04a`. **Hunk 2** assigns a fixup ID. **Hunk 3**
registers the callback as `HDA_FIXUP_FUNC`. **Hunk 4** selects it for
subsystem `103c:832e`. |
| 2.3 Mechanism | Board-specific hardware initialization. The local
ALC282 default uses mask `0x0fff`, so a stock value of `0xe900` remains
`0xe900`. The new full-width write supplies the measured level
correction, and the four filter values supply the low-mid EQ correction.
[Local defaults](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:250) · [Reporter’s separate level
and EQ
measurements](https://bugzilla.kernel.org/show_bug.cgi?id=222283#c7) |
| 2.4 Quality and risk | The writes match the hardware-tested patch. The
material risk is fixup precedence. An exact subsystem match suppresses
subsequent pin-based selection, and the new descriptor has no chain. On
the reporter’s pin layout, that bypasses the existing speaker-mute LED
callback. [Selection logic](/home/sasha/linux-
cve/sound/hda/common/auto_parser.c:892) · [LED
callback](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:1329)
|

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame at the current path reaches driver split
`aeeb85f26c3b`. Following the predecessor files through table conversion
`54db6c394935` and helper conversion `98b248839474` reaches
`cb149cb3a717`, which introduced the masked ALC282 write in **v3.15**.
That dates the generic behavior. The first release on which this
specific laptop exhibited quiet speakers is unverified. |
| 3.2 Introducing commit | There is no `Fixes:` target. The historical
masked write is an ancestor of local `HEAD`; the patch supplies a board
override for it. |
| 3.3 Related changes | Recent local changes include `99ccb7bc18e8`, a
Windows-derived speaker coefficient fix for an ASUS ExpertBook. The
candidate uses the same init mechanism independently. |
| 3.4 Author | Zhang Heng is a recurring Realtek quirk contributor.
Local history includes an HP quirk correction (`e23a825dcd53`) and an HP
Pavilion speaker quirk (`763183f76d6b`). Takashi Iwai, listed as a SOUND
maintainer, signed the candidate. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | The local driver provides the write helper, init
action, callback dispatch, and quirk tables. The speaker patch applies
and compiles standalone. The existing LED fixup is also available for
chaining. |

### Phase 4 — Mailing list and hardware report

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the upstream diff by patch ID. `-a`
found one posted revision, v1. The thread contains the submission and
Iwai’s acceptance. Neither message raised an objection or proposed
stable inclusion. [Submission](https://patch.msgid.link/20261118033901.3
22505-1-zhangheng@kylinos.cn) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87qzgiwb5j.wl-tiwai@suse.de/)
|
| 4.2 Recipients | `b4 dig -w` identified Takashi Iwai, Jaroslav Kysela,
`linux-sound`, `linux-kernel`, author Zhang Heng, and tester Shredrum.
Iwai replied. The record gives no formal `Reviewed-by:` trailer. |
| 4.3 Bug report | One identified owner reported quiet speakers at
maximum mixer settings on CachyOS 7.3.3. The owner corrected an initial
Windows-table identification, then built and tested two alternative
patches separately. The full fix produced gains of **7.0, 5.4, 3.8, and
2.3 dB** at **500 Hz, 1, 2, and 4 kHz** in the as-booted measurement.
After the owner manually restored the stock values, suspend/resume
reapplied the fixed values. The tested attachment and upstream commit
have identical Git patch IDs. Bugzilla classifies the issue as `normal`.
[Correction and
measurements](https://bugzilla.kernel.org/show_bug.cgi?id=222283#c7) ·
[Patched-module
test](https://bugzilla.kernel.org/show_bug.cgi?id=222283#c13) |
| 4.4 Series | The level-only and level-plus-EQ patches were alternative
experiments. The author submitted the second as a standalone patch. The
same-day four-patch Realtek series concerned other machines. [Author’s
selection](https://bugzilla.kernel.org/show_bug.cgi?id=222283#c14) |
| 4.5 Stable discussion | Stable-archive searches for the model in the
subject and for `103c:832e` returned no results. No stable-specific
objection or nomination was found in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `alc282_fixup_hp_250g6()` is the only added or
modified function. |
| 5.2 Callers | `alc269_probe()` selects the fixup. `alc_init()`
requests `HDA_FIXUP_ACT_INIT`, and `__snd_hda_apply_fixup()` invokes the
registered function pointer. The callback returns immediately for other
actions. [Probe](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9458) · [Init](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:765) |
| 5.3 Callees | All seven writes use `alc_write_coef_idx()`. It targets
vendor node `0x20`; the existing helper holds the coefficient mutex
across each index-and-data pair. [Macro](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.h:144) · [Write
helper](/home/sasha/linux-cve/sound/hda/codecs/realtek/realtek.c:37) |
| 5.4 Reachability | Codec control construction calls
`snd_hda_codec_init()`, as does `alc269_resume()`. Both reach
`alc_init()`, which runs the ALC282 defaults before the board fixup. An
ordinary user experiences the result during speaker playback. The writes
run during driver initialization. [Control
construction](/home/sasha/linux-cve/sound/hda/common/codec.c:3098) ·
[Resume](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:990) |
| 5.5 Similar patterns | `alc256_fixup_asus_speaker_coefs()` already
restores machine-specific speaker coefficients at init. Comparing the
reporter’s stock codec dump against the local pin matcher also
identifies `ALC269_FIXUP_HP_MUTE_LED_MIC1` as the first existing match.
[Sibling speaker fixup](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:3554) · [Stock codec
dump](https://bugzilla.kernel.org/attachment.cgi?id=311491) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. This tree recognizes HP’s ALC3227 as codec ID
`0x10ec0282`, executes the masked ALC282 defaults, and lacks the
`103c:832e` speaker entry. [Codec naming](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:891) · [ALC282 init
hook](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9344) |
| 6.2 Backport difficulty | All four hunks passed `git apply --check
--index` with line offsets only. The exact patch compiled as `alc269.o`
against the local tree. A second object build passed with `.chained =
true` and `.chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1` in the new
descriptor. |
| 6.3 Equivalent fixes | Scoped history and source searches found no
equivalent HP 250 G6 speaker fix. The pin-selected quirk handles the
mute LED and contains no speaker EQ programming. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this decision. The change is in
ALSA’s Realtek HDA codec driver and selects one subsystem ID. |
| 7.2 Activity | Active. The latest 20 local Realtek commits include
speaker, microphone, mute-LED, and codec initialization fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the matching HP 250 G6 with the Realtek
ALC269-family driver enabled. The reporter confirmed both PCI subsystem
`103c:832e` and codec ID `0x10ec0282`. |
| 8.2 Trigger | Normal codec initialization leaves the speakers under-
driven. The symptom occurs during ordinary playback, including with
mixer controls at maximum. No unusual timing or privileged user action
is required to experience it. |
| 8.3 Severity | **MEDIUM** functional impairment. The reporter measured
reduced output across multiple frequency bands and observed clipping
when attempting to compensate with software gain. [Original
report](https://bugzilla.kernel.org/show_bug.cgi?id=222283#c0) |
| 8.4 Trade-off | **High benefit on the affected machine, low backport
risk with the LED chain preserved.** The reporter’s ALSA dump associates
the master playback switch with the speaker LED. The code establishes
that the exact patch bypasses the old setup. Physical LED behavior after
patching was not tested in the report. [ALSA
dump](https://bugzilla.kernel.org/attachment.cgi?id=311482) · [Fixup
selection order](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9458) |

### Phase 9 — Decision

**9.1 Record:** The evidence for backporting is the measured speaker
improvement, matching hardware and patch IDs, verified resume behavior,
narrow scope, and clean local build. The evidence against a verbatim
pick is the loss of the existing LED setup path. Chaining the existing
callback addresses that specific code-level concern. Hardware testing of
the chained form and the physical LED outcome remain unverified.

**9.2 Record:** The six criteria below use the checked-out tree’s rules,
which expressly include hardware quirks. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The exact speaker changes were
tested on hardware at boot and resume. The LED-preserving adaptation was
compile-tested. |
| Fixes a real user bug | PASS | A named reporter supplied stock
readings, patched readings, and acoustic measurements. |
| Important issue | PASS | A measurable speaker impairment at maximum
mixer volume qualifies as a hardware quirk. |
| Small and contained | PASS | 23 added lines in one codec driver.
Preserving the existing fixup takes two descriptor fields. |
| No new feature or API | PASS | The change programs existing codec
hardware using the driver’s internal fixup interface. |
| Applies to this tree | PASS | All four hunks apply cleanly, and the
affected object compiles. |

**9.3 Record:** The applicable exception is a **model-specific hardware
workaround** in an existing driver.

**9.4 Record:** Include the speaker correction in v7.3.6 and preserve
the pin-selected mute-LED behavior in the backport.

### Verification

- **Phase 1:** Read the local project-memory location, repository
  identity, Makefile version, and upstream commit message. The matching
  project directory had no `memory/` subdirectory. The local `master`
  lookup gave no candidate; the path-limited `origin/master` lookup
  identified `c7096486dc64` and its five trailers.
- **Phase 2:** Inspected the complete Git diff, numstat, local default
  coefficient table, and masked-update implementation. These verified
  the four hunks, 23 insertions, seven writes, and preserved high
  nibble.
- **Phase 3:** Ran line-limited blame at the current and predecessor
  paths, inspected the split and conversions, and checked ancestry
  against v3.14, v3.15, and `HEAD`. Read file- and author-scoped history
  and the SOUND maintainer entry.
- **Phase 4:** Ran `b4 dig` in default, revision, recipient, and saved-
  thread modes. Read both messages. Direct web views returned access
  errors; lore’s mailbox endpoint and Bugzilla’s REST endpoint supplied
  the discussion, report, and attachments. Compared the tested
  attachment with upstream using `git patch-id --stable`; both yielded
  `363688529dee902c92f30b2bd6be78d69c11cc23`. Bugzilla duplicate-count
  queries failed, so the number of additional affected users is
  unverified.
- **Phase 5:** Semcode was unavailable. Traced probe, fixup selection,
  dispatch, coefficient I/O, control construction, and resume in source.
  Applied the local pin-match rules to the stock dump and confirmed the
  first match configures the mute LED on node `0x18`.
- **Phase 6:** Checked the target file against `HEAD`, searched for the
  ID and equivalent writes, and dry-ran the upstream diff. Built the
  exact and LED-chained versions in temporary directories; `nm`
  confirmed the callback in both objects. These were object builds, not
  local hardware tests. The checkout’s existing `.config` has Realtek
  codec support disabled.
- **Phase 7:** Inspected the driver Kconfig and Makefile, SOUND
  ownership, and 20 recent subsystem commits.
- **Phase 8:** Cross-checked the reported hardware IDs, maximum mixer
  levels, acoustic results, boot readback, resume readback, and ALSA
  speaker-LED association. No test of the physical mute indicator on the
  patched machine was found.
- **Phase 9:** Compared the verified findings against the checked-out
  stable rules and confirmed the target source file remained unchanged
  after the temporary builds.

**YES**

 sound/hda/codecs/realtek/alc269.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 810ebb87c2159..a006c16d6f9de 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2688,6 +2688,23 @@ static void asus_tx300_automute(struct hda_codec *codec)
 		spec->gen.mute_bits |= (1ULL << 0x14);
 }
 
+static void alc282_fixup_hp_250g6(struct hda_codec *codec,
+				  const struct hda_fixup *fix, int action)
+{
+	if (action != HDA_FIXUP_ACT_INIT)
+		return;
+
+	alc_write_coef_idx(codec, 0x6d, 0x0900);
+
+	/* filter block: disable, load coefficients, re-enable */
+	alc_write_coef_idx(codec, 0x22, 0x400a);
+	alc_write_coef_idx(codec, 0x24, 0x1ec4);
+	alc_write_coef_idx(codec, 0x39, 0x1ea9);
+	alc_write_coef_idx(codec, 0x44, 0x1f61);
+	alc_write_coef_idx(codec, 0x4f, 0x1fb0);
+	alc_write_coef_idx(codec, 0x22, 0xe04a);
+}
+
 static void alc282_fixup_asus_tx300(struct hda_codec *codec,
 				    const struct hda_fixup *fix, int action)
 {
@@ -4226,6 +4243,7 @@ enum {
 	ALC269VB_FIXUP_ORDISSIMO_EVE2,
 	ALC283_FIXUP_CHROME_BOOK,
 	ALC283_FIXUP_SENSE_COMBO_JACK,
+	ALC282_FIXUP_HP_250G6_EQ,
 	ALC282_FIXUP_ASUS_TX300,
 	ALC283_FIXUP_INT_MIC,
 	ALC290_FIXUP_MONO_SPEAKERS,
@@ -5192,6 +5210,10 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC283_FIXUP_CHROME_BOOK,
 	},
+	[ALC282_FIXUP_HP_250G6_EQ] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc282_fixup_hp_250g6,
+	},
 	[ALC282_FIXUP_ASUS_TX300] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc282_fixup_asus_tx300,
@@ -7714,6 +7736,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x827f, "HP x360", ALC269_FIXUP_HP_MUTE_LED_MIC3),
 	SND_PCI_QUIRK(0x103c, 0x82bf, "HP G3 mini", ALC221_FIXUP_HP_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x103c, 0x82c0, "HP G3 mini premium", ALC221_FIXUP_HP_MIC_NO_PRESENCE),
+	SND_PCI_QUIRK(0x103c, 0x832e, "HP 250 G6", ALC282_FIXUP_HP_250G6_EQ),
 	SND_PCI_QUIRK(0x103c, 0x83b9, "HP Spectre x360", ALC269_FIXUP_HP_MUTE_LED_MIC3),
 	SND_PCI_QUIRK(0x103c, 0x841c, "HP Pavilion 15-CK0xx", ALC269_FIXUP_HP_MUTE_LED_MIC3),
 	HDA_CODEC_QUIRK(0x103c, 0x8486, "HP Pavilion x360", ALC295_FIXUP_HP_PAVILION_X360),
-- 
2.53.0

