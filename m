Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08E3606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RQR1NPH7;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U5fo5U6w
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 320C660195;
	Wed, 30 Dec 2026 17:35:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 320C660195
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648506;
	bh=MhIvaT3HLVhI9F0ZaN9v4uhib7gXvz0ifZ/k6OUmB2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=RQR1NPH7QW3gAQJAWEQAiRlCbT77Qr8nFq3Fo6uCFdAzhz8GMoJCeSYsbKpc7QWjX
	 0gRgO1LerHcWDWOfDKKDDCIsmyCnMlklrEO+VlhcRe+ztuK4O9mGhMaZf6gYPGVjAY
	 jA0Yj78Ivpv1uacJemNdDr9jMn8J9OGRx1NV/ZJU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 58E90F8087D; Wed, 30 Dec 2026 17:32:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E7E66F80878;
	Wed, 30 Dec 2026 17:32:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 109BFF80169; Mon, 28 Dec 2026 07:30:06 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439403;
	b=KjrRch9CBA8xawPBTrBZP4289hAs+jvbeOMjDKH4h0p/dVrACq8Y0hnUlvAweVnT8may
	 oNPqgwEH6yEz1p+rCiHo3+Squd8C7S+OhiTltJLNSY3waxL09IchGjJPQe37Y71wfeB/u
	 Vd54Ev5WnZxEyV/R6/yWV+lz/EZYJyp5+UaiSLw138hY7Bs5ugXAaoH2m6vaWSPXMpm6X
	 h0x5V+UKir/zI1FnqR+8KjvA6GASxsqVIyRXDYpcIZzs4bY/BD3qdTmU5ZHaiKA7PHMZr
	 xgEvGq5TpyaquFk2j9iUZ1oJgUtp1JpzsqmdZ4aD5GfCOl46XyejqNHruprvJuV+NHQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439403;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=MhIvaT3HLVhI9F0ZaN9v4uhib7gXvz0ifZ/k6OUmB2Y=;
	b=gpXsndd15nszzogWVsOGYlcKyltfkYoeL+aaoQePY5a/HCcoomL3ZUaYeKuchW1ccwcF
	 R/XOSM1N9d1U/w63kB0DHiNzb+F2W5C7oF2f23FQ7VERvOfsdJz45pfdYyKY2ggAOgAkX
	 upWyvixifQTJSVBmsDnbCaL/Ud/UBfPAhSFpIL12eAj/j0iohhSkfQGtq0ckl9Z2xN8rR
	 4YOdThoIsMVpIQaRN9dOwhc8Utq0g9aPOOJlvw63IHWw7XDO48se+jFVidUMOcLNPddhQ
	 9vGrr/Ic3Q32zYFgdQQdxFe41kqtYMn0s0PN+JzmJluCqqa56zng5KurfvmAgJ8/SkA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=U5fo5U6w;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D8E90F80544
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:30:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D8E90F80544
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=U5fo5U6w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=e9
	+150oAUSpANbU+9N22sFqcrZNNokgFvNUKqWEuzPw=; b=U5fo5U6w9aZsRv5yQ7
	fQ6bF3s1AkbV+xW+iwu+SEzj/g7r9+TXzRjzOwUioAHymgjvU+9XcSD7Xm3kYuzG
	qB7DXgN6cLrGoF6AOxUNV8WqBuImiTv0iVxZDtNn8TAImMTL+4NH74S6qlS0BwOQ
	KiP9jjuz8IDfnuksrafhP+Jg8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCHaRjlATJrOBE5Ng--.11454S2;
	Mon, 28 Dec 2026 14:29:58 +0800 (CST)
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
Subject: [PATCH 8/17] soundwire: qcom: follow PCM sample width on RX and keep
 1-bit PDM on TX
Date: Mon, 28 Dec 2026 14:29:55 +0800
Message-ID: <20261228062955.1870-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgCHaRjlATJrOBE5Ng--.11454S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr17Cr43CFW3JF1UAw13Arb_yoW7Jw1rpa
	1kua9Yv3yUJF10yr13JayFvFZ3C3yIkrW29ryUK34UAw4YyFyYyF1vkFyFyFZ3JFWDWry7
	GF98Zw4UWF13ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-jjgUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wfg5GsyAeftigAA3w
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: MNNTQXIVO3QSZERFS5G3P6UXRC7CQULW
X-Message-ID-Hash: MNNTQXIVO3QSZERFS5G3P6UXRC7CQULW
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:45 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MNNTQXIVO3QSZERFS5G3P6UXRC7CQULW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jiekai He <i@seaslug.moe>

Allow Qualcomm SoundWire RX playback streams to program their negotiated
PCM sample width (16/24/32-bit, 8-192 kHz) instead of clamping to 1-bit
PDM, while preserving 1-bit PDM (bps = 1) and the word_length !=
SWR_INVALID_PARAM guard on capture/TX streams (swr2 WCD9385 AMIC PDM).

Verified on Lenovo Legion Y700 (TB-9707F, SM8250) across 48/96 kHz
24-bit headphone playback and dual-mic 8/48 kHz capture
(records/audio/226, 227, 229, 237, 238).

Signed-off-by: Jiekai He <i@seaslug.moe>
---
 drivers/soundwire/Kconfig      |  1 +
 drivers/soundwire/qcom.c       | 36 +++++++++++++++++++++++++++-------
 sound/soc/codecs/wcd938x-sdw.c |  5 ++++-
 3 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/soundwire/Kconfig b/drivers/soundwire/Kconfig
