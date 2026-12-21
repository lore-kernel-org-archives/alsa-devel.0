Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C838606A650
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=HeLx89RL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSG8LfW0
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E0A9D6093A;
	Mon, 21 Dec 2026 19:06:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E0A9D6093A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876376;
	bh=4gV8HFUb7X0AbL/tdEo2E2dxKIYJN45+YiIO36e6vu4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=HeLx89RLoKB45eFJVbsOUVzqlxFoeRnUDstFbk1jQnmuF31y4KJKw7uCXBYM2n8Ac
	 yJGGbzUiPSNHS5u3ECawGXuzv6IwzoeJ07Otgqv1qb8pRmr7a88NkzcX+g/a1Efhbd
	 fTElYaAcKnBH8FpLo9NU/fDYeVsWDtQFttro6ij8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BCD3DF8973E; Mon, 21 Dec 2026 18:50:25 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 95843F89D50;
	Mon, 21 Dec 2026 18:50:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E0514F89D3C; Mon, 21 Dec 2026 18:50:18 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875413;
	b=IR4nvefGGcjt2aDx8yYEh1yo5+U3/p2w6C1LDk/zL8uUsqKGR9aMGyfs0Wfm8dNFXxDZ
	 dGbpLnr8oTlxzd63QsmpXfya7nAWVKVxS1c1Y+YoZGbl1hWLJXIMpRX1wTUn0p3RhryiW
	 y4ftNyr6t0pP5EJqrXsDeKe32q6Hz+QTUpczhRjec6yqsg6TDfJZdMfx3Ek8+Y5uv0chj
	 OPki6sdynT3Zux3NlfBIC/VU7IpE97U5cXY5S1oYPt0aMkbky74rv97LSeNNiLiKR93ON
	 RMvBY9fXGSiEkSIE5Py83BDhsqyEKoFohahDwDixUGu/qkHRwKJX+HlTZyJNTVlPAkQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875413;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4gV8HFUb7X0AbL/tdEo2E2dxKIYJN45+YiIO36e6vu4=;
	b=X+jeJK8QBVHQgHmV6FLX5uyQfBCp3QRo5sBQiVHGvqy/TQ7F7K4UF4fSqwll1D9A1Qo8
	 HS4JU3IxSzH9HjWzeY7vA9SUR29u0ek2fflTpq0s8CzBXMHOoVrmSzvoF/qlgt2TLZ9kJ
	 VSKS9AWurmSSOMqUxQ/OnJY0Flq6ZpT99gqKsjdMSTMPxdH81ykeJHfZJffyqzAZPfeRp
	 tIaR4afwFgsHRxYwBNmphkRtigJtVHk8KvIbglFKHknMAqiDfMtiET2Ja+471S6XNs9nJ
	 x5kGMSdbJ/v/znhM1n/8VuxgU/U2i9kaPAxCuutGif9Z/doHosiMoybHg9cUeX/+FFA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mSG8LfW0;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BEFDEF89D16
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:50:11 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BEFDEF89D16
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mSG8LfW0
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A57E4099C;
	Mon, 21 Dec 2026 17:50:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AEE11F000DB;
	Mon, 21 Dec 2026 17:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875410;
	bh=txd6kHZx/0RqfryPFqTkWflLTG2XkpvYa2jrXkSg93A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mSG8LfW0okKWorAqizSn/CfS3tusVHdN1XT3LR8RZ7oYgXjNtA4Cs+aauhzIjDkXY
	 mCUnp7wfvtjYui6zPoLwD985IIgRuSA61SDNMV4l5kQ7E+fFv3nlDF6bOY7yDNTFza
	 LdzGfSdD7zmJEm2tNPlDLn/mXu8Q/YH0RrsXvzq/xsa0PnbwzzyX0BHKCFatBhxiU3
	 7rdasDfinAZxTkZ+eCYup0PK1al5tUG2jwLjiVauBmihr9Cgeu5a6xlUjBWGSumAW8
	 A9IytQSHMXVYVwKGQMzXmbqcEZENmDFTqucD6B0T0mwUXB5fp6TqequVmOdqJZgxMh
	 PhTDKywSX/BRw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mikolaj Kucharski <mikolaj@kucharski.name>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: amd: yc: Add DMI quirk for Xiaomi REDMI
 Book 14 2025 (AMD)
Date: Mon, 21 Dec 2026 12:08:40 -0500
Message-ID: <20261221171316.1184659-1205-sashal@kernel.org>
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
Message-ID-Hash: 4WJD6KYCWZE7LUS4QCHYTSK5GA2RTUOA
X-Message-ID-Hash: 4WJD6KYCWZE7LUS4QCHYTSK5GA2RTUOA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/4WJD6KYCWZE7LUS4QCHYTSK5GA2RTUOA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Mikolaj Kucharski <mikolaj@kucharski.name>

