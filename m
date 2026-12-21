Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E292E60795A0
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=m7x/3/wo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctTZXSkG
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D20A8603E2;
	Mon, 21 Dec 2026 18:29:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D20A8603E2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797874193;
	bh=S5x1+n4fm2EsKf+rolg+hQd1lT3jjTtFY7JsBT/oz2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=m7x/3/woWOp/b8tMhH43l3a/yX/jrGjxW3Ga9FtQILHc3HnUOui7vb3Njm19cTnl7
	 PyJSpS6tOL9B/rgUif+rPogfgCeZOcLPFJhmwo1MWEW+SAbsdCDcc7MT8C2T12IdFo
	 BDFeTBrwGGW3IoNZ/ieAoQdtV8Jm0MG4d/MZ53Zo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C9F01F80C7E; Mon, 21 Dec 2026 18:26:02 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8D91AF80C87;
	Mon, 21 Dec 2026 18:26:02 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 211E8F80674; Mon, 21 Dec 2026 18:25:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797873952;
	b=Si9Jq2nr77hd+pBStOMCENTJpJbp+nNaqxsPqjDxOnzbEecmVXchbmpKZjJcqvqZjC7W
	 iY4fYGl2zRf6ZCbyn/AxlXVIMga6qKPMuCyhWUna4CwHgUjWrc142FOgA9SASavCajvIJ
	 yBGGQJl0DmOj68amDWa2Tai4LDnL6Wy5/oYWQVLpe7TTRpj3+003ZSywvVLVNNB8ujKJK
	 IzYsvlO6DbaucS6zLh6WTC+mBGhTAVnvPCuJA7ErZgMGCOwLDtefDTrx+6UvSsUcgBv18
	 1AoLzNViGOMIUq2Q3KBvGdxgxc3DwrjotBCHyQTnyFRFm1sySWR0yIuw4vTaJXYfYOQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797873952;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=S5x1+n4fm2EsKf+rolg+hQd1lT3jjTtFY7JsBT/oz2c=;
	b=TlMTvYtqbalME0ShAp+lEHUkdZc+b8FTHf7c7068rMvg9rEN/x2oB1BFZfakbRvJQblt
	 viylwiS9/Q6QzLQFsJ7fBLtYGzf/tPxPNpkJnVFL8yLNA9QMvcpQf0CqcBcggEVyeX8I/
	 jRRrdHxPg6cd4Uu37Y8b02d/jRtTeob5yKykpGfat7OSTlDn+ftBgSIv16p13JNYTKi/m
	 ftYUA+Uym7FYcwnxX+X94YgqyB0WAeJQqbA/8ZA2zPWsCxxej3EBRXQMNGvNDq4cFt5OC
	 gMX5fVp+UhECJ1UlOJUUxgjos85VHRyppMmhthRQcr8Aw0CFL15uNZ0goFbuZaaROXA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ctTZXSkG;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 828E3F805D2
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 18:25:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 828E3F805D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ctTZXSkG
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0AEA8404F2;
	Mon, 21 Dec 2026 17:25:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985AD1F00AE8;
	Mon, 21 Dec 2026 17:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873949;
	bh=A7rH7ukkm9M+HzrPLpPSf++/H2a0yLl8SZtbYSAju7k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ctTZXSkG4Jh9vMD/4XnPxaeojgeAC7fLGAIs7L2cdcxsy9CQcG5cAjzfL6102at20
	 UKaBZT4ZNd+cpHFYQ7XKIyWLWHN1p2Cb24EccK/Egs2RNFUnFhszuJ64jMus7v6D3S
	 FLLB1qLfyS0pNkRKsQFvV+4ChZ4PN6/j6fHthRfltymIPX32uQJOHAATC46TXGDTGY
	 wgtd/QFpgq31e83HvWwbTU+60H+dwI+HcS8vnS+IMXWtUpdhw7FygDOxLJXMdes84P
	 i/a9oE0R+0cDBwoyrhq6gC9G9oCUO/jEN67BmTlnQTsoXJVIz2SZQEibkBbsG3V54F
	 85sOUrjAjY/gw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
	Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	andersson@kernel.org,
	srinivas.kandagatla@linaro.org,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] slimbus: qcom-ngd-ctrl: Implement
 disable_stream callback
