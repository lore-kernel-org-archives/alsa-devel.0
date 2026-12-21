Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8976F609BFDD
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=dH4PbqEp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etAbkYBC
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id EE6326030D;
	Mon, 21 Dec 2026 18:31:50 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz EE6326030D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874321;
	bh=SbZw7rH7DIkVsWGUnxj/4kQom3xpwDIqUMkJ6ye7eCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=dH4PbqEp83wmDHPrWHsM5EL5gTCXSUyVhfTVE3Lj4Si8BXe3sOBA/h8ZCqlrD/uTZ
	 tIUDLvE8iRptfeF2aGglXgN71oEg/g8CtjG74/2TY+Ukm0WyCQaW6DTmh3zi9CiRYE
	 QJ2MVHPhgemB/xvWJP/Kss1XFeptRFpwatmCV3tc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 976B2F8973C; Mon, 21 Dec 2026 18:27:18 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4932FF8973E;
	Mon, 21 Dec 2026 18:27:18 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DD7ABF89722; Mon, 21 Dec 2026 18:27:12 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874031;
	b=gF+HTXtYFeS8eSmEPYQAGrFDqQa42SuXC4jdvQwySq7bxP5GvHK9YWaw0IAyE1+lLT7T
	 nreEpNipZyGWsplGBMrrSWHuEST6KaePYMPcYAEDveNqlzyHD+AWKesltA4zxuh86Gvf3
	 m2QaEp4xdng/fq/wP3/HfuC+3fwV75wjhU/85gplE0x69mTBKT+ICNW+YdckGYvnF0C6O
	 uQpal4ekzzCPODbpo8QCPSFqC+0IwWejcde4MzFF/ip0hZfYyF+dCkA+6xV1KL+O/Epun
	 +41SaPUqewayqiQNTyLza3N6nUuohPjOymqW2BOQ2Odc2kVicdmPQNMb4ZY+9kwX5zQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874031;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=SbZw7rH7DIkVsWGUnxj/4kQom3xpwDIqUMkJ6ye7eCI=;
	b=fpmjQAKrQuvmtuMowdV9cLQl/eZM1d/xe8VFXAukQz9MvYHI04fkPoQEYWgr+t1n0gQN
	 Qx/w1XYOy75L1PK6/J0oTRe21YbFN87qc+3YklQbSWFo7m88J6nSOBBy0xo3Pffr+oDzT
	 PXYaOZAwqv9IUq4rd74swL1W61HUrKbiWWANRAcQUgmGUy6WgTTt5Wl76vhmNFZywtcFZ
	 uZhG8YOHdYkTH6CLwsV2O60ZMO+IrQwxDmDXzHaF/TeYbgQ/d2mS5hs4WA3uSDfRP8zFW
	 5NPBYdJhbF30KSocFvEtrDxHybabQjnUW0nnUAJkZDxiP7pIn/GtA66dq5i42V0dSRQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=etAbkYBC;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4237DF806F5
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:27:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4237DF806F5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=etAbkYBC
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BCF8622F6;
	Mon, 21 Dec 2026 17:27:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6FC1F000DC;
	Mon, 21 Dec 2026 17:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874029;
	bh=YbwJU9M1x4z2D0qneshyQxiy4VPsdeN3biE5LVVDyNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=etAbkYBCIRSfEt/7uRNcmUetLoFH3vG1xCjY7OGl2MqitR3v4jhXxop9gXEJEv+qn
	 PZxAZO/GhmyF4Mnlz1Pra+H09YWOFhy0AmmHg0Hn7w4VJVC1Izj8Frd6+BNYSMCBn0
	 893q4o18vOw+8kN7gFGON8uu02ZA/8ppgEAMmaBWdK/DOvEXHazlYgNML7ht2i1Cyy
	 O6yJ7cyWw+1OrGZ4uuhsz5N8wdapU7k4+X2q0l4M9ZjQskSw/LoSaHhXFDPspNfFxV
	 fLKDuvxNm+crtRVq8DeIlOm8ItKQ0H3VJA8R0yPIOP2ldUdSBDEo0BScQC+y6JCw5h
	 n2lByM+/nZXgA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: renpanpan <renpanpan@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Fix card name for CVT Touch
 Device (1ff7:0f33)
Date: Mon, 21 Dec 2026 11:55:55 -0500
Message-ID: <20261221171316.1184659-440-sashal@kernel.org>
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
Message-ID-Hash: 6QNMSBJYQZ7HHBOULRHAF2DDCWMI3UR3
X-Message-ID-Hash: 6QNMSBJYQZ7HHBOULRHAF2DDCWMI3UR3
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6QNMSBJYQZ7HHBOULRHAF2DDCWMI3UR3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: renpanpan <renpanpan@kylinos.cn>

