Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9B661664B3
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=uj2ZmevR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knZx4FnV
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id DAC6D604C8;
	Mon, 21 Dec 2026 18:42:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz DAC6D604C8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874950;
	bh=dlePVfZAYGC5WlOeRw1SjoTYhHKOlzpbN6CxBh/5ZVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=uj2ZmevRB5z1sZox1wpvZFeKmwnnh12P4re++zrUyCGptAgLJO/uVoPC5TKapRF9M
	 ueEcLLI1huFT7XL3sTVUTxD4yt4fPo6cMaTjb7ofDIatg1wRI/pJMjjjdGNF6iHZMH
	 YObch2muSozLAVhGjU/BTm/8GA7J428PHzrhfznI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2DAEEF897EB; Mon, 21 Dec 2026 18:33:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1713FF89802;
	Mon, 21 Dec 2026 18:33:55 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 39778F806B9; Mon, 21 Dec 2026 18:33:48 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797874427;
	b=hLLnoTbzgVQ9gEHoB+UV7eEvgO88dxo07YFG8IwkgfZ4HgBNq8T7JBOAl7dtksYECXWM
	 lPz+sl9coEc9fhb6Je/58Nknlz0nQMOHlnQ63/jS7EfGPWQ/Rb1ChTlJgpGgK3sQX43+H
	 PIs8Dm1hB6bIDfvThOeCrRc90So9YH9xG0aP8r+lc9r2HJ6xLMCrhsYN7TnJQcM/rly2P
	 ms2CzyIwmaAxrBY9r2E4cvpIuNBiK0vFxYiXs3+XOhwGnoFUtrRqTNxnBNDBNH4f+Ta6+
	 EPkXu69EH0XP1iIAT/+Hz+fQeGEPtCB6tGDcwsNA6PRz/lIDJlFJcHsBSG9bKEGPJCA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797874427;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dlePVfZAYGC5WlOeRw1SjoTYhHKOlzpbN6CxBh/5ZVE=;
	b=IIZmVvlsSLJj4q/0W15SsfT5sJHZr+0Dt7hgwIGnUK/NKPbBpXhZFUJCzRDoQparkJtD
	 Fb1pBIym+J9MbFsg582zB9C5jEO+fL/K6AK7w7IQd112Fx1nO58I7Xzx/TqeVOxPgNU7c
	 mSmvoYE4NvpAA1UPEGoXBPS9ZoMuhE0JbCBXozCgNM/l0WE6YgJqoiH9WI8odHh780Sza
	 m2D6MBMySyxe+Nd/7gFhNeysMK7RFJ/4O3oJGMSZs6oSYEDly9QrwGKa250hMg1pjmXdp
	 9IfTnU88Vuw71vlJ6Uy2BOQWrtKMS5LtZUURQE/DtNYvGNqC/9Wzmz891Xq5P0hGySg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=knZx4FnV;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BC0A9F80607
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:33:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BC0A9F80607
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=knZx4FnV
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D15E3624AC;
	Mon, 21 Dec 2026 17:33:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1C51F000E8;
	Mon, 21 Dec 2026 17:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874424;
	bh=QxgzTTzVOkc5pSIdxqFAFQRg2uSLno8ajmZGFG/c4C4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=knZx4FnV1cawMMZzVxW4PR77zbGdxs2K2PDH5x0VDDa68T/TXI4aWfIZjlSPH/Fg3
	 mTU7jXOKb5Ed/yEt8HNgfd3NO2Nv1mj0gOYDdXRUThYNf7swat3H0F+iDRKVLGbndn
	 CLRoLkqdFv9uvKizr1xKUEAwYZgQ2b+/HyDMqz0LSDe7FRIUn7Uj7nkwEfpua+Ygg7
	 kWhakNkUKo7FAO7CkQcStHhgsH/KHWMsNM9N8twWwoHejZGSVclL/taGLCMJLfeCVw
	 Tm1HBkx6XieY8b6PZ3+bFN5NJrnMpeUFpVDmdH1DToo14EQzjSKv/Nuqq/2lH+av+E
	 L2as9AZD7J5TA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bharat Dev Burman <bharat.singh7924@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda/realtek: Enable mute LED on HP
 Pavilion Gaming 15 dk-2xxx