Date: Mon, 21 Dec 2026 11:55:18 -0500
Message-ID: <20261221171316.1184659-403-sashal@kernel.org>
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
Message-ID-Hash: 6M5BRG7OZQT5RDRXJ3V6VBG6NKWOTB3A
X-Message-ID-Hash: 6M5BRG7OZQT5RDRXJ3V6VBG6NKWOTB3A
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6M5BRG7OZQT5RDRXJ3V6VBG6NKWOTB3A/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

[ Upstream commit 099460e42aa8c2ff941d2650a047937073ef9f7f ]

Switching a channel to a new frequency without first disabling the stream
causes the channel to be re-enabled without a clean shutdown, leading to a
crash on the DSP subsystem.

Implement qcom_slim_ngd_disable_stream() so clients can properly close a
channel before switching to a new frequency.

Acked-by: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261002101506.1084743-5-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES: this should go to 7.3.y. On the Qualcomm NGD SLIMbus
controller, stopping an audio stream sends nothing to the DSP. Every
message the stream core sends on stop is in the range NGD drops. The
audio channels therefore stay scheduled in the DSP's SLIMbus master. The
next stream start sets them up again without first removing them, and
per the Qualcomm author and the v1 review this crashes the DSP when the
frequency changes. The patch fills in the controller callback that the
core already calls. It applies cleanly to v7.3.6. I did not compile it.

## Phase 1: Commit message
- **1.1 Subject.** `slimbus: qcom-ngd-ctrl:` "Implement disable_stream
  callback". It reads like a feature, but the body describes a crash
  fix.
- **1.2 Tags.**
  - Acked-by: Mukesh Savaliya (Qualcomm). Mukesh also suggested
    retitling it "Prevent DSP crash during channel frequency switch".
  - SoB: Viken Dadhaniya (author, Qualcomm), Srinivas Kandagatla
    (SLIMbus maintainer), Greg KH.
  - Link: patch.msgid.link/20261002101506.1084743-5-srini@kernel.org.
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body.** Switching a channel to a new frequency without first
  disabling the stream re-enables it without a clean shutdown, which
  crashes the DSP.
- **1.4 Hidden fix?** Yes. The core already calls `ctrl->disable_stream`
  if it is set, and NGD never set it, so `slim_stream_disable()` did
  nothing on NGD.

## Phase 2: Diff analysis
- **2.1 Scope.** +90/-0 in two files:
  - `qcom-ngd-ctrl.c`: a new `qcom_slim_ngd_disable_stream()`, three
    defines, the `<linux/bitfield.h>` include, and one line in probe
    that sets the callback.
  - `drivers/slimbus/slimbus.h`: a new internal `enum slim_ch_control`.
- **2.2 Flow.** Before: `slim_stream_disable()` sends
  `BEGIN_RECONFIGURATION` (0x40), `NEXT_DEACTIVATE_CHANNEL` (0x55),
  `NEXT_REMOVE_CHANNEL` (0x58) and `RECONFIGURE_NOW` (0x5F).
  `qcom_slim_ngd_xfer_msg()` returns 0 without sending anything for
  MT_CORE messages in 0x40..0x5F (lines 800-803). After: the patch sends
  the NGD user messages `SLIM_USR_MC_CHAN_CTRL` (with `SLIM_CH_REMOVE`
  for each channel) and then `SLIM_USR_MC_RECONFIG_NOW` to the ADSP
  manager. This mirrors `qcom_slim_ngd_enable_stream()`, which sends
  `DEF_ACT_CHAN` and then `RECONFIG_NOW`.
- **2.3 Bug class.** Logic fix: a missing controller operation leaves
  channels stale in the DSP's schedule, and redefining them crashes the
  remote processor.
- **2.4 Quality.**
  - The new function copies the existing enable function: same TID
    allocate/free, same `xfer_msg_sync`, same GENERIC_ACK response path
    that drops the runtime-PM vote in `slim_msg_response()`.
  - `-EREMOTEIO` (controller restarting) is treated as success.
  - The core ignores the callback's return value, so a failure only
    logs.
  - It runs in the same sleeping trigger context as enable, and the qcom
    links are nonatomic.
  - Each stream stop now costs two extra DSP round trips, bounded by the
    existing 1 s (HZ) timeout.

