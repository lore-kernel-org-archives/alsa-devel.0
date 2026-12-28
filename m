Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3603A606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DNknt3cz;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ezbYVZ0K
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A6BF660204;
	Wed, 30 Dec 2026 17:37:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A6BF660204
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648670;
	bh=Ajuo1NbdJNNgFFnFSWpbdGetqO192UwBniyYL/eywwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=DNknt3cz5RicnBc0N/Q7MBKz8VVS7ZK93Xpq0EqfEHoj88Tb3oZEdRueUMKpAIEKO
	 llq1sRpsNIQhtNJXM6M7awBwm6G5eBt0qhpnUS/dio8tRaHFnXEQHnMD/jCH/O8h1P
	 UtgtaloFjuGoYHUZBsM8VM8Kol1sgbPbtOcEqZ3I=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B21DCF8975E; Wed, 30 Dec 2026 17:32:36 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 85358F89761;
	Wed, 30 Dec 2026 17:32:36 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E4C0AF80538; Mon, 28 Dec 2026 17:14:56 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798474496;
	b=G8uw5ScSrl97VY4yxwQENS9AkxUYmSKNYLgYQTofhhHPyiIEM43zQDGJxDWlXT6nA+IM
	 n762L3YMXNO0s7v38UBETtS7CctAEOpt3pf50WsKQOeTkabSKV8ONLoxKub5JDqY9r+e/
	 cOdgEZNidWlRWMdysVZW6EL50twRB1idGUZ17jiVtSkQ8FVKBrQs0/QV8eouzOZido2Cu
	 611uBvTWHWAxH+kAuegy7tsCzOJ2ZB3LGzLNbPRyD+2ayn661w8N4fpyP8m8jouCxsiPB
	 VwBsAI4Y7iGE4PR9FnyNjMqNWyT6bEDVW4+1rkd8K/sRxnvEoYc7YLBS0EwUe1R18PQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798474496;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Ajuo1NbdJNNgFFnFSWpbdGetqO192UwBniyYL/eywwU=;
	b=NPsZ081DAzPXAS6nREDpS2BNr7/3N+zdTPDGJpjRqX/nFFzjNWDEoioTIJMTUvvrxlHn
	 Uu87j4lVdm3jHJgmUz7bev56KAEYTtJ3sZ+Okh0nU/hNTZNZS6O+I8yxgEOqrE94g24YU
	 1HLeHtuPQ1XMciqlrrW774oCN+MFlEsR/Ze85Bjo4OAhrO1JNqHdzX2zGt36mxu5GkF9T
	 TvAZBcCSKxjwa4C/WGEQyN+7XA+FVqVOrKzl9BsLB+ODKsMyH35Ulyc7FqgK0T9ytPRpb
	 YKSUm/IIN7EmvnjumPS4tq3XNf0Crhozcv3VTfv8egY2gWi7lWver1ImG/0pgjpfG2A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=ezbYVZ0K;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A0537F80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 17:14:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A0537F80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=ezbYVZ0K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/B
	/UEMNX90iqebqjDKk6fC9omFPMqic5BIr9hIjFGmw=; b=ezbYVZ0KHVJyBorWVm
	vXBNQWWRE9C6T42ykuwEJuLCS7bO5botmpAhvBfGUidEYQst8fNmjZkGhXPXNi5K
	gE0MIxoobJlIuNmyLz7DlUG2yheWA3xHNyJ5EKVmCyO5eBjZTmnSB5TBnBmkqo+X
	tWugomLg3TG+SjPJL+iOmkF9Q=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD332v6ijJrb5dZSQ--.13474S2;
	Tue, 29 Dec 2026 00:14:51 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] ASoC: qcom: q6asm: expose MSB-aligned 24-bit capture
 as S32_LE
Date: Tue, 29 Dec 2026 00:14:49 +0800
Message-ID: <20261228161449.5038-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-03-audio-cover-20261228@163.com>
References: <river-v2-03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD332v6ijJrb5dZSQ--.13474S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr47Cr4fCFWDAF1xCr47XFb_yoW5CrWDpa
	97WwsrKryrAFyfAF1UGr48WF1fA3y8AF9xKr1DZ340yw1YkF95XF12kr1qgr45K3y5GrWx
	XrsFq3yrurs3G37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_3kZUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BtITGsyivtW4wAA3u
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: YJTJBJ6OAPFATMBDR547CNTLT5RMKO2X
X-Message-ID-Hash: YJTJBJ6OAPFATMBDR547CNTLT5RMKO2X
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:01 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YJTJBJ6OAPFATMBDR547CNTLT5RMKO2X/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The ADSP linear-PCM capture with bits_per_sample=24 writes each 24-bit
sample MSB-aligned in a 32-bit word (low 8 bits zero).  ALSA S24_LE
expects the valid bits in the low 24 bits, so requesting S24_LE produces
8-bit-shifted samples - the q6asm capture S24_LE misalignment that forced
WirePlumber to pin the microphone at S16LE.

Offer S32_LE instead of S24_LE for capture.  q6asm_dai_hw_params() already
maps S32_LE to bits_per_sample=24, and q6afe TX CODEC DMA port only
accepts 16/24-bit widths (bit_width=32 is rejected by the AFE with
-EINVAL), so pass 24 valid bits in q6dma_hw_params() for S32_LE capture.
The ALSA buffer is then a normal signed 32-bit word carrying 24 valid
bits: 24-bit ADC resolution in a 32-bit container.

Verified on Lenovo Legion Y700 (TB-9707F, SM8250), kernel build #62:
PipeWire with audio.format=S32LE on the microphone shows S32_LE in
hw_params and captures 24-bit data.
Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 sound/soc/qcom/qdsp6/q6afe-dai.c | 13 ++++++++++++-
 sound/soc/qcom/qdsp6/q6asm-dai.c |  4 ++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ce7e9ebcd..c6348ac5a 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -484,7 +484,18 @@ static int q6dma_hw_params(struct snd_pcm_substream *substream,
 	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
 	struct q6afe_cdc_dma_cfg *cfg = &dai_data->port_config[dai->id].dma_cfg;
 
-	cfg->bit_width = params_width(params);
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE &&
+	    params_width(params) == 32) {
+		/*
+		 * S32_LE capture means 24 valid bits in a 32-bit container:
+		 * q6asm-dai configures ASM with bits_per_sample=24. The TX
+		 * CODEC DMA port rejects bit_width 32 (AFE returns EINVAL),
+		 * so tell AFE the same 24 valid bits it gets for S24_LE.
+		 */
+		cfg->bit_width = 24;
+	} else {
+		cfg->bit_width = params_width(params);
+	}
 	cfg->sample_rate = params_rate(params);
 	cfg->num_channels = params_channels(params);
 
diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 2055a7b36..44a047f82 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -97,7 +97,7 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_capture = {
 				SNDRV_PCM_INFO_INTERLEAVED |
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =              (SNDRV_PCM_FMTBIT_S16_LE |
-				SNDRV_PCM_FMTBIT_S24_LE),
+				SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -166,7 +166,7 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_playback = {
 				  SNDRV_PCM_RATE_176400 |		\
 				  SNDRV_PCM_RATE_192000),		\
 			.formats = (SNDRV_PCM_FMTBIT_S16_LE |		\
-				    SNDRV_PCM_FMTBIT_S24_LE),		\
+				    SNDRV_PCM_FMTBIT_S32_LE),		\
 			.channels_min = 1,				\
 			.channels_max = 4,				\
 			.rate_min =     8000,				\
-- 
2.43.0