[ Upstream commit e35cdd54ef7779e97e8057d30ebb432974df60f9 ]

The internal digital microphones on the Xiaomi REDMI Book 14 2025 (AMD),
board TM2422, are not detected because the BIOS exposes neither the
_WOV method nor the AcpDmicConnected property. The ACP6x PCI driver
creates the acp_yc_mach platform device, but acp6x_probe() returns
-ENODEV, so no capture card is registered.

Add a DMI quirk entry for this board, in the same way as for the
related TM2423 board.

DMI information:
  sys_vendor:   XIAOMI
  product_name: REDMI Book 14 2025(AMD)
  board_vendor: XIAOMI
  board_name:   TM2422
  bios_version: RMARB4B1P0606

The ACP is PCI 1022:15e2 rev 0x60, subsystem 1d72:2422.

Diagnosis and patch were prepared with the help of an AI coding
assistant (Claude Code); the change was reviewed and tested by the
submitter.

Signed-off-by: Mikolaj Kucharski <mikolaj@kucharski.name>
Link: https://patch.msgid.link/awNg5lUNAYmZ2tOx@gdkpeagp.my.home.arpa
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e35cdd54ef77` to the checked-out Linux v7.3.6 tree.** On the
reported Xiaomi TM2422, the existing driver reaches its DMI fallback but
finds no matching board, so it returns `-ENODEV` before registering the
internal microphone. The seven-line quirk supplies the missing match. I
verified that the reported DMI values match exactly one entry after the
change and that the patched driver object compiles. The submitter
performed the hardware test. [Local probe](/home/sasha/linux-
cve/sound/soc/amd/yc/acp6x-mach.c:963) · [Original submission](https://l
ore.kernel.org/all/awNg5lUNAYmZ2tOx@gdkpeagp.my.home.arpa/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ASoC: amd: yc`. Action `Add`. The stated
intent is to restore internal microphone detection on the AMD REDMI Book
14 2025 with board TM2422. |
| 1.2 Tags | `Signed-off-by: Mikolaj Kucharski <mikolaj@kucharski.name>`
· `Link:
https://patch.msgid.link/awNg5lUNAYmZ2tOx@gdkpeagp.my.home.arpa` ·
`Signed-off-by: Mark Brown <broonie@kernel.org>`. These are the complete
commit trailers. The body attributes review and testing to the
submitter. |
| 1.3 Body | The submitter reports that BIOS `RMARB4B1P0606` exposes
neither `_WOV` nor `AcpDmicConnected`. The ACP is `1022:15e2`, revision
`0x60`, subsystem `1d72:2422`. The PCI driver creates `acp_yc_mach`, but
machine probe returns `-ENODEV` and the capture card is missing. The
report gives no affected kernel version or stack trace. |
| 1.4 Hidden fix | The symptom is explicit. “Add” describes the table
edit that repairs a user-visible failure. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/soc/amd/yc/acp6x-mach.c`, one hunk,
**+7/−0**. Only `yc_acp_quirk_table[]` changes. No function body
changes. |
| 2.2 Before and after | On the reported firmware, a failed `_WOV`
lookup jumps to `check_dmi_entry`. Before the patch, the reported DMI
values select no entry and the null-card check returns `-ENODEV`.
Afterward, the new entry supplies `&acp6x_card` and probe reaches
`devm_snd_soc_register_card()`. |
| 2.3 Mechanism | A board-specific firmware workaround on the normal
device-probe path. The existing `acp6x_card` already defines a capture-
only `DMIC capture` link. |
| 2.4 Quality and risk | The entry follows the adjacent TM2423 quirk and
requires both board vendor `XIAOMI` and board name `TM2422`. `DMI_MATCH`
uses substring matching, so a longer board identifier containing
`TM2422` from a matching vendor could also qualify. The patch changes no
probe logic or interfaces. |

The card definition, neighboring quirk, and DMI comparison are all
present in this checkout. [Capture card](/home/sasha/linux-
cve/sound/soc/amd/yc/acp6x-mach.c:30) · [TM2423
entry](/home/sasha/linux-cve/sound/soc/amd/yc/acp6x-mach.c:923) · [DMI
matching implementation](/home/sasha/linux-
cve/drivers/firmware/dmi_scan.c:847)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `fa991481b8b22` introduced the machine driver and its
unmatched-DMI rejection in v5.16. `984795e76def` established the current
failed-`_WOV` fallback in v6.13. `bc734d167ac5` added the neighboring
RedmiBook 16 TM2423 entry. These date the mechanism and precedent. The
first kernel on which anyone observed the TM2422 failure is unknown. |
| 3.2 Fixes target | No `Fixes:` trailer or identified regression commit
to follow. The issue is a missing board entry. |
| 3.3 File history | Recent local changes include comparable quirks for
HP, Acer, Lenovo and Xiaomi. The candidate is a standalone table
addition. |
| 3.4 Author | A path-limited author search found this candidate as
Kucharski’s only matching commit under `sound/soc/amd` through the
candidate revision. `MAINTAINERS` lists Vijendar Mukunda for AMD ASoC
and Mark Brown among the ASoC maintainers. |
| 3.5 Dependencies | I checked the nearby upstream commit
`cadc502ad7ec`, which handles `_WOV` **returning zero**. It is absent
from local `HEAD`. The reported TM2422 firmware **omits the method**,
and v7.3.6 already takes the DMI fallback on evaluation failure. That
upstream change is unnecessary for this backport. |

### Phase 4 — Mailing list and report

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the patch by patch ID.
It found one revision, v1, submitted November 22, 2026. The retrieved
thread contains the submission and Mark Brown’s November 23 upstream
application reply. It contains no requested change, objection or
reviewer stable nomination. |
| 4.2 Recipients | The original email went to Mark Brown and Vijendar
Mukunda, with `linux-sound`, `linux-kernel` and `stable` copied. Brown
replied. The thread contains no separate review or test from Mukunda. |
| 4.3 Bug report | Kucharski supplied the hardware and firmware
identifiers and reported reviewing and testing the change. The archive
search found one reporting submitter and no independent hardware test. |
| 4.4 Series | The original subject is `[PATCH]`, `b4` returned only v1,
and Brown’s reply identifies it as `[1/1]`. No companion patch was
found. |
| 4.5 Stable discussion | A stable-list search for `TM2422` returned the
same submission and reply. The stable address was in the email Cc
header. Neither message gives a separate stable-specific technical
assessment. |

[Original report and patch](https://lore.kernel.org/all/awNg5lUNAYmZ2tOx
@gdkpeagp.my.home.arpa/) · [Maintainer reply](https://lore.kernel.org/al
l/179545628055.25092.17562854443052654825.b4-ty@b4/)

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The diff changes static table data. Its sole local
consumer is `acp6x_probe()`. |
| 5.2 Callers | `acp6x_mach_driver.probe` points to `acp6x_probe()`. The
platform bus invokes that callback when the `acp_yc_mach` device binds.
|
| 5.3 Callees | The probe reads `AcpDmicConnected`, evaluates `_WOV`,
calls `dmi_first_match()`, retrieves the selected card and calls
`devm_snd_soc_register_card()`. The added entry changes the card
selected at the DMI step. |
| 5.4 Call chain | `snd_acp6x_probe()` accepts PCI revision `0x60`. On
its PDM path it registers the DMA, DMIC codec and `acp_yc_mach` platform
devices. Machine-driver binding then evaluates the quirk. The user
experiences the failure when trying to record, but the decision occurs
during device probe. |
| 5.5 Similar patterns | The local TM2423 entry uses the same board-
vendor and board-name fields and selects the same card. I checked the
full local table against the submitted DMI values. It yielded zero
matches before the patch and exactly one afterward. |

[PCI probe](/home/sasha/linux-cve/sound/soc/amd/yc/pci-acp6x.c:144) ·
[Platform-device registration](/home/sasha/linux-
cve/sound/soc/amd/yc/pci-acp6x.c:250) · [Machine-driver
binding](/home/sasha/linux-cve/sound/soc/amd/yc/acp6x-mach.c:998)

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138e`. The Makefile agrees. This checkout contains the driver,
capture card, DMI fallback and TM2423 entry. Its AMD ASoC code has no
TM2422 entry. |
| 6.2 Apply and build | The upstream commit’s normal diff passed `git
apply --check` at line 927, offset −28. The expanded 20-line context
supplied in the question fails verbatim because it includes later
unrelated board entries. The same expanded diff passes with `-C3`. The
seven added lines require **no edits**. I applied the normal diff to a
temporary source copy and compiled `acp6x-mach.o` with the checkout’s
Kbuild. |
| 6.3 Equivalent fixes | Searches of the local source and path-limited
history found other Xiaomi quirks and firmware-detection fixes. Testing
the reported identifiers against the current table confirmed that none
covers this board. |