## Phase 3: Git history
- **3.1 Blame.** `qcom_slim_ngd_enable_stream()` comes from
  52490169cddf55 (2018). The `if (ctrl->disable_stream)` hook in
  `stream.c` comes from abb9c9b8b51ba5, in v4.19. NGD has lacked the
  callback since v4.19.
- **3.2 Fixes: target.** None given.
- **3.3 File history.** In linux-next the commit sits next to a typo
  fix, a fwnode conversion and a `dev_err_probe` cleanup. All are
  independent; it was a standalone 1/1 submission.
- **3.4 Author.** Qualcomm engineer; the patch was applied by the
  SLIMbus maintainer.
- **3.5 Dependencies.**
  - `slim_alloc_txn_tid`, `slim_free_txn_tid`,
    `qcom_slim_ngd_xfer_msg_sync` and `SLIM_USR_MC_CHAN_CTRL` all exist
    in v7.3.6.
  - The new identifiers do not clash with anything in the tree.
  - The commit is in v7.4-rc2 through rc4.

## Phase 4: Mailing list
- **4.1 Revisions.** `b4 dig -a` finds v1 (May 2024), v2 (Aug 2026) and
  v3 (Sep 2026). v3 is the applied version.
  - v1: Konrad Dybcio restated the problem as "re-enable the channel
    without a clean shutdown ... leads to a crash on the ADSP" and asked
    for style changes only.
  - v2: Mukesh acked. Srini objected only to a copyright header change.
  - v3: dropped the header change, added the `-EREMOTEIO` handling, and
    Srini applied it.
- **4.2 Reviewers.** The maintainer, a Linaro reviewer and Qualcomm
  reviewers.
- **4.3 Bug report.** No public report beyond the author's description.
- **4.4 Series.** Standalone.
- **4.5 Stable list.** A lei search of the stable list found nothing.

## Phase 5: Code semantics
- **5.1–5.3 Callers.** `slim_stream_disable()` is called from the
  `TRIGGER_STOP`/`SUSPEND`/`PAUSE_PUSH` handlers in `wcd9335.c` and
  `wcd934x.c`. The `START` handlers call prepare and then enable.
- **5.4 Reachability.** Any audio stop/start cycle on a Qualcomm board
  with NGD and a WCD codec triggers it. That is ordinary userspace audio
  use.
- **5.5 Pattern.** Same message layout as `enable_stream`.

## Phase 6: Local tree
- **6.1 Bug present.** The tree is v7.3.6 and the bug is present: no
  `disable_stream` is set, and the NGD message filter is unchanged.
- **6.2 Applies.** `git apply --check` is clean on both files.
- **6.3 Earlier fix?** No other fix for this is in the tree.

## Phase 7: Subsystem
- **7.1** SLIMbus is a peripheral driver subsystem, used by Qualcomm SoC
  audio (WCD9335/WCD934x codecs).
- **7.2** The driver is maintained, with a steady flow of fixes in 2026.

## Phase 8: Impact and risk
- **8.1 Who.** Qualcomm platforms that use the NGD SLIMbus controller.
- **8.2 Trigger.** Restarting a stream with different parameters.
  Unprivileged audio playback is enough; it is not timing dependent.
- **8.3 Severity.** HIGH: the ADSP firmware crashes and audio is lost
  until the subsystem restarts.
- **8.4 Benefit vs risk.** Benefit is medium-high for these platforms.
  Risk is low-medium: the change is confined to one driver, matches
  existing code, ignores errors, and treats a restarting controller as
  success. The residual risk is ADSP firmware that does not answer
  `CHAN_CTRL`, which would cost a 1 s timeout per stop (not verified).

## Phase 9: Synthesis
**For:**
- Fixes a remote processor crash that ordinary audio use can trigger.
- The core already expects this callback.
- Self-contained, applies cleanly, three review rounds, maintainer
  applied it.
- The bug has existed since v4.19.

**Against:**
- Framed as "implement", about 90 lines, no Fixes: or stable tag.
- No independent reproducer or report.

**Stable rules:**
1. Obviously correct and tested: PASS. It mirrors `enable_stream` and
   was reviewed through three rounds.
2. Fixes a real bug: PASS. `slim_stream_disable()` is a no-op on NGD.
3. Important: PASS. DSP crash.
4. Small and contained: PASS (borderline at 90 lines, but one driver
   plus a private header).