Date: Mon, 21 Dec 2026 11:59:29 -0500
Message-ID: <20261221171316.1184659-654-sashal@kernel.org>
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
Message-ID-Hash: U6J72VQF7A3VCUDYJIDKVQVCNJFOT2EX
X-Message-ID-Hash: U6J72VQF7A3VCUDYJIDKVQVCNJFOT2EX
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/U6J72VQF7A3VCUDYJIDKVQVCNJFOT2EX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Bharat Dev Burman <bharat.singh7924@gmail.com>

[ Upstream commit c79cbc470fe20824274229622b02061c1e506fcb ]

The mute LED on the HP Pavilion Gaming 15 dk-2xxx (PCI SSID 103c:88e5)
does not work out of the box.

Add a quirk entry to map this device to ALC245_FIXUP_HP_MUTE_LED_COEFBIT,
which was verified to control the mute LED properly by a laptop owner
via hda-verb testing.

Signed-off-by: Bharat Dev Burman <bharat.singh7924@gmail.com>
Link: https://patch.msgid.link/20261208232657.19592-2-bharat.singh7924@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The mute LED on the HP Pavilion Gaming 15 dk-2xxx stays dead because
this 7.3.6 tree never maps PCI SSID `103c:88e5` to the coefficient-bit
fixup that already drives the same LED on other HP models. That is a
one-entry hardware quirk, and it belongs in this tree.

## Phase 1: Commit message forensics

**Step 1.1.** Subject: `ALSA: hda/realtek:` / **Enable** / map HP
Pavilion Gaming 15 dk-2xxx so its mute LED works.

**Step 1.2.** Tags in the upstream commit
`c79cbc470fe20824274229622b02061c1e506fcb`:
- Signed-off-by: Bharat Dev Burman `<bharat.singh7924@gmail.com>`
- Link: `https://patch.msgid.link/20261208232657.19592-2-
  bharat.singh7924@gmail.com`
- Signed-off-by: Takashi Iwai `<tiwai@suse.de>`
- No `Fixes:` tag (expected for this review)
- No `Reported-by:` / `Tested-by:` / `Reviewed-by:` in the git message
- The v2 email was sent **Cc: stable@vger.kernel.org** and to `linux-
  sound@vger.kernel.org`. Takashi Iwai (HDA maintainer) and Realtek’s
  Kailang Yang were on the recipients. The stable Cc is in the mail
  headers, not a `Cc:` trailer in the committed text.

**Step 1.3.** The mute LED on HP Pavilion Gaming 15 dk-2xxx (PCI SSID
`103c:88e5`) does not work out of the box. The author maps it to
`ALC245_FIXUP_HP_MUTE_LED_COEFBIT`, which a laptop owner checked with
`hda-verb`. No stack trace, no version range, no crash. The failure is a
dead mute LED.

**Step 1.4.** This is not a disguised cleanup. The subject and body
describe a missing device quirk.

## Phase 2: Diff analysis

**Step 2.1.** One file, `sound/hda/codecs/realtek/alc269.c`: **+2 /
−0**. The only change is a new row in `alc269_fixup_tbl[]`. Scope:
single-file data-table addition.

**Step 2.2.** Before, SSID `103c:88e5` is absent, so probe falls through
to the HP vendor quirk `ALC269_FIXUP_HP_MUTE_LED`. That path only
programs a VREF mute LED when DMI contains `HP_Mute_LED_%d_%x`. After,
the SSID matches `ALC245_FIXUP_HP_MUTE_LED_COEFBIT` during
`alc269_probe()` and the coefficient-bit LED callback is installed at
pre-probe. Only this PCI subsystem ID takes the new path.