### Phase 7 — Subsystem and maintainers

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in kernel-wide scope. This is the AMD
Yellow Carp ASoC machine driver. The affected function is the laptop’s
built-in microphone capture. |
| 7.2 Activity | The most recent 20 local `sound/soc/amd` commits
include device quirks, DMA rollback fixes and configuration fixes. The
machine-driver file also has recent board-specific additions. |

[AMD ASoC maintainers](/home/sasha/linux-cve/MAINTAINERS:1047) · [ASoC
maintainers](/home/sasha/linux-cve/MAINTAINERS:25662)

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the reported TM2422 hardware and firmware
with the ACP6x PCI and YC machine drivers enabled and DMI available.
`CONFIG_SND_SOC_AMD_YC_MACH` depends on `CONFIG_SND_SOC_AMD_ACP6x` and
ACPI. |
| 8.2 Trigger | Ordinary device binding on the reported firmware is
sufficient. The failure is deterministic for the supplied identifiers
and driver path. No unprivileged action or timing race is required. |
| 8.3 Severity | **MEDIUM**. The internal microphone capture card is
unavailable to applications. The observed consequence is complete loss
of that hardware function. |
| 8.4 Benefit and risk | **High benefit for affected users, low
regression risk.** The quirk restores the existing capture path using
two DMI fields. The residual matching risk is the substring behavior
described in step 2.4. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence in favor is a submitter-tested hardware
failure, a verified local path to `-ENODEV`, a matching precedent, a
clean standard-context apply and a successful object build. The
limitations are one hardware report and substring-based board matching.
The first affected kernel and behavior on other BIOS revisions remain
unverified.