5. No new features or APIs: PASS. Nothing userspace-visible; it only
   fills in an existing hook.
6. Applies to this tree: PASS.

No exception category applies.

## Verification
- [Phase 1] Read the commit message and tags from 099460e42aa8c in
  linux-next (`next-20261005~49^2~2`).
- [Phase 2] `qcom-ngd-ctrl.c:800-803` drops MT_CORE messages in
  0x40..0x5F; the four opcodes `slim_stream_disable()` sends are 0x40,
  0x55, 0x58 and 0x5F (`slimbus.h:55-62`).
- [Phase 2] `stream.c:422` calls `ctrl->disable_stream` and ignores its
  return; the NGD probe sets only `enable_stream`.
- [Phase 2] `slim_msg_response()` releases the PM vote on the tid reply,
  the same path enable uses.
- [Phase 3] Blame: NGD enable from 2018 (52490169cddf55); disable hook
  from abb9c9b8b51ba5 (v4.19).
- [Phase 3] `git merge-base --is-ancestor`: the commit is in v7.4-rc2,
  rc3 and rc4.
- [Phase 4] `b4 dig -a` found v1–v3; read all threads. Only style
  comments and the copyright objection; Srini's "Applied" on v3.
- [Phase 4] lei search of the stable list: no hits.
- [Phase 5] `git grep`: callers are only `wcd9335.c:1979` and
  `wcd934x.c:1889`, in trigger STOP; the qcom links are nonatomic
  (`common.c:314`).
- [Phase 6] `git describe`: v7.3.6. `git apply --check` is clean. No
  name clashes; the helpers exist (`messaging.c:63,87`).
- UNVERIFIED: the DSP crash itself (no public reproducer; it rests on
  the Qualcomm author's statement and Konrad's v1 summary).
- UNVERIFIED: how often upstream machine drivers actually change rate
  between streams (sdm845 fixes the back-end rate). The DSP crash is
  claimed only for a frequency switch; same-rate restarts were not
  established as harmful.
- UNVERIFIED: older ADSP firmware's handling of `CHAN_CTRL` remove.
- Not done: a build test.

**YES**

 drivers/slimbus/qcom-ngd-ctrl.c | 78 +++++++++++++++++++++++++++++++++
 drivers/slimbus/slimbus.h       | 12 +++++
 2 files changed, 90 insertions(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index cb5be7d7486e3..f422b3bc328e7 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2011-2017, The Linux Foundation. All rights reserved.
 // Copyright (c) 2018, Linaro Limited
 
+#include <linux/bitfield.h>
 #include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
@@ -87,6 +88,10 @@
 #define SLIM_ROOT_FREQ	24576000
 #define LADDR_RETRY	5
 
+#define SLIM_CHAN_CTRL_CMD		GENMASK(7, 6)
+#define SLIM_CHAN_CTRL_LADDR		GENMASK(4, 0)
+#define SLIM_MSG_HDR_LEN		4
+
 /* Per spec.max 40 bytes per received message */
 #define SLIM_MSGQ_BUF_LEN	40
 #define QCOM_SLIM_NGD_DESC_NUM	32
@@ -1090,6 +1095,78 @@ static int qcom_slim_ngd_enable_stream(struct slim_stream_runtime *rt)
 	return ret;
 }
 
