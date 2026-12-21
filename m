Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA3D606A642
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=otZIvlMS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncUl7Hh7
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 0A2806090D;
	Mon, 21 Dec 2026 19:03:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 0A2806090D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876231;
	bh=6uGwFAgDSEWTgrjAe4MzfL60hEEvXgGnx7rU7w6KW/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=otZIvlMSZfp8XDedwu3I7XnC0Jx6JLOXnqMlv+otc8q1DEtNZjXxqib8LduIzN4bL
	 j4vHDomHrnUpZSVULKmPTVDVykw1fg822QRkbAPhTmydR1QUrtRKcz+Ub+ffutxRDg
	 wb3TwSrgq5QnmCu1strkr4acnnoqoK7k3SKO2x4U=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2FCC8F89CBA; Mon, 21 Dec 2026 18:49:05 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 04ECBF89CBA;
	Mon, 21 Dec 2026 18:49:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9B1A4F89AC7; Mon, 21 Dec 2026 18:48:59 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875338;
	b=G0KlIDnh3Tn8DyPc4gqZdq3QOwVA6XHVYf3D3skqhlwVWk13R5NI4F6nYKprPysnLjVs
	 wex5CfAAZrYQBbqXkFjr7sTbo+0tG3B8KgLLxioAqevG2KgNrcgmIwQdxv9hn9Aevke3g
	 7Dwpdi5F8zpj5QZ6RPBoc+ucMf6zg424wr8xqHhtLpNe6IQIOB6dwHoxuoLgJ4kQbBM7u
	 gW9UYxsaQAIGkjY1jKHQyjPjvHbonnScW9MtxmZ7yRRJY8U6KBFs7bj1l2mCxgav09Os/
	 hgMFqOnHkzsj3+U3rSAd0Q7RWnlB8QzSMiG587AiFV44Qt+OMdsq5tUXEwMSDHNaJ3A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875338;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=6uGwFAgDSEWTgrjAe4MzfL60hEEvXgGnx7rU7w6KW/E=;
	b=MJFSrow5iRA1ezD8kVit2k+EoJQk/j5mjdXEttgYFAmhmlX4DKDQq8RILgCbco6l6nd5
	 wQNtl5CSKC9ILALnKGNx+g3RUSdq2lUNcDeRGe5VdJ8Laosew3lIrsAPNYjD25UgGvlO7
	 KqWqNBpdz0rgNEBu85UnS2kD/PmK9QAxku8WKAo+rq+MRypUkzEGOObAQMlBRoIZQOLp4
	 wrd32j+uum0SG2KPaE6/n5V9qx6CfBZnsyapnwlcrvM2vaJEh/Px8ntwgiQJyVZ5RmTsw
	 n2lEk403WMBuBzbd3vxgDI1gjZg7989VVfH/Fwhq3BVpVCWy+tgdnqfxu6cMk4rLNbw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ncUl7Hh7;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BF4EAF89619
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:48:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BF4EAF89619
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ncUl7Hh7
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42406459B1;
	Mon, 21 Dec 2026 17:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287A71F000DE;
	Mon, 21 Dec 2026 17:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875335;
	bh=KY8863SR0RU+sI399adBibO+uuevLXXTHoPjaAS0Al0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ncUl7Hh7FEhXxzo2tKBqaAMHSOXBA6pIiiTjFrU3Z0QmkuD1988edeYyTr2LQANl3
	 MNGGnprewy9lyvnmQuZ+CM4rxWIfWaOBOcxOy87wZPSttV4GDxLzP9QfEEV7wady9f
	 36C7OOehxpAc1Wme1VHMYn6DBPoKHVVvz0UOFq/Pi0Nsd1ykMe6UWiYfIsFc9W9yZK
	 DxYox4uWtNwFdVsdmM51HXSv4Prpo/3LbTS4BnyoFU1e5j2j5Y9bS/gsu/EQKvvGdf
	 a7NbxAqIMGFZzpej0MKfEI1JlCdUtBkrpPxL+KSow77VRbIErpwGjLNSOlY7vDy60G
	 xBheBIGhwPSMQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Gianluca Boiano <morf3089@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Enable native DSD for Fosi Audio
 DS2
Date: Mon, 21 Dec 2026 12:07:58 -0500
Message-ID: <20261221171316.1184659-1163-sashal@kernel.org>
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
Message-ID-Hash: TJIUFVRWDX7EGGYVIM2YKMYBDMJ2LVXT
X-Message-ID-Hash: TJIUFVRWDX7EGGYVIM2YKMYBDMJ2LVXT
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TJIUFVRWDX7EGGYVIM2YKMYBDMJ2LVXT/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Gianluca Boiano <morf3089@gmail.com>

