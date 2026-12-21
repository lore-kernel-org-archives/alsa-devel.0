Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE47606A69C
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aOnmMbcE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVRHbnOs
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3C6D4606FD;
	Mon, 21 Dec 2026 18:56:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3C6D4606FD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797875804;
	bh=2eAoUX3vkeyGyQqVMEeytZ4GZaP4ibEznOwjdLr9qFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=aOnmMbcEzYKeC+Js1Ss2Kf9+5lPEauI3F1SW1iBZdii7E9dPytm9zZhB3Nm02Z8Gk
	 4kQgSW0Cmx3LV6RvvdUXuF1r8h3GO/EUNXKlldyh93nzbiwimOBousRt6do12XRR46
	 8zcNaB4hoHPKvvbp8h+pOna1GU6wlNJokZ6m31yg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AC666F899B5; Mon, 21 Dec 2026 18:43:40 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 16998F89BC8;
	Mon, 21 Dec 2026 18:43:40 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 19F05F89BAF; Mon, 21 Dec 2026 18:43:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797875012;
	b=IJletrX5YF1FkbWv4GEdhGPXB5bb3UHMzlXLzAOEIKNOFH/p8SxWuv+R01bZms12ch02
	 WeSa7CiNtaLQHpEvb3VBVPEzJnslDbzIRCqS0lxZCFAtl994dLHSXvO9pPNRcA42jTeJ8
	 z5XCcuEzwSxMBKdAUUCgOQj1oUYk7DR/oysBWkBdDzh8i9jFFzX+10knsCodeHawcmoPw
	 J2Guxv1NIZCWVbcJ4IYXiLtXF9EYz7qI+RzsPqZmQLnwxA3jnpzYsKfaQF49GmLiUyZyJ
	 hcwbxDrAYBNSa/84fmA4mieQFGFC3PsuoXR1bmcN+8oGpT+irEw8eeI5edneAvpD6xQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797875012;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2eAoUX3vkeyGyQqVMEeytZ4GZaP4ibEznOwjdLr9qFs=;
	b=P6QW+195m6hpBxBdC802GaC50P0C0WRwgm/T8qhIKs2H8ZE9pnQeYSthnCEExj+zEsc4
	 imWXEhf6zayKzAdY6kkHByyIKyk4L5Dn3lrY3i7RwJPPG8HouShfhSJYpXNkD0MViNDNO
	 FTsUdE6IGznefTHCkNora7gCHu/KqxetFDpuWXxKGrtMw+vwKZfJ89BfOhZL8RkpmhKIG
	 B+L3clclI+WvVOlPHF67WoIZOdo0VnYsOYuLLpcbkCSKMJ/0XWjtCXavA7/JvIcyrA3mK
	 KlZvhIiHRTlxvmZB0bmnKxm+Qng+4cxAFlJpJbGAkY16yDQmolwA3PbW1zjrFlbmSPw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iVRHbnOs;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EB716F899B4
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:43:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EB716F899B4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iVRHbnOs
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4E16626B8;
	Mon, 21 Dec 2026 17:43:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 693B71F000DD;
	Mon, 21 Dec 2026 17:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875009;
	bh=mC6xuGJ+299qwJZ1ZuExB4aM6wkqIAAidiC0y6Zyzm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iVRHbnOsZcym/cy6Maonv+Zf7Xw2bvot1GEpEvu9IGrqsSf8Sa4Zc6YwYzWYw/Imu
	 7YXsiJe2cfiRc2nzHcqq5yTdkc+xJNnl77bDVcMXb1Ao343JA2r0D8XUuP1ADftJLR
	 41bSYN5oy8pAMhyDGrpgg44LrgynI+FnDkKmEk2PhWQz99Ad3h4HtTxoNQYLo0/tyB
	 vwz+2HR8yX33fNipTecbgPqFKBtMCQvbuOC+bTnV/poLqK/97hQSEyWUq/r+dv9nsH
	 K/NlUGLD1e/sLTXegZhWi5InXFsTE2JjMjuSpV+xsAg4p6feia1YmomkjgXx5y6ZXc
	 EhjISwPD+oqbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Brett <brettwstevens69@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda/realtek: Add quirk for Lenovo Yoga
 Pro 7 14ASP9