+static int qcom_slim_ngd_disable_stream(struct slim_stream_runtime *rt)
+{
+	struct slim_device *sdev = rt->dev;
+	struct slim_controller *ctrl = sdev->ctrl;
+	struct slim_msg_txn txn = { 0 };
+	struct slim_val_inf msg = { 0 };
+	u8 wbuf[SLIM_MSGQ_BUF_LEN];
+	u8 rbuf[SLIM_MSGQ_BUF_LEN];
+	int i, ret;
+
+	txn.mt = SLIM_MSG_MT_DEST_REFERRED_USER;
+	txn.dt = SLIM_MSG_DEST_LOGICALADDR;
+	txn.la = SLIM_LA_MGR;
+	txn.ec = 0;
+	txn.msg = &msg;
+	txn.msg->num_bytes = 0;
+	txn.msg->wbuf = wbuf;
+	txn.msg->rbuf = rbuf;
+
+	for (i = 0; i < rt->num_ports; i++) {
+		struct slim_port *port = &rt->ports[i];
+
+		if (txn.msg->num_bytes == 0) {
+			wbuf[txn.msg->num_bytes++] =
+				FIELD_PREP(SLIM_CHAN_CTRL_CMD, SLIM_CH_REMOVE) |
+				FIELD_PREP(SLIM_CHAN_CTRL_LADDR, sdev->laddr);
+
+			ret = slim_alloc_txn_tid(ctrl, &txn);
+			if (ret) {
+				dev_err(&sdev->dev, "Fail to allocate TID ret:%d\n", ret);
+				return ret;
+			}
+			wbuf[txn.msg->num_bytes++] = txn.tid;
+		}
+		wbuf[txn.msg->num_bytes++] = port->ch.id;
+	}
+
+	txn.mc = SLIM_USR_MC_CHAN_CTRL;
+	txn.rl = txn.msg->num_bytes + SLIM_MSG_HDR_LEN;
+	ret = qcom_slim_ngd_xfer_msg_sync(ctrl, &txn);
+	if (ret) {
+		slim_free_txn_tid(ctrl, &txn);
+		/* Controller restarting, the channels are gone anyway */
+		if (ret == -EREMOTEIO)
+			return 0;
+		dev_err(&sdev->dev, "TX timed out: MC: 0x%x, mt: 0x%x, laddr: 0x%x, ret: %d\n",
+			txn.mc, txn.mt, sdev->laddr, ret);
+		return ret;
+	}
+
+	txn.mc = SLIM_USR_MC_RECONFIG_NOW;
+	txn.msg->num_bytes = 2;
+	wbuf[1] = sdev->laddr;
+	txn.rl = txn.msg->num_bytes + SLIM_MSG_HDR_LEN;
+
+	ret = slim_alloc_txn_tid(ctrl, &txn);
+	if (ret) {
+		dev_err(&sdev->dev, "Fail to allocate TID ret:%d\n", ret);
+		return ret;
+	}
+
+	wbuf[0] = txn.tid;
+	ret = qcom_slim_ngd_xfer_msg_sync(ctrl, &txn);
+	if (ret) {
+		slim_free_txn_tid(ctrl, &txn);
+		dev_err(&sdev->dev, "TX timed out: MC: 0x%x, mt: 0x%x, laddr: 0x%x, ret: %d\n",
+			txn.mc, txn.mt, sdev->laddr, ret);
+	}
+
+	return ret;
+}
+
 static int qcom_slim_ngd_get_laddr(struct slim_controller *ctrl,
 				   struct slim_eaddr *ea, u8 *laddr)
 {
@@ -1637,6 +1714,7 @@ static int qcom_slim_ngd_ctrl_probe(struct platform_device *pdev)
 	ctrl->ctrl.clkgear = SLIM_MAX_CLK_GEAR;
 	ctrl->ctrl.get_laddr = qcom_slim_ngd_get_laddr;
 	ctrl->ctrl.enable_stream = qcom_slim_ngd_enable_stream;
+	ctrl->ctrl.disable_stream = qcom_slim_ngd_disable_stream;
 	ctrl->ctrl.xfer_msg = qcom_slim_ngd_xfer_msg;
 	ctrl->ctrl.wakeup = NULL;
 	ctrl->state = QCOM_SLIM_NGD_CTRL_DOWN;
diff --git a/drivers/slimbus/slimbus.h b/drivers/slimbus/slimbus.h
index 00a7f112574b5..30899a6ba9095 100644
--- a/drivers/slimbus/slimbus.h
+++ b/drivers/slimbus/slimbus.h
@@ -316,6 +316,18 @@ enum slim_transport_protocol {
 	SLIM_PROTO_EXT_HALF_DUP,
 };
 
+/**
+ * enum slim_ch_control: Channel control.
+ * @SLIM_CH_ACTIVATE: Schedules channel or group of channels in the TDM frame.
+ * @SLIM_CH_SUSPEND: Keeps the TDM schedule but halts data transfer.
+ * @SLIM_CH_REMOVE: Drops the channel or group from the TDM frame.
+ */
+enum slim_ch_control {
+	SLIM_CH_ACTIVATE,
+	SLIM_CH_SUSPEND,
+	SLIM_CH_REMOVE,
+};
+
 /**
  * struct slim_stream_runtime  - SLIMbus stream runtime instance
  *
-- 
2.53.0