[ Upstream commit e3abb03776197a9a4e2a92ac659b18bb10afa899 ]

The Fosi Audio DS2 (USB ID 262a:0001, Savitech controller with a
Cirrus Logic CS43131 DAC) exposes a UAC2 RAW_DATA playback altsetting
(altset 4, bmFormats 0x80000000, 32-bit subslot), but ALSA reports it
as SPECIAL without the DSD_RAW quirk, preventing native DSD playback.

Add the device to the quirk flags table with QUIRK_FLAG_DSD_RAW, as
already done for the ddHiFi TC44C (262a:9302) using the same vendor's
controller. With the quirk enabled, altset 4 is exposed as DSD_U32_BE
and stereo DSD64, DSD128 and DSD256 streams (88200, 176400 and 352800
frames/s) play through it.

Tested using snd-usb-audio quirk_flags=262a:0001:DSD_RAW on
Linux 7.3.5.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
Link: https://patch.msgid.link/20261123011401.1545242-1-morf3089@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e3abb03776197` to the checked-out v7.3.6 tree.** Its USB-
audio driver already knows how to play native DSD, but it lacks the
entry that identifies `262a:0001` as capable of it. The author verified
three native DSD rates on the DS2 using the same flag. The two-line
patch applies cleanly. A second DAC reported under the same USB ID is
the main scope consideration, and its owner independently reported that
it needs the same quirk. [DS2 submission](https://patch.msgid.link/20261
123011401.1545242-1-morf3089@gmail.com) · [Same-ID JM45 report](https://
lore.kernel.org/all/CACRap3VsCceAkuudzkMFY=DKUBt2fajzkUkjwx-
xUGJ1GQk8aw@mail.gmail.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: usb-audio`. Action `Enable`. The
  stated intent is to make native DSD playback available on the Fosi
  Audio DS2.
- **1.2 Record:** The three trailers are `Signed-off-by: Gianluca Boiano
  <morf3089@gmail.com>`, `Link:
  https://patch.msgid.link/20261123011401.1545242-1-morf3089@gmail.com`,
  and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. The test is
  described in the body. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers.
- **1.3 Record:** The author reports that playback altsetting 4
  advertises UAC2 `RAW_DATA` (`bmFormats=0x80000000`) with a 32-bit
  subslot. ALSA exposes it as `SPECIAL`, so applications cannot select
  native DSD. On Linux 7.3.5, setting `quirk_flags=262a:0001:DSD_RAW`
  exposed `DSD_U32_BE` and played stereo DSD64, DSD128, and DSD256 at
  88,200, 176,400, and 352,800 frames/s. [Author’s test report](https://
  patch.msgid.link/20261123011401.1545242-1-morf3089@gmail.com)
- **1.4 Record:** “Enable” describes a hardware recognition fix. The
  device already supplies the playback mode, and the driver already
  implements its ALSA format. The missing piece is the association
  between them.

### Phase 2 — Diff

- **2.1 Record:** One hunk in `sound/usb/quirks.c`, **+2/−0**. It adds
  one initializer to `quirk_flags_table[]`. No function changes.
- **2.2 Record:** During normal device initialization, `262a:0001`
  currently has no matching table entry. The new row sets
  `QUIRK_FLAG_DSD_RAW`. When the driver parses the reported raw
  altsetting, the existing helper returns `SNDRV_PCM_FMTBIT_DSD_U32_BE`,
  and the format parser replaces `SPECIAL` with that format. [Table
  lookup](/home/sasha/linux-cve/sound/usb/quirks.c:2739) · [Format
  selection](/home/sasha/linux-cve/sound/usb/format.c:158)
- **2.3 Record:** This is a hardware quirk for format identification.
  The driver requires both the device flag and `fp->dsd_raw`. An
  ordinary PCM altsetting without the raw descriptor bit does not
  satisfy that condition. [Raw-bit parsing](/home/sasha/linux-
  cve/sound/usb/format.c:60) · [DSD quirk condition](/home/sasha/linux-
  cve/sound/usb/quirks.c:2113)
- **2.4 Record:** The change uses the same macro and flag as the
  adjacent ddHiFi TC44C entry. Its scope is the exact VID:PID, which can
  cover multiple product names. The JM45 report below directly bears on
  that risk. [Existing entry](/home/sasha/linux-
  cve/sound/usb/quirks.c:2530)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `68e851ee4cfd2` as the change that
  moved generic raw-DSD detection into `quirk_flags` for v5.15.
  `c84bd6c810d18` added the neighboring ddHiFi entry for v6.13. Neither
  establishes when the DS2 first needed recognition. The omission is
  directly verifiable at the local series base, v7.3.
- **3.2 Record:** There is no `Fixes:` target to investigate. This is a
  missing hardware ID, with no identified regression-introducing commit.
- **3.3 Record:** Local file history contains equivalent DSD entries for
  Cambridge Audio streamers (`4e1462e7cd6a9`) and HiBy FC4
  (`d24b03248ac6f`). The upstream submission is a standalone patch.
- **3.4 Record:** A path-limited author search through the candidate
  found this as Gianluca Boiano’s only commit under `sound/usb`. The
  local `MAINTAINERS` file lists Takashi Iwai and Jaroslav Kysela for
  sound. Iwai committed the change. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** All prerequisites are present at `HEAD`, including
  `DEVICE_FLG`, `QUIRK_FLAG_DSD_RAW`, exact-ID matching, and raw-DSD
  format selection. The ddHiFi entry provides precedent rather than a
  functional dependency.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the submission by patch ID. `-a`
  found one revision, v1. The retrieved thread contains the patch and
  Iwai’s reply accepting it upstream. It contains no objection,
  requested revision, or stable nomination. [Submission](https://patch.m
  sgid.link/20261123011401.1545242-1-morf3089@gmail.com) · [Maintainer
  reply](https://lore.kernel.org/all/87wlq3diqb.wl-tiwai@suse.de/)
- **4.2 Record:** The original went to Iwai, with Kysela, `linux-sound`,
  and `linux-kernel` copied. Iwai replied. The thread provides no
  independent review or test from the other recipients.
- **4.3 Record:** The linked submission documents the DS2 owner’s test.
  A separate May report from Alejandro Barros Argibay identifies a
  **Savitech JM45 with the same `262a:0001` ID**. He supplied
  `/proc/asound` output showing altsetting 4 as `SPECIAL` and reported
  native DSD64/128/256 playback with the quirk, checked against the DAC
  indicator and ALSA `hw_params`. These are two hardware reports under
  one ID. [JM45 report](https://lore.kernel.org/all/CACRap3VsCceAkuudzkM
  FY=DKUBt2fajzkUkjwx-xUGJ1GQk8aw@mail.gmail.com/)
- **4.4 Record:** The submission is an unnumbered `[PATCH]`. Searches by
  subject and author found no companion patch or later revision.
- **4.5 Record:** Stable-list searches by DS2 subject, USB ID, and JM45
  returned no matching discussion. The verdict rests on the hardware
  evidence and local code.

### Phase 5 — Code semantics

- **5.1 Record:** The only modified object is `quirk_flags_table[]`. Its
  direct consumer is `snd_usb_init_quirk_flags_table()`.
- **5.2 Record:** The initialization chain is `usb_audio_probe()` →
  `snd_usb_audio_create()` → `snd_usb_init_quirk_flags()` →
  `snd_usb_init_quirk_flags_table()`. The table is consulted when
  creating the card. [Probe](/home/sasha/linux-
  cve/sound/usb/card.c:1011) · [Flag initialization](/home/sasha/linux-
  cve/sound/usb/card.c:710)
- **5.3 Record:** The table lookup ORs the matching flag into
  `chip->quirk_flags`. Later, `parse_audio_format_i_type()` marks a UAC2
  raw altsetting and calls `snd_usb_interface_dsd_format_quirks()`. The
  author’s named module option sets the same flag through the existing
  option parser. [Option handling](/home/sasha/linux-
  cve/sound/usb/quirks.c:2764) · [Format parser](/home/sasha/linux-
  cve/sound/usb/format.c:60)
- **5.4 Record:** Probe creates the USB streams and parses their
  alternate settings. ALSA publishes the resulting format mask on PCM
  open. Playback hardware-parameter selection checks the requested
  format against that mask, so the missing DSD bit prevents an
  application from choosing that mode. [Stream
  parsing](/home/sasha/linux-cve/sound/usb/stream.c:1204) · [Published
  mask](/home/sasha/linux-cve/sound/usb/pcm.c:1119) · [Format
  matching](/home/sasha/linux-cve/sound/usb/pcm.c:101)
- **5.5 Record:** The ddHiFi, Cambridge Audio, and HiBy entries all use
  the same `DEVICE_FLG(..., QUIRK_FLAG_DSD_RAW)` pattern. The ddHiFi has
  the same vendor ID and a different product ID.

### Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is exactly **v7.3.6**, `1a0388846138e`. Both
  v7.3 and this checkout contain the raw-DSD handler. Their only
  `0x262a` entry under `sound/usb` is `0x9302`; neither matches
  `0x0001`.
- **6.2 Record:** `git apply --check --index --verbose` succeeded on the
  upstream diff. The hunk has a 279-line offset and needs no edits.
  Comparing the relevant driver files between the author-tested v7.3.5
  and local `HEAD` showed only an unrelated Behringer boot-quirk change.
- **6.3 Record:** Exact device-name and ID searches of local source and
  path-limited history found no equivalent fix. The existing module
  option provides a manual workaround.

### Phase 7 — Subsystem

- **7.1 Record:** ALSA USB audio is an **IMPORTANT**, hardware-specific
  driver. `CONFIG_SND_USB_AUDIO` builds it into the kernel or as `snd-
  usb-audio`. [Kconfig](/home/sasha/linux-cve/sound/usb/Kconfig:13)
- **7.2 Record:** The latest 20 local `sound/usb` commits show active
  maintenance, including device quirks, descriptor validation, and mixer
  fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of matching USB audio
  hardware who want native DSD playback. The DS2 and JM45 are documented
  examples.
- **8.2 Record:** With the default driver settings, the classification
  occurs when the card is probed. The failure is visible whenever an
  application with access to the PCM playback device requests native
  DSD. It requires no timing window or privileged playback operation.
- **8.3 Record:** **MEDIUM severity.** An advertised playback mode is
  unusable through native ALSA format selection. The DS2 test
  demonstrates the practical impact at three rates. The JM45 owner also
  reported that userspace fell back to DoP or PCM conversion.
- **8.4 Record:** **High benefit for affected users, low backport
  risk.** The ID is shared, but both documented products need the same
  interpretation, and the descriptor check limits which altsettings
  change. The patch introduces no new transfer, timing, or locking
  logic.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the DS2 hardware
  test, the independent same-ID report, existing local driver support,
  and a clean application. The principal limitation is test coverage
  across other products or firmware revisions using this ID. I did not
  build the kernel or repeat physical playback on v7.3.6.
- **9.2 Record:** The six criteria evaluate as follows. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The author tested the same flag
on the DS2 at three rates. The relevant code matches the tested version.
|
| Real user-visible bug | PASS | Native DSD cannot be selected with the
default `SPECIAL` classification. |
| Important issue | PASS | Loss of a hardware playback mode. The local
rules expressly include hardware quirks. |
| Small and contained | PASS | One table entry, two lines, one file. |
| No new feature or API | PASS | Reuses the existing driver flag and
ALSA `DSD_U32_BE` format. |
| Applies to this tree | PASS | The upstream hunk passed the index and
working-tree applicability check. |

- **9.3 Record:** The applicable exception is an exact device ID added
  to an existing driver’s hardware-quirk table.
- **9.4 Record:** Backport the upstream change as written to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate in path-limited `origin/master` history.
`git show` verified the subject, author, committer, trailers, and
reported test. |
| 2 | `git show --numstat` and the unified diff verified +2/−0 and one
table hunk. Read the matching macro, lookup, raw-bit check, and format
replacement. `git diff --check` and `checkpatch.pl` passed. |
| 3 | Ran line-limited blame on the table, DSD helper, and UAC2 parser.
Inspected the flag and ddHiFi commits, checked their ancestry against
release tags and `HEAD`, and searched file and author history. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both messages in
the mbox. Direct web access failed and a raw `curl` request returned
HTTP 403. `b4` and `lei` retrieved the primary messages. Separate `lei`
searches covered the author, subject, USB ID, and stable list. |
| 5 | With no semcode tool available, used `git grep` and source
inspection to trace probe, format parsing, PCM open, and
`SNDRV_PCM_IOCTL_HW_PARAMS` through the USB playback callback. Checked
the existing ALSA format definition and sibling quirks. |
| 6 | Verified the exact tag, Makefile version, and `HEAD`. Searched
v7.3 and `HEAD` for the ID, compared v7.3.5 with `HEAD`, checked local
history for an equivalent fix, and dry-ran the upstream diff against the
index and working tree. |
| 7 | Read the sound maintainer entry, USB-audio Kconfig and Makefile,
and the latest 20 path-limited subsystem commits. |
| 8 | Cross-checked trigger and scope against the two hardware reports,
exact-ID lookup, per-altsetting raw flag, and PCM format selection.
Severity and risk are assessments from that evidence. |
| 9 | Checked upstream ancestry and the local stable rules.
**Unverified:** physical playback on v7.3.6, the first affected DS2
release, and behavior on additional same-ID hardware. |

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 6dfa262ab853d..55842484c706e 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2718,6 +2718,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_SET_IFACE_FIRST),
 	DEVICE_FLG(0x25aa, 0x600b, /* TAE1159 */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
+	DEVICE_FLG(0x262a, 0x0001, /* Fosi Audio DS2 */
+		   QUIRK_FLAG_DSD_RAW),
 	DEVICE_FLG(0x262a, 0x9302, /* ddHiFi TC44C */
 		   QUIRK_FLAG_DSD_RAW),
 	DEVICE_FLG(0x2772, 0x0502, /* Musical Fidelity M6s DAC */
-- 
2.53.0