**9.2 Record:** The local stable rules explicitly include hardware
quirks among qualifying real-world fixes. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Submitter-tested, local DMI
selection verified before and after, patched object compiled. |
| 2. Fixes a real user bug | PASS | The reported firmware leaves the
internal microphone without a registered capture card. |
| 3. Important issue | PASS | Complete loss of built-in microphone
capture on the affected board qualifies as a hardware quirk. |
| 4. Small and contained | PASS | Seven additions in one existing driver
table. |
| 5. No new feature or API | PASS | Reuses the existing capture card and
registration path. |
| 6. Applies to the local tree | PASS | The upstream commit diff applies
without modification to v7.3.6. |

**9.3 Record:** The applicable exception is a board-specific hardware
workaround in an existing driver.

**9.4 Record:** The technical evidence supports including this commit in
the checked-out tree. No prerequisite or source-level adjustment is
needed.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject with a file-limited Git search and read
the full commit. Confirmed the author, all three trailers, hardware
identifiers, firmware diagnosis and submitter’s test statement. |
| 2 | Inspected `git show --numstat`, the full hunk, card definition,
probe, `DMI_MATCH` macro and `dmi_matches()`. Confirmed +7/−0, both
required substrings and reuse of the capture-only card. `git diff
--check` passed. |
| 3 | Blamed the local probe and neighboring entry, inspected the
original driver and relevant follow-up commits, and checked ancestry
against release boundaries and `HEAD`. Examined recent file history,
function-related history, author history and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w` and `-m` variants. Read both
messages in the downloaded mbox. Board, author/subsystem and stable-list
searches through b4’s Lore client returned the same thread. Direct web
access failed, including an HTTP 403 from Lore. The mbox supplied the
message contents and headers. |
| 5 | Used Git grep and source inspection to trace PCI identification,
platform-device creation, platform binding, machine probe and ASoC
registration. Evaluated the complete DMI tables before and after
applying the patch to a temporary copy. |
| 6 | Verified the tag, Makefile version, `HEAD` and working-file blob.
Checked ordinary and extended-context apply results, compiled the
patched object and confirmed its probe, quirk table and registration
reference with `nm`. The checkout’s `.config` has ASoC disabled, so this
was an explicit object build. No full audio-stack or local hardware test
was performed. |
| 7 | Read both applicable maintainer entries and the latest 20 path-
limited commits for the machine-driver file and AMD ASoC subsystem. |
| 8 | Checked Kconfig, Kbuild, the PCI revision switch, PDM device-
registration branch and missing-card return path against the submitter’s
report. Severity and risk are assessments of that verified scope. |
| 9 | Read the checkout’s stable rules and verified that the candidate
is reachable from `origin/master`. Independent hardware testing,
population size and behavior on other BIOS revisions remain unverified
and were not used to broaden the recommendation. |

**YES**

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 64e5620c7ceb2..2fc16cc62cb8a 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -969,6 +969,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_BOARD_NAME, "TM2423"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "XIAOMI"),
+			DMI_MATCH(DMI_BOARD_NAME, "TM2422"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.53.0

