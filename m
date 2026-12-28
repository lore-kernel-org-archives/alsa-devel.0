Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF64606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mFJZDPMT;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lle+PxST
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 92D3E60212;
	Wed, 30 Dec 2026 17:34:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 92D3E60212
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648475;
	bh=Rg83wESOU7jkIlJGfjbaDLBypJW8ZA2iN8532HgL4Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mFJZDPMT3NWFwLvgprjLsoQOpXWjQsZuVi7CzgdCIjKzPYcWLS9ifDCt44416CD3d
	 YJXWlYIh/0rKrMq+SR8vxb0796yPu0eA27wAuIW/l4b59tlcGzTkART/IY+o7nZ29+
	 ki4T05mVioepTdMZ9WvcUgH2ChsCEpXh4uEQwMJA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 09D2FF807A2; Wed, 30 Dec 2026 17:32:01 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AD118F80799;
	Wed, 30 Dec 2026 17:32:01 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D7215F80544; Mon, 28 Dec 2026 07:30:00 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439400;
	b=dr8Vd4IPaVMZoJ69RW/u+flV9j5r3WkERq/fb0hmsGDozpr5/PGh82CltGDpHLFX4ilP
	 gRc1TsFSYqlMPFvm50tlsl0fwOdIImzbV6Fcdcc4Pai5Urx3c5awNlOsVHKVr2rvPgUcg
	 22+7bg//+Esox9OyGEMAF+nOhRQdXSFQx8F34WR3lp4af56bPOHZwKBPpbXgb+a3IB9hH
	 u21/bsiytjUID1HvkafDdle11dEaZigBe3I0yF7ZrU73PCqonXVDKm5bhVVnTIKPO9G6Z
	 rKNmXdjyd2i0jCjrfDsGE6WY5e8e+C40qImIO5SqqNMxMlsoi9NzgkbbVACS3H6Qq6Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439400;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Rg83wESOU7jkIlJGfjbaDLBypJW8ZA2iN8532HgL4Xo=;
	b=eAQprxWAB+XjvOaNlOpy7C+yFicGSQGVPJGG0Op1JH8oQ/93vGJntfqJZOHNoViaOYa2
	 kQXOkkQJWL43a010A/lM+1d8x+LIGYIOAcKb7Qr61Aifvm3EYuRs8i39/UiLFl/gV8MJv
	 Qo0EVKfZ8hEWkCGc7aVk6BBO1pJThNKl/h53amn72w4caVT1pomIGD71qktEs/o00uF0j
	 V+gy75VDv7Ev9yOz0uQ5PU2b5DEE4WdPqvm90grwBlyUUFMfk5gS8urgqqqgZvJ7Yl5DP
	 CBdovwsMzERJy9ymnISzxFaGkT0m50TM7SgrPWw9mOdCqcMHBLjVCDTKQSuFXypMCow==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=lle+PxST;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 55C62F8003C
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:29:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 55C62F8003C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=lle+PxST
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Mf
	JKq1bjBgD/WNXCn5ZlA1YNwAM5hf0Lj69Iy+XP0D4=; b=lle+PxSTzKeML7rLIn
	myALqQRmoiYK58yM4YX62b41ZKOx74Yxv31RZu+K5JvYLS5XnqNPCNjNtXecWR9D
	N8sO/l2EGf9pRStyz3GtJXJ9sFbcEY3AyAfnLhZKQh0Kdv37ae4z3KVnCk74+63t
	x6KA+DOdp5vaiK7UrD072zrf8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wD3X9jhATJrKcVZRg--.2115S2;
	Mon, 28 Dec 2026 14:29:54 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/17] ASoC: codecs: wcd-clsh-v2: track active states as
 bitmask and guard v3 transitions