**Step 2.3.** Hardware quirk. `alc245_fixup_hp_mute_led_coefbit()` sets
coefficient index `0x0b`, mask `3 << 2`, on `2 << 2`, off `1 << 2`, then
registers `coef_mute_led_set`. The same fixup is already used for other
HP SSIDs in this file, including `103c:88ee`.

**Step 2.4.** The change is the usual `SND_PCI_QUIRK` line, limited to
one SSID, and it reuses an existing fixup. A wrong coefficient would
affect only this laptop’s LED path; the owner’s `hda-verb` check and the
identical programming on nearby HP boards make that unlikely. No API,
locking, or control-flow change.

## Phase 3: Git history

**Step 3.1.** `ALC245_FIXUP_HP_MUTE_LED_COEFBIT` and
`alc245_fixup_hp_mute_led_coefbit()` are in
`v7.3.6:sound/hda/codecs/realtek/alc269.c` (enum at line 4389, fixup
entry at line 6954). The function body arrived with the Realtek driver
split `aeeb85f26c3bb` (2025-07-11), which is an ancestor of `v7.3.6`. At
`v7.3.6` the table already has the neighbors this patch inserts between:

```
103c:88dd  HP Pavilion 15z-ec200          ALC285_FIXUP_HP_MUTE_LED
103c:88eb  HP Victus 16-e0xxx
ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT
103c:88ed  HP Victus 16-e0xxx (MB 88ED)
ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT
```

`103c:88e5` is not in that file at `v7.3.6`, and `git grep 0x88e5 v7.3.6
-- sound/` is empty. Upstream `c79cbc470fe` is not an ancestor of
`v7.3.6`.

**Step 3.2.** No `Fixes:` tag. Nothing to follow. The missing row is an
omission, not a regression of a specific earlier commit.

**Step 3.3.** Recent history of `alc269.c` is a stream of the same kind
of SSID quirk. This patch does not depend on another commit in a series.
The message-id suffix `-2` is the v2 submission, not patch 2/N.

**Step 3.4.** Bharat Dev Burman also added `72919c57a055f` (“ALSA:
hda/realtek: add HP Victus 16-e0xxx mute LED quirk”) in this file.
Takashi Iwai committed the upstream patch.