index 196a7daaa..6de8b2b93 100644
--- a/drivers/soundwire/Kconfig
+++ b/drivers/soundwire/Kconfig
@@ -50,6 +50,7 @@ config SOUNDWIRE_INTEL
 config SOUNDWIRE_QCOM
 	tristate "Qualcomm SoundWire Master driver"
 	imply SLIMBUS
+	select SOUNDWIRE_GENERIC_ALLOCATION
 	depends on SND_SOC
 	help
 	  SoundWire Qualcomm Master driver.
diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index c5e48e8a8..267fcb1cc 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1149,6 +1149,19 @@ static const struct sdw_master_ops qcom_swrm_ops = {
 	.pre_bank_switch = qcom_swrm_pre_bank_switch,
 };
 
+static unsigned int qcom_swrm_port_bps(struct sdw_stream_runtime *stream,
+					 const struct qcom_swrm_port_config *pcfg)
+{
+	/*
+	 * PCM streams must use the negotiated sample width. The DT
+	 * qcom,ports-word-length values are placeholders inherited from
+	 * the PDM use case and would otherwise clamp PCM to that width.
+	 */
+	if (stream->type == SDW_STREAM_PCM && stream->params.bps)
+		return stream->params.bps;
+	return pcfg->word_length + 1;
+}
+
 static int qcom_swrm_compute_params(struct sdw_bus *bus, struct sdw_stream_runtime *stream)
 {
 	struct qcom_swrm_ctrl *ctrl = to_qcom_sdw(bus);
@@ -1166,7 +1179,8 @@ static int qcom_swrm_compute_params(struct sdw_bus *bus, struct sdw_stream_runti
 			p_rt->transport_params.port_num = p_rt->num;
 			if (pcfg->word_length != SWR_INVALID_PARAM) {
 				sdw_fill_port_params(&p_rt->port_params,
-					     p_rt->num,  pcfg->word_length + 1,
+					     p_rt->num,
+					     qcom_swrm_port_bps(stream, pcfg),
 					     SDW_PORT_FLOW_MODE_ISOCH,
 					     SDW_PORT_DATA_MODE_NORMAL);
 			}
@@ -1196,7 +1210,7 @@ static int qcom_swrm_compute_params(struct sdw_bus *bus, struct sdw_stream_runti
 				if (pcfg->word_length != SWR_INVALID_PARAM) {
 					sdw_fill_port_params(&p_rt->port_params,
 						     p_rt->num,
-						     pcfg->word_length + 1,
+						     qcom_swrm_port_bps(stream, pcfg),
 						     SDW_PORT_FLOW_MODE_ISOCH,
 						     SDW_PORT_DATA_MODE_NORMAL);
 				}
@@ -1253,11 +1267,16 @@ static int qcom_swrm_stream_alloc_ports(struct qcom_swrm_ctrl *ctrl,
 	else
 		sconfig.direction = SDW_DATA_DIR_RX;
 
-	/* hw parameters will be ignored as we only support PDM */
+	/*
+	 * ch_count is still taken from the PDM assumption, but the sample
+	 * width must follow the negotiated PCM format: the SoundWire DP
+	 * block length is programmed from stream->params.bps and a fixed
+	 * value truncates 24-bit playback.
+	 */
 	sconfig.ch_count = 1;
 	sconfig.frame_rate = params_rate(params);
 	sconfig.type = stream->type;
-	sconfig.bps = 1;
+	sconfig.bps = (direction == SNDRV_PCM_STREAM_CAPTURE) ? 1 : params_width(params);
 
 	guard(mutex)(&ctrl->port_lock);
 
@@ -1417,9 +1436,12 @@ static int qcom_swrm_register_dais(struct qcom_swrm_ctrl *ctrl)
 			stream = &dais[i].capture;
 
 		stream->channels_min = 1;
-		stream->channels_max = 1;
-		stream->rates = SNDRV_PCM_RATE_48000;
-		stream->formats = SNDRV_PCM_FMTBIT_S16_LE;
+		stream->channels_max = 8;
+		stream->rates = SNDRV_PCM_RATE_8000_192000;
+		stream->formats = SNDRV_PCM_FMTBIT_S16_LE |
+				  SNDRV_PCM_FMTBIT_S24_LE |
+				  SNDRV_PCM_FMTBIT_S24_3LE |
+				  SNDRV_PCM_FMTBIT_S32_LE;
 
 		dais[i].ops = &qcom_swrm_pdm_dai_ops;
 		dais[i].id = i;
diff --git a/sound/soc/codecs/wcd938x-sdw.c b/sound/soc/codecs/wcd938x-sdw.c
index e5ad36841..4901244f7 100644
--- a/sound/soc/codecs/wcd938x-sdw.c
+++ b/sound/soc/codecs/wcd938x-sdw.c
@@ -17,6 +17,7 @@
 #include <linux/regmap.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
+#include <sound/pcm_params.h>
 #include "wcd938x.h"
 #include "wcd-common.h"
 
@@ -105,7 +106,9 @@ int wcd938x_sdw_hw_params(struct wcd938x_sdw_priv *wcd,
 		wcd->active_ports++;
 	}
 
-	wcd->sconfig.bps = 1;
+	/* PCM: follow the negotiated sample width so the SoundWire
+	 * stream config matches the master side. */
+	wcd->sconfig.bps = wcd->is_tx ? 1 : params_width(params);
 	wcd->sconfig.frame_rate =  params_rate(params);
 	if (wcd->is_tx)
 		wcd->sconfig.direction = SDW_DATA_DIR_TX;
-- 
2.43.0