[ Upstream commit 3a2be9a1c44c14a6836a5c551c350c1b0a147dcf ]

The CVT Touch Device (1ff7:0f33) is a USB composite device (HID + UAC
audio). Its iProduct string "Touch Device" is generic and does not
identify the audio function. Windows names the audio function
"MAXHUB Speaker" from the UAC OUTPUT_TERMINAL iTerminal descriptor.

Add a quirk entry to override the card shortname to "MAXHUB Speaker"
with QUIRK_NO_INTERFACE to preserve normal stream and mixer creation.

Signed-off-by: renpanpan <renpanpan@kylinos.cn>
Link: https://patch.msgid.link/20261027090913.37647-1-renpanpan@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3a2be9a1c44c` to the checked-out Linux v7.3.6 tree.** ALSA
identifies the speaker on USB device `1ff7:0f33` as “Touch Device.” The
author tested the quirk on an MT81C and confirmed that
`/proc/asound/cards` displayed “MAXHUB Speaker.” The patch applies
cleanly, and a local before-and-after test confirmed that only the
target AudioControl interface acquired the override. The compatibility
risk is limited to configurations that identify this card by its old
name or automatically generated ALSA ID. [Hardware test
report](https://lore.kernel.org/linux-
usb/20261030121740.250336-1-rppxj178543@163.com/) · [Author’s
confirmation](https://lore.kernel.org/linux-
usb/20261102030359.17222-1-rppxj178543@163.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `ALSA: usb-audio`. Verb `Fix`. The stated intent is to
identify the audio function of one CVT composite device. |
| 1.2 | All trailers, in order, are `Signed-off-by: renpanpan
<renpanpan@kylinos.cn>`, `Link:
https://patch.msgid.link/20261027090913.37647-1-renpanpan@kylinos.cn`,
and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There are no `Fixes`,
`Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
trailers. Hardware test evidence appears separately in the discussion. |
| 1.3 | The author reports that the device-level `iProduct` names the
composite device “Touch Device,” while the audio output terminal
identifies the speaker as “MAXHUB Speaker.” ALSA exposes the former as
the card name. The message gives no affected kernel version, crash, or
playback failure. |
| 1.4 | The subject accurately describes the fix. The diff corrects
identification and contains no hidden resource, locking, or error-path
change. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One hunk in `sound/usb/quirks-table.h`, **21 additions and 0
deletions**. It adds one entry to `usb_audio_ids[]`. No function
changes. |
| 2.2 | Before the patch, the generic AudioControl match supplies no
product-name override. Afterward, the earlier entry matches the vendor,
product, interface class, and interface subclass and supplies `MAXHUB
Speaker`. The HID interface fails the class check. |
| 2.3 | This is a hardware naming quirk. `usb_audio_make_shortname()`
uses the supplied `product_name`. In `usb_audio_probe()`,
`QUIRK_NO_INTERFACE` leaves `err` positive, so probe proceeds to
`snd_usb_create_streams()` and `snd_usb_create_mixer()`. [Naming
code](/home/sasha/linux-cve/sound/usb/card.c:615) · [Probe
code](/home/sasha/linux-cve/sound/usb/card.c:1055) |
| 2.4 | The change is narrowly matched and introduces no descriptor
parsing. The shortname also feeds the longname and, by default, the ALSA
card ID. That gives the rename a small but concrete compatibility cost.
[Longname construction](/home/sasha/linux-cve/sound/usb/card.c:682) ·
[Card registration](/home/sasha/linux-cve/sound/core/init.c:937) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the adjacent entries to Arturia commits
`0da18c2dd1cc` and `31183edd9cb3`. Neither introduced the CVT issue. The
`iProduct` fallback already existed in `1da177e4c3f4` (v2.6.12-rc2). The
first release in which this particular hardware exhibited the problem is
unknown. |
| 3.2 | No `Fixes` target to follow. The evidence identifies a missing
device-specific override, with no identified regression commit. |
| 3.3 | Recent table history includes MicroBook II and PreSonus fixes.
The neighboring upstream changes concern other devices. The candidate is
a standalone patch. |
| 3.4 | The path-limited author search found this one commit by
renpanpan in upstream `sound/usb` history and none at local `HEAD`.
`MAINTAINERS` lists Takashi Iwai, the committer and second signatory, as
a SOUND maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:25610) |
| 3.5 | Both the product-name override and `QUIRK_NO_INTERFACE` handling
exist locally. The history search, clean application, and successful
object build identified no prerequisite. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the October 27 submission by patch ID. `-a`
found v1. A separate October 29 posting has the identical patch ID. Iwai
accepted the patch on October 31. The retrieved submission thread
contains no objection, requested revision, or stable nomination. [Submis
sion](https://patch.msgid.link/20261027090913.37647-1-
renpanpan@kylinos.cn) · [Maintainer
reply](https://lore.kernel.org/all/87wlqxrh6n.wl-tiwai@suse.de/) |
| 4.2 | `b4 dig -w` and the saved headers show the submission went to
Takashi Iwai and Jaroslav Kysela, with `alsa-devel`, `linux-kernel`, and
the author copied. Iwai personally replied. |
| 4.3 | The author reported testing on an MT81C running Kylin V10-SP1,
then explicitly confirmed the corrected `/proc/asound/cards` output.
This establishes one tested system. The thread gives no broader
affected-user count. [Test report](https://lore.kernel.org/linux-
usb/20261030121740.250336-1-rppxj178543@163.com/) · [Observed
result](https://lore.kernel.org/linux-
usb/20261102030359.17222-1-rppxj178543@163.com/) |
| 4.4 | A separate discussion considered reading `iTerminal` for
composite devices generally. Iwai accepted the per-device fix, and the
author deferred the general change after confirming the quirk resolved
the issue. No companion patch is needed. [Maintainer’s
explanation](https://lore.kernel.org/linux-usb/87bj89reo9.wl-
tiwai@suse.de/) |
| 4.5 | A stable-list archive search for the device ID and both
identifying names returned no match. I found no stable-specific
nomination or objection in the material retrieved. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No function is added or modified. The affected data is the
`usb_audio_ids[]` table included by `card.c`. [Table and driver
registration](/home/sasha/linux-cve/sound/usb/card.c:1326) |
| 5.2 | USB core consumes the table during interface binding and calls
the registered `usb_audio_probe()`. Within the driver,
`find_last_interface()` also matches against the table, and
`get_alias_quirk()` scans it for configured aliases. |
| 5.3 | On first card creation, `snd_usb_audio_create()` calls
`usb_audio_make_shortname()` and `usb_audio_make_longname()`. The
shortname helper checks the device-name preset, then the quirk product
name, then the USB product string. This USB ID has no competing preset.
|
| 5.4 | The path is USB interface binding → `usb_audio_probe()` → card
creation → card naming. Userspace can observe the result through
`/proc/asound/cards` or `SNDRV_CTL_IOCTL_CARD_INFO` with access to the
corresponding interface. [USB probe dispatch](/home/sasha/linux-
cve/drivers/usb/core/driver.c:399) · [ALSA control
result](/home/sasha/linux-cve/sound/core/control.c:889) |
| 5.5 | The local driver already overrides ambiguous USB product names.
For example, its name table gives two devices reporting “USB Sound
Device” distinct card names. [Existing examples](/home/sasha/linux-
cve/sound/usb/card.c:529) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`.
The local naming fallback is present. A before-patch test using the
reported product string returned **Touch Device** for the target
AudioControl interface. |
| 6.2 | `git apply --check --verbose` succeeded at line 4135 with a
−302-line offset. No edits were needed. Kbuild compiled the patched
local `sound/usb/card.c` into `card.o` in a temporary directory. |
| 6.3 | Searches of local USB-audio code and path-limited history found
no CVT or MAXHUB override. The other local `0x1ff7` entry is for product
`0x0f81`, a webcam. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | ALSA USB audio is an **IMPORTANT** device-driver subsystem. The
affected population for this change is one USB product. |
| 7.2 | The last 20 local `sound/usb` commits show active maintenance,
including mixer, synchronization, boot-quirk, and device-specific fixes
in November 2026. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users of `1ff7:0f33` with
`CONFIG_SND_USB_AUDIO` built in or loaded as a module. |
| 8.2 | The naming issue occurs during ordinary card creation when the
device supplies the reported product string. It requires no timing
window or privileged application action. An application with ALSA
control-device access can read the resulting name. |
| 8.3 | **LOW severity.** The verified failure is a misleading speaker
name during device identification. The hardware report documents the
visible correction. It reports no loss of audio, crash, or corruption. |
| 8.4 | **Modest benefit, low risk, favorable trade-off.** The practical
risk is a configuration tied to the old name. With no explicit card ID
or naming collision, ALSA derives the ID from the last word, so `Device`
becomes `Speaker`. I found no report of an actual configuration break.
[ID derivation](/home/sasha/linux-cve/sound/core/init.c:692) · [ID
assignment](/home/sasha/linux-cve/sound/core/init.c:937) |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For:** observed hardware issue, confirmed correction, precise
interface match, successful local build and tests, maintainer
acceptance. **Against:** low severity and a possible name-based
configuration change. **Unresolved:** first affected release, installed
population, and prevalence of configurations using the old ID. |
| 9.2 | Stable-rule results are below. |
| 9.3 | The applicable exception is a **hardware-specific quirk** in an
existing driver. The local stable rules explicitly include hardware
quirks. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.4 | The tested correction and narrow match justify backporting the
upstream patch as written to v7.3.6. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Author’s hardware test,
local object build, and before-and-after matching tests. |
| 2. Fixes a real user-visible bug | **PASS** | The author confirmed the
corrected speaker name in `/proc/asound/cards`. |
| 3. Serious failure | **FAIL** | The demonstrated impact is
identification. The hardware-quirk exception applies. |
| 4. Small and contained | **PASS** | One table entry, one file, 21
added lines including comments. |
| 5. No new feature or API | **PASS** | Uses the existing product-name
override and probe behavior. |
| 6. Applies to the local tree | **PASS** | Clean application and
successful compilation against this checkout. |

### Verification

- **Phase 1.** Located the exact subject on `origin/master`. `git show`
  verified the author, committer, full body, trailers, and diff against
  the supplied candidate.
- **Phase 2.** Inspected the one-hunk patch with `git show --numstat
  --patch`. Read the match flags, shortname precedence, longname
  construction, and stream/mixer branch.
- **Phase 3.** Ran line-limited blame on the insertion site, naming
  helper, and probe branch. Read the original `iProduct` fallback and
  its Makefile version. Checked path-limited file, function, and author
  history, `MAINTAINERS`, and ancestry of the existing naming and probe
  code.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the two-
  message submission thread and the related Linux USB discussion.
  Compared both posted diffs with the commit using `git patch-id
  --stable`. All three yielded
  `844ac64bc4018eed877b09d82b2a99f80c8fd17d`. Direct web access failed,
  but b4/liblore retrieved the messages. The stable-list query returned
  no match, and a control query returned results.
- **Phase 5.** Semcode was unavailable. Used `git grep` and source
  inspection to trace USB matching and probe dispatch, ALSA card
  creation and registration, proc output, the control ioctl, and
  comparable naming overrides.
- **Phase 6.** Verified `HEAD` using `git describe`, the release commit,
  and the Makefile. Searched for competing fixes, dry-applied the patch,
  and built the affected object from a patched temporary copy. A host-
  side harness exercised the local USB match routines, driver table, and
  shortname helper with synthetic descriptors. All five cases passed
  before and after patching. Only target AudioControl acquired the
  override. Target HID and AudioStreaming had no direct table match, and
  changing either vendor or product retained generic naming.
- **Phase 7.** Read the SOUND maintainer entry, USB-audio Kconfig and
  Makefile, and the 20 most recent local subsystem commits.
- **Phase 8.** Checked default card-ID derivation and how ALSA exports
  the shortname, longname, and ID. No target unit was attached locally.
  Physical-device confirmation comes from the author. Local playback and
  mixer operation on that hardware remain unverified.
- **Phase 9.** Compared the results with the checked-out stable rules.
  The test builds used temporary files, and the final tracked-worktree
  check was clean.

**YES**

 sound/usb/quirks-table.h | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/sound/usb/quirks-table.h b/sound/usb/quirks-table.h
index 9f5b06ebdfc8e..e6099b431b136 100644
--- a/sound/usb/quirks-table.h
+++ b/sound/usb/quirks-table.h
@@ -4245,6 +4245,27 @@ QUIRK_RME_DIGIFACE(0x3fa0),
 	}
 },
 
+/*
+ * CVT Touch Device (1ff7:0f33) is a USB composite device with HID + UAC
+ * audio interfaces. The device iProduct is "Touch Device" but Windows
+ * displays the audio function as "MAXHUB Speaker" (from iTerminal).
+ * Override the card shortname to match the Windows display name, while
+ * keeping normal stream/mixer creation (ifnum = QUIRK_NO_INTERFACE).
+ */
+{
+	.match_flags = USB_DEVICE_ID_MATCH_DEVICE |
+		       USB_DEVICE_ID_MATCH_INT_CLASS |
+		       USB_DEVICE_ID_MATCH_INT_SUBCLASS,
+	.idVendor = 0x1ff7,
+	.idProduct = 0x0f33,
+	.bInterfaceClass = USB_CLASS_AUDIO,
+	.bInterfaceSubClass = USB_SUBCLASS_AUDIOCONTROL,
+	.driver_info = (unsigned long) &(const struct snd_usb_audio_quirk) {
+		.product_name = "MAXHUB Speaker",
+		.ifnum = QUIRK_NO_INTERFACE,
+	}
+},
+
 #undef QUIRK_AF16RIG_CLOCK
 #undef QUIRK_AF16RIG
 
-- 
2.53.0