**Step 3.5.** No prerequisite commit. The enum, the fixup function, and
`snd_hda_gen_add_mute_led_cdev()` are already in this tree. The patch
can stand alone.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig -c c79cbc470fe20824274229622b02061c1e506fcb` found
the thread:
- v1 (2026-12-06): https://patch.msgid.link/20261206163627.87681-1-
  bharat.singh7924@gmail.com
- v2 (2026-12-09): https://patch.msgid.link/20261208232657.19592-2-
  bharat.singh7924@gmail.com

v1 and v2 add the same two lines. Takashi rejected v1 only because the
context did not match (`88eb` had changed): “The patch can't be applied
either Linus upstream or sound.git tree for-next branch cleanly. Please
rebase and resubmit.” v2 was rebased onto the current table. Takashi
replied “Applied now. Thanks.” No NAK of the quirk itself. v2 is the
committed revision.

**Step 4.2.** `b4 dig -w` recipients include Takashi Iwai, Jaroslav
Kysela, Kailang Yang, `linux-sound@vger.kernel.org`, and
`stable@vger.kernel.org`. The maintainer applied it.

**Step 4.3.** There is no bugzilla or syzbot report. The only user
evidence is the commit text: a laptop owner confirmed the coefficient
with `hda-verb`. That is unverified beyond the author’s statement; the
mail thread does not add a separate test report.

**Step 4.4.** Not a multi-patch series. v2 is a rebase of the same one-
line quirk.

**Step 4.5.** Lore HTML search returned 403, so a separate stable-list
archive search could not be read. The v2 message itself was delivered to
`stable@vger.kernel.org` (`X-Mailing-List: stable@vger.kernel.org` in
the mbox). Nothing in the thread argues against stable.

## Phase 5: Code semantics

**Step 5.1.** No function body changes. The edited object is
`alc269_fixup_tbl[]`. The fixup it points at is
`alc245_fixup_hp_mute_led_coefbit()`. The consumer is `alc269_probe()`.

**Step 5.2.** `alc269_probe()` is the Realtek ALC269 codec `.probe`
(`alc269.c` line 9784). `snd_hda_pick_fixup()` walks `alc269_fixup_tbl`
by PCI SSID and returns on the first match
(`sound/hda/common/auto_parser.c`). If `fixup_id` is already set, later
pin and vendor lookups do nothing. After this entry matches, the HP
vendor fallback `ALC269_FIXUP_HP_MUTE_LED` is not used for this machine.

**Step 5.3.** The coefbit fixup, on `HDA_FIXUP_ACT_PRE_PROBE`, fills
`spec->mute_led_coef` and calls `snd_hda_gen_add_mute_led_cdev(codec,
coef_mute_led_set)`.

**Step 5.4.** Reachable when the HDA driver probes an ALC269-class codec
on this laptop (`CONFIG_SND_HDA_CODEC_ALC269`). That is every boot of
this model, not a syscall an unprivileged user aims at a bug. Other
machines do not match `103c:88e5`.

**Step 5.5.** The same table already binds
`ALC245_FIXUP_HP_MUTE_LED_COEFBIT` to many HP SSIDs, including Victus
`103c:88ee` immediately below the insertion point. This is the
established pattern, not a new mechanism.

## Phase 6: This tree

**Step 6.1.** Checkout is `v7.3.6-9106-gd1461b6bd0c5b`, Makefile
`7.3.6`. The quirk table, the coefbit fixup, and the
`88dd`/`88eb`/`88ed` neighbors are in `v7.3.6`. SSID `103c:88e5` is not.
The bug is present in this tree. Upstream `c79cbc470fe` is not an
ancestor of `v7.3.6` (`merge-base --is-ancestor` exit 1).

**Step 6.2.** The v2 hunk context matches `v7.3.6` around the insertion
(same `88dd`, `88eb`, `88ed`, `88ee` lines). Expected apply: clean, or
trivial line-number fuzz. The fixup symbol does not need a rename or a
dependency commit.

**Step 6.3.** No other quirk in `sound/` at `v7.3.6` mentions `0x88e5`.
Nothing else already programs this SSID.

## Phase 7: Subsystem

**Step 7.1.** Sound / HD-audio Realtek codec. **IMPORTANT** for laptop
audio users, **PERIPHERAL** relative to core kernel: only owners of this
SSID change behavior.

**Step 7.2.** `alc269.c` is actively receiving SSID quirks (many in the
recent path-limited log). The fixup this patch reuses has been in the
file since the 2025 driver split and through `v7.3.6`.

## Phase 8: Impact and risk

**Step 8.1.** Driver-specific and config-specific: HP Pavilion Gaming 15
dk-2xxx with PCI subsystem `103c:88e5`, when
`CONFIG_SND_HDA_CODEC_ALC269` is built.

**Step 8.2.** Trigger is codec probe on that hardware. It is not a race
and not an unprivileged security trigger. Every boot of that laptop hits
it.

**Step 8.3.** Failure mode: mute LED does not follow mute state.
Severity **MEDIUM** as a user-visible hardware defect. It is not an
oops, hang, or data corruption. `Documentation/process/stable-kernel-
rules.rst` lists a hardware quirk as a problem stable accepts.

**Step 8.4.** Benefit: mute LED works on a shipping laptop, using a
fixup this tree already trusts for sibling HP boards. Risk: two lines,
one SSID, no shared-structure change. Benefit outweighs risk.

## Phase 9: Synthesis

**For:** Real bug on real hardware; owner-tested coefficient; maintainer
applied v2; explicitly mailed to stable; two-line SSID quirk; required
fixup and table context already in `v7.3.6`; same pattern as existing HP
mute-LED entries; stable rules name hardware quirks as in-scope.

**Against:** Not a crash, leak, or security bug. Impact is one laptop
model’s LED. User testing is the author’s report, not an independent
`Tested-by`.

**Unresolved:** Could not read lore HTML (403). No separate stable-list
discussion beyond the patch being Cc’d there.

Stable checklist:
1. Obviously correct and tested: **PASS**. Standard table entry; `hda-
   verb` check; maintainer applied it.
2. Fixes a real bug that affects users: **PASS**. Mute LED dead on this
   SSID.
3. Important issue: **PASS** as a hardware quirk (stable rules name that
   category). Not a crash or security bug.
4. Small and contained: **PASS**. +2 lines, one file.
5. No new features or APIs: **PASS**. Reuses
   `ALC245_FIXUP_HP_MUTE_LED_COEFBIT`.
6. Applies to this tree: **PASS**. Fixup and insertion context are in
   `v7.3.6`; SSID is not.

Exception category: audio codec hardware quirk (`SND_PCI_QUIRK` for one
laptop).

This should be backported to this 7.3.6 tree.

Verification:
- [Phase 1] `git show -s c79cbc470fe`: subject, body, Bharat and Takashi
  sign-offs, Link tag; no `Fixes:` trailer
- [Phase 1] v2 mbox: `Cc: stable@vger.kernel.org`, `X-Mailing-List:
  stable@vger.kernel.org`
- [Phase 2] Upstream stat: `sound/hda/codecs/realtek/alc269.c | 2 ++`;
  local file shows the new `103c:88e5` row between `88dd` and `88eb`
- [Phase 2] Read `alc245_fixup_hp_mute_led_coefbit()` (coef `0x0b`, mask
  `3 << 2`) and `alc269_fixup_hp_mute_led()` (DMI `HP_Mute_LED_%d_%x`
  only)
- [Phase 3] `git grep v7.3.6`: enum and fixup present; `0x88e5` absent
  from `sound/`
- [Phase 3] `git merge-base --is-ancestor aeeb85f26c3bb v7.3.6` exit 0;
  `c79cbc470fe` vs `v7.3.6` exit 1
- [Phase 3] `git log --author="Bharat Dev Burman" --
  sound/hda/codecs/realtek/alc269.c`: this quirk and the Victus 16-e0xxx
  quirk
- [Phase 4] `b4 dig -c c79cbc470fe`: v1 and v2 URLs; v2 is the applied
  revision
- [Phase 4] v1 mbox: Takashi asked for a rebase only; v2 mbox: “Applied
  now. Thanks.”
- [Phase 4] `b4 dig -w`: Takashi, Kailang, linux-sound, stable
- [Phase 4] UNVERIFIED: lore HTML and the stable-list search page
  returned HTTP 403; thread content came from `b4` mboxes
- [Phase 5] `alc269_probe()` calls `snd_hda_pick_fixup()` on
  `alc269_fixup_tbl`; `snd_hda_pick_fixup()` returns immediately if
  `fixup_id` is already set
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6
- [Phase 6] `v7.3.6` lines around the insertion match the v2 context
  (`88dd`, `88eb`, `88ed`, `88ee`); `630c45e92db44b` (88ed) is an
  ancestor of `v7.3.6`
- [Phase 7] `sound/hda/codecs/realtek/Kconfig`: `SND_HDA_CODEC_ALC269`
- [Phase 8] Failure mode taken from the commit text and from the vendor-
  fallback function: LED not programmed unless the DMI string exists

**YES**

 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 5cce6302cafe9..d88d1a20227b2 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7855,6 +7855,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x88e5, "HP Pavilion Gaming 15 dk-2xxx",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx", ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ed, "HP Victus 16-e0xxx (MB 88ED)",
 		      ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
-- 
2.53.0