Date: Mon, 21 Dec 2026 12:05:05 -0500
Message-ID: <20261221171316.1184659-990-sashal@kernel.org>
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
Message-ID-Hash: H2MM7MAUOGR2IFGUO4O6I2YRKBMHCTVA
X-Message-ID-Hash: H2MM7MAUOGR2IFGUO4O6I2YRKBMHCTVA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/H2MM7MAUOGR2IFGUO4O6I2YRKBMHCTVA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit 8837de32d316e17f9e78df642457614eeb600956 ]

Lenovo Yoga Pro 7 14ASP9 (ALC287, codec SSID 17aa:3903) has a silent
bass speaker.  Its PCI SSID 17aa:38a7 is shared with Y780P AMD YG dual,
so it matches ALC287_FIXUP_TAS2781_I2C instead of the bass-speaker
fixup. Match on codec SSID to apply
ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN.

Reported-by: Brett <brettwstevens69@gmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222007
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261118015552.201306-4-zhangheng@kylinos.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `8837de32d316` to the checked-out **Linux v7.3.6** tree. I
tested its actual quirk lookup before and after the patch. With PCI
subsystem ID `17aa:38a7`, the Yoga’s codec ID `17aa:3903` was the only
one of 65,536 Lenovo codec subdevice IDs whose result changed. It
switched from the TAS2781 amplifier fixup to the existing Yoga bass-
speaker fixup. The upstream commit applies cleanly. Restored audio on
the physical laptop remains unverified. [Hardware
report](https://bugzilla.kernel.org/attachment.cgi?id=310841) ·
[Upstream submission](https://patch.msgid.link/20261118015552.201306-4-
zhangheng@kylinos.cn)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ALSA: hda/realtek`, verb `Add`. The intent is to
restore the Lenovo Yoga Pro 7 14ASP9’s silent bass speaker by selecting
the correct board quirk. |
| 1.2 Tags | `Reported-by: Brett <brettwstevens69@gmail.com>` · `Closes:
https://bugzilla.kernel.org/show_bug.cgi?id=222007` · `Signed-off-by:
Zhang Heng <zhangheng@kylinos.cn>` · `Signed-off-by: Takashi Iwai
<tiwai@suse.de>` · `Link:
https://patch.msgid.link/20261118015552.201306-4-zhangheng@kylinos.cn`.
These are all the trailers. There is one human reporter and no formal
`Tested-by`, `Reviewed-by`, `Acked-by`, `Fixes`, or stable `Cc`. |
| 1.3 Body | The Yoga and Y780P share PCI ID `17aa:38a7`. Automatic
selection gives the Yoga `ALC287_FIXUP_TAS2781_I2C`, leaving its bass
speaker silent. The author identifies codec ID `17aa:3903` as the
discriminator. The commit names no affected kernel version and contains
no crash trace. |
| 1.4 Hidden fix | The subject describes a table addition. The body and
reporter identify a concrete loss of speaker output during ordinary use.
[Bug 222007](https://bugzilla.kernel.org/show_bug.cgi?id=222007) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `sound/hda/codecs/realtek/alc269.c`,
**+2/−0**. One hunk adds a comment and an entry to `alc269_fixup_tbl[]`.
No function changes. |
| 2.2 Flow | Before the patch, automatic lookup reaches the Y780P PCI
entry. After the patch, it first checks the Yoga codec ID. A match
selects `ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN`. A different codec ID
can continue to the Y780P entry. This runs during normal codec probe. |
| 2.3 Mechanism | Hardware quirk selection is order-sensitive.
`HDA_CODEC_QUIRK` marks an entry for codec-SSID matching, and
`snd_hda_pick_fixup()` takes the first match. Adding the entry *after*
the shared PCI entry would leave the bug in place. [Local lookup
loop](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:1022) |
| 2.4 Quality | The change uses the existing exact-match macro and
fixup. The remaining compatibility question is whether another supported
machine reuses codec SSID `17aa:3903` and needs different routing. The
local Realtek table contains no competing entry for that ID. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame initially points to driver split `aeeb85f26c3b`.
Following the line into its predecessor identifies `3babae915f4c`, which
added the Y780P PCI entry. That commit first reached a mainline release
in v6.6 and is an ancestor of local `HEAD`. This dates the colliding
entry. The earliest failure on an actual Yoga is unknown. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. I inspected
`3babae915f4c` directly and verified that it added the exact `17aa:38a7`
mapping still present locally. |
| 3.3 File history | Recent local changes include speaker fixes for
Alienware and Lenovo systems. Upstream, the adjacent commits
`66ffe55a5d3b` and `26868f2e598b` address THUNDEROBOT and HP machines.
The Yoga change stands alone. |
| 3.4 Author | Zhang Heng is a recurring Realtek contributor. Local
history includes Yoga speaker quirk `616fd322e024` and Legion quirk-
ordering fix `7e77c09e23da`. Signer and committer Takashi Iwai is listed
as a SOUND maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | `5b1913a79c3e` supplied codec-specific quirk
lookup, and `3790a3d6dbbc` supplied the Yoga bass-pin fixup. Both are
ancestors of local `HEAD`, and both implementations are present. No
additional commit is needed. |

### Phase 4 — Mailing list and hardware report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched by patch ID. The Yoga fix
was v1 patch 4/4 on November 11 and v2 patch 3/4 on November 18. The v2
cover says the Yoga change was unchanged. Stefan Binding’s objection
concerned an ASUS amplifier entry, which the author dropped. Iwai
accepted v2. I found no Yoga-specific objection, stable nomination, or
later revision in the retrieved discussion. [v1](https://patch.msgid.lin
k/20261111125637.1046581-4-zhangheng@kylinos.cn) · [v2 cover](https://pa
tch.msgid.link/20261118015552.201306-1-zhangheng@kylinos.cn) ·
[Maintainer reply](https://patch.msgid.link/87tslewb78.wl-tiwai@suse.de)
|
| 4.2 Recipients | `b4 dig -w` identified both SOUND maintainers,
Takashi Iwai and Jaroslav Kysela, the `linux-sound` and `linux-kernel`
lists, the author, and Brett. Iwai’s reply establishes his involvement.
Recipient status alone does not establish review by the others. |
| 4.3 Report | One reporter documented model `83HN`, ALC287, both
subsystem IDs, and kernel `7.2.3-arch1-3`. The main speakers played, but
the bass speaker was silent and playback sounded thin. Brett marked the
forced-fixup workaround unconfirmed on that machine. Zhang later
endorsed the test results and patch placement, without documenting a
post-patch listening test. Bugzilla recorded normal severity and P3
priority. [Reporter’s
attachment](https://bugzilla.kernel.org/attachment.cgi?id=310841) · [Bug
and follow-up](https://bugzilla.kernel.org/show_bug.cgi?id=222007) |
| 4.4 Series | The other v2 patches address THUNDEROBOT speaker resume,
HP Pavilion internal speakers, and HP mute LEDs. None supplies code
referenced by the Yoga entry. [Series cover](https://patch.msgid.link/20
261118015552.201306-1-zhangheng@kylinos.cn) |
| 4.5 Stable discussion | The stable archive returned older same-model
messages about AMD microphone detection. Searches by model and bug
number found no stable-specific request or objection concerning this
bass-speaker issue. [Earlier microphone patch](https://patch.msgid.link/
20250515222741.144616-1-talhah.peerbhai@gmail.com) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The changed object is
`alc269_fixup_tbl[]`. |
| 5.2 Caller | `alc269_probe()` is the table’s sole direct consumer. The
driver registers that probe for a codec ID table containing Realtek
ALC287 (`10ec:0287`). [Table lookup](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9458) · [Codec
ID](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9550) |
| 5.3 Callees | `snd_hda_pick_fixup()` selects the entry. At pre-probe,
the selected Yoga callback configures pin `0x17`, overrides its
connection list, and prefers DAC `0x02` for the bass speaker. Its
chained fixup adds the existing speaker verbs at probe. [Pin
callback](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:3653)
· [Fixup chain](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:6867) · [Fixup
dispatch](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:784) |
| 5.4 Reachability | On the normal HDA binding path,
`hda_codec_driver_probe()` calls the codec’s probe operation.
`alc269_probe()` selects the fixup and applies its pre-probe action
before parsing the audio configuration. The user hears the result during
ordinary playback. [HDA binding](/home/sasha/linux-
cve/sound/hda/common/bind.c:124) · [Probe sequence](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9481) |
| 5.5 Similar cases | The local table already places Yoga Slim 7 codec
ID `17aa:391a` ahead of shared PCI ID `17aa:38b4` and assigns it the
same bass-pin fixup. The Legion codec-specific entries also demonstrate
why placement matters. [Adjacent Lenovo quirks](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:8377) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` gives **v7.3.6**, commit
`1a0388846138`. The Y780P entry is present at line 8395. The unpatched
lookup test selected TAS2781 for the reporter’s exact PCI and codec IDs.
[Local Y780P entry](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:8395) |
| 6.2 Application | The upstream commit passes `git apply --check
--index --verbose` with a 213-line offset and needs no edit. The
expanded 20-line-context rendering in the question fails a literal
application because surrounding entries differ. Applying the upstream
commit itself resolves that context difference. |
| 6.3 Equivalent fixes | Local Realtek source and targeted history
searches found no `14ASP9` or `0x3903` fix. The existing same-model AMD
ASoC changes concern microphone capture. The before-patch lookup
confirms the speaker misselection persists. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects board-
specific speaker routing in the ALSA Realtek HDA codec driver. The
relevant build option is `CONFIG_SND_HDA_CODEC_ALC269` under Realtek HDA
support. [Kconfig](/home/sasha/linux-
cve/sound/hda/codecs/realtek/Kconfig:45) |
| 7.2 Activity | The latest 20 local Realtek commits include speaker,
microphone, and mute-LED fixes across multiple laptop models. The driver
is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the affected Yoga hardware running the
ALC269-family driver. One affected owner is documented. |
| 8.2 Trigger | Automatic codec probing with the reported IDs and no
overriding model selection. The failure is deterministic in the lookup
test. An unprivileged user experiences the symptom by playing audio
after probe. |
| 8.3 Severity | **MEDIUM.** One physical speaker remains silent during
normal use. The reporter verified that the main speaker pair still
plays. [Hardware
report](https://bugzilla.kernel.org/attachment.cgi?id=310841) |
| 8.4 Benefit and risk | **High benefit for affected owners, low
regression risk.** The patch selects the existing route for a documented
speaker failure. For the shared PCI ID, the before/after test found
exactly one changed codec subdevice ID. Physical playback and behavior
on any undocumented machine reusing the Yoga codec ID remain unverified.
|

### Phase 9 — Synthesis

**9.1 Record:** The owner’s hardware IDs and symptom, the reproduced
wrong selection on v7.3.6, the verified change to the intended fixup,
and the clean application support backporting. The principal limitation
is the absence of a documented listening test on the patched 14ASP9. The
test establishes routing selection, while the reporter establishes the
user impact.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Compiled and exercised
the local lookup implementation and full table before and after
patching, in both debug-verbose and normal configurations. Hardware
playback remains unverified. |
| 2. Fixes a real user bug | **PASS** | Brett documented a silent bass
speaker and the IDs that reproduce the wrong selection. |
| 3. Important issue | **PASS** | Persistent loss of a speaker is a
user-visible hardware failure. The local stable rules expressly include
hardware quirks. |
| 4. Small and contained | **PASS** | One table entry and one comment,
+2/−0 in one driver file. |
| 5. No new feature or API | **PASS** | The patch selects an existing
fixup using an existing macro. |
| 6. Applies to this tree | **PASS** | The upstream patch passes the
index-aware applicability check on v7.3.6. |

**9.3 Record:** The applicable exception is a **hardware quirk for an
existing driver**. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:12)

**9.4 Record:** The narrowly scoped selection change addresses a
reported failure on hardware supported by this tree. The decision rests
on the hardware report, local code, and differential test.

### Verification

- **Phase 1.** Used the Makefile, exact tag, and `git describe HEAD` to
  identify the tree. A path-limited subject search found no candidate on
  the local `master` ref and found `8837de32d316` on `origin/master`.
  `git show` verified the subject, body, authorship, and all trailers.
- **Phase 2.** Inspected the full commit diff, `--numstat`, both quirk
  macros, and the lookup loop. Confirmed one hunk, +2/−0, first-match
  behavior, and a clean `git diff --check`.
- **Phase 3.** Followed line-limited blame through the driver split.
  Path-limited history and `git show` identified the original Y780P
  entry, existing Yoga fixup, and codec lookup support. `git merge-base
  --is-ancestor` verified their history and local presence. File and
  author logs, adjacent commits, and `MAINTAINERS` established series
  and maintainer context.
- **Phase 4.** Ran `b4 dig` with the default, `-a`, `-w`, and `-m` modes
  and read both revision threads. Direct Lore HTML access failed, but
  `b4` retrieved the messages. Read Bugzilla’s report, comments,
  metadata, and attachment. Queried the stable archive by model, bug
  number, and date, and checked the separate AMD microphone discussion.
  No bass-specific stable discussion surfaced.
- **Phase 5.** Semcode was unavailable. Source searches and direct reads
  traced the ALC287 ID, driver binding, table consumer, lookup, pre-
  probe application, pin configuration, chained verbs, and sibling
  ordering.
- **Phase 6.** Checked local source, path history, candidate ancestry,
  and the index-aware dry run. Applied the upstream diff to a temporary
  copy of the `HEAD` file. Compared that copy with the original using
  the local lookup implementation and both complete quirk tables. All
  65,536 Lenovo codec subdevice IDs were checked at PCI `17aa:38a7` in
  both builds. Only `3903` changed. Separate assertions for the existing
  Legion and Yoga Slim selections also passed.
- **Phase 7.** Read Realtek Kconfig and Makefile entries and the latest
  20 path-limited subsystem commits. The checkout’s current `.config`
  disables Realtek HDA, so the test was a host-side lookup test.
- **Phase 8.** Cross-checked the reported IDs and playback symptoms
  against the probe trace and lookup results. Severity, benefit, and
  regression risk are assessments based on those observations.
- **Phase 9.** Checked the local stable rules and verified mainline
  ancestry. **Unverified:** post-patch acoustic output on the physical
  14ASP9, the first kernel on which an owner experienced the failure,
  and whether additional machines reuse codec SSID `17aa:3903`.

**YES**

 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 514f798ca51a9..897022359d5b2 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8588,6 +8588,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x17aa, 0x3886, "Y780 VECO DUAL", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x3891, "Lenovo Yoga Pro 7 14AHP9", ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),
 	SND_PCI_QUIRK(0x17aa, 0x38a5, "Y580P AMD dual", ALC287_FIXUP_TAS2781_I2C),
+	/* Yoga Pro 7 14ASP9 shares PCI SSID 17aa:38a7 with Y780P; match on codec SSID */
+	HDA_CODEC_QUIRK(0x17aa, 0x3903, "Lenovo Yoga Pro 7 14ASP9", ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),
 	SND_PCI_QUIRK(0x17aa, 0x38a7, "Y780P AMD YG dual", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x38a8, "Y780P AMD VECO dual", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x38a9, "Thinkbook 16P", ALC287_FIXUP_MG_RTKC_CSAMP_CS35L41_I2C_THINKPAD),
-- 
2.53.0