Date: Mon, 28 Dec 2026 14:29:50 +0800
Message-ID: <20261228062950.1842-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3X9jhATJrKcVZRg--.2115S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFy8Jw45Wr17XF15Wr17Jrb_yoW5ArWDpr
	s5Gr4Ska4UJ3s5KF13Xr18Xas0kws7Xw4UtFyY934fCa45JryFyF9xK347KFsxAry8Xrnr
	Ka1Uur4DZa10qF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jd5rcUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wLf42syAeLs6wAA3o
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: USF6TDGVSK4Y3QVDQ2DOIP7SYB5I227X
X-Message-ID-Hash: USF6TDGVSK4Y3QVDQ2DOIP7SYB5I227X
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:35 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/USF6TDGVSK4Y3QVDQ2DOIP7SYB5I227X/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jiekai He <i@seaslug.moe>

wcd_clsh_ctrl_set_state() overwrites ctrl->state with the single
requested state on both enable and disable instead of updating it as a
bitmask, breaking callers such as wcd9335 that query
wcd_clsh_ctrl_get_state() with bitmask tests.

On Class-H v3 codecs (WCD937x/WCD938x/WCD939x), unconditionally invoking
_wcd_clsh_ctrl_set_state() on every channel also causes stereo playback
to re-run wcd_clsh_v3_force_iq_ctl(enable=true) on the second channel
(writing CLASSH_MODE_2=0x1C and CLASSH_MODE_3=0x02) while
wcd_clsh_v3_buck_ctrl() skips releasing force_iq because ++buck_users is
already 2, leaving Class-H dynamic tracking stuck in startup force_iq
mode throughout stereo playback. Asymmetric single-channel teardown
likewise resets shared HPH/flyback/buck mode registers to CLS_H_NORMAL
while the remaining channel is still active.

Track active endpoints in ctrl->state using bitmask set/clear. Keep
per-call dispatch for v2 codecs (< WCD937X), where multiple lineout
widgets share WCD_CLSH_STATE_LO, and for v3 codecs (>= WCD937X) invoke
_wcd_clsh_ctrl_set_state() only on IDLE -> active and last active ->
IDLE transitions.

Fixes: cc2e324d39b2 ("ASoC: wcd9335: add CLASS-H Controller support")
Fixes: 19c5d1f6a0c3 ("ASoC: codecs: wcd-clsh: add new version support")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/codecs/wcd-clsh-v2.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/wcd-clsh-v2.c b/sound/soc/codecs/wcd-clsh-v2.c
index 62ca22ea0..0c36f3213 100644
--- a/sound/soc/codecs/wcd-clsh-v2.c
+++ b/sound/soc/codecs/wcd-clsh-v2.c
@@ -847,6 +847,8 @@ int wcd_clsh_ctrl_set_state(struct wcd_clsh_ctrl *ctrl,
 			    enum wcd_clsh_mode mode)
 {
 	struct snd_soc_component *comp = ctrl->comp;
+	int old_state = ctrl->state;
+	int new_state;
 
 	if (!wcd_clsh_is_state_valid(nstate)) {
 		dev_err(comp->dev, "Class-H not a valid new state:\n");
@@ -855,14 +857,20 @@ int wcd_clsh_ctrl_set_state(struct wcd_clsh_ctrl *ctrl,
 
 	switch (clsh_event) {
 	case WCD_CLSH_EVENT_PRE_DAC:
-		_wcd_clsh_ctrl_set_state(ctrl, nstate, CLSH_REQ_ENABLE, mode);
+		new_state = old_state | nstate;
+		ctrl->state = new_state;
+		if (ctrl->codec_version < WCD937X ||
+		    (old_state == WCD_CLSH_STATE_IDLE && new_state != old_state))
+			_wcd_clsh_ctrl_set_state(ctrl, nstate, CLSH_REQ_ENABLE, mode);
 		break;
 	case WCD_CLSH_EVENT_POST_PA:
-		_wcd_clsh_ctrl_set_state(ctrl, nstate, CLSH_REQ_DISABLE, mode);
+		new_state = old_state & ~nstate;
+		ctrl->state = new_state;
+		if (ctrl->codec_version < WCD937X ||
+		    (new_state == WCD_CLSH_STATE_IDLE && new_state != old_state))
+			_wcd_clsh_ctrl_set_state(ctrl, nstate, CLSH_REQ_DISABLE, mode);
 		break;
 	}
-
-	ctrl->state = nstate;
 	ctrl->mode = mode;
 
 	return 0;
-- 
2.43.0

