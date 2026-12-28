Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E3D606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Wob3QNIq;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CJEUPoiR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9414E60248;
	Wed, 30 Dec 2026 17:35:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9414E60248
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648526;
	bh=7KnOVb+bRtieZm15gIMPfZz2KZ+YOMWpi8tTp4ezS+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Wob3QNIqT2jjbdLLFtZ3O6TOPL1WeGwSIZxdz3uGsA8nG6/ji+/4ShcDapwul5ZjG
	 au8jR6t1rPvaMn/RUL0H0p5vzwLcTDsk6qps4vEvBE/5wjwcXr7K3xiZdyoUu9VzyC
	 JLxc5nmo14toDReKJ2rbYl7hP3rYrlkNqeNQF7fE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0E2B7F80C1B; Wed, 30 Dec 2026 17:32:11 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id CDB0CF80C18;
	Wed, 30 Dec 2026 17:32:10 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 45341F80538; Mon, 28 Dec 2026 07:30:11 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439407;
	b=SKV7xdVSLyrx5OsfYTXRLla13VLdY4nfXUemlvsr7rpDj+IM7Y7ZzDkSC1nX/l63jgdf
	 sao77Naoj0/tFFpGLyThc+hL09h8BURywvi7cfUnzkEAxBvwTQOVa/OTsdCroVhD8EA/P
	 nEnL8IRu/sieWSHKQDzj7f5f9sGEOWz8Lt+S5vSszTmeOkZUZmSMdPbRH+9cpCTZyYta7
	 cH5KcpG+s+mnIoZc8fNLO+MV7D3bxaUtw+E8CdMszue1JuPOjQUW5NkXt6VqNmHla6ces
	 ngXgablxmBPGggDyqoEHJMV2v0XP732si6n2xEBxGbEd1QVhniBhPUfRXHC/Ox2OGuw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439407;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=7KnOVb+bRtieZm15gIMPfZz2KZ+YOMWpi8tTp4ezS+8=;
	b=Xg7pZ3TztkfACe8XERNahSQnIdStovvc4KYkny7B7AboH8xDxIBJaGgvr14tiXWT3f7W
	 KL4QrKkTPvk1ysWRES7vm7e1v3rK/MrC2a7kMMTnqJX+C54Jy0Ohe4yVGiS2PXj9TQg6g
	 T7ZSYvMdbxl3w8dE7zMjl6jSM5Cjy8jy4uWb8LO45K30CZt6iXhXslLdF5/aMpxglnC58
	 3EOTHE7hGcAu9ntwp+4djTvhJUZN3196QiK4n1QGl1sLO3iwsA84Eua4eJ+D7Q9DpCdw0
	 UmKc0XI6sy7o6xe5k1a3y1k+XkfGg00frEY32wl4HBdGahlwGDdRQskEa37CgRNywHw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=CJEUPoiR;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 36FA0F8003C
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:30:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 36FA0F8003C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=CJEUPoiR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=P0
	HY0rkuUge+pDmxldgh1pJ4KTw5lmWJ/MEHDMe9V8U=; b=CJEUPoiR/rzdA7aSlF
	QV0m3FfAW+DED2sA823MXxZbRjgKSmvypdrFRAIO/YNBWzF0UIPnXiw0OBKu6Meu
	5qgc3W6R4iVjUCAll6LmEGQCgS0s+xn/FvX1mYsXYOzMhVhqBoAjF3A1zSD621P3
	Kj8BuN0zfVBBK18qHwShjepNs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wDXPzbnATJraJwgTA--.48857S2;
	Mon, 28 Dec 2026 14:30:00 +0800 (CST)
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
Subject: [PATCH 9/17] ASoC: qcom: q6asm: send V3 PCM format block and support
 24/32-bit containers
Date: Mon, 28 Dec 2026 14:29:57 +0800
Message-ID: <20261228062957.1884-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXPzbnATJraJwgTA--.48857S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JFy5Wryftw1xuFy7WF4kZwb_yoWxArWkpw
	1jvwsIgryrZryfXw1DCw1rWF4fJw1vyF9rGwsrZ3y8Crn09F90qFy7KrnI9F4rKrW3GrWf
	Xa1qq3yY9ws3J37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jpxRhUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Anh5WsyAekjQQAA3y
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: B73U5WDFFGD5UL5RTVQQZSXUERTZHZ3T
X-Message-ID-Hash: B73U5WDFFGD5UL5RTVQQZSXUERTZHZ3T
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:46 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/B73U5WDFFGD5UL5RTVQQZSXUERTZHZ3T/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jiekai He <i@seaslug.moe>

Switch linear PCM media format block to ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V3
and pass sample_word_size (container width) alongside bits_per_sample so
S24_LE (24-in-32), S24_3LE (24-in-24), and S32_LE (mapped to 24 valid bits
in 32-bit container) play cleanly through ADSP ASM.

Verified on Lenovo Legion Y700 (TB-9707F, SM8250)
(records/audio/228, 229, 237-240).

Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 40 ++++++++++++++++++++++++++++----
 sound/soc/qcom/qdsp6/q6asm.c     |  8 ++++---
 sound/soc/qcom/qdsp6/q6asm.h     |  2 +-
 3 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 2866fcf00..2055a7b36 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -63,6 +63,13 @@ struct q6asm_dai_rtd {
 	uint64_t bytes_received;
 	uint64_t copied_total;
 	uint16_t bits_per_sample;
+	/*
+	 * Container width, not the valid-bit count: S24_LE is 24 valid bits in a
+	 * 32-bit word, and the DSP needs to be told 32 or it walks the buffer with
+	 * a 3-byte stride.  history.md 9.196, and the audioreach fix
+	 * "use a 32-bit container for S24_LE PCM" on linux-kernel 2026/11/15/610.
+	 */
+	uint16_t container_bits;
 	snd_pcm_uframes_t queue_ptr;
 	uint16_t source; /* Encoding source bit mask */
 	struct audio_client *audio_client;
@@ -113,7 +120,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_playback = {
 				SNDRV_PCM_INFO_INTERLEAVED |
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =              (SNDRV_PCM_FMTBIT_S16_LE |
-				SNDRV_PCM_FMTBIT_S24_LE),
+				SNDRV_PCM_FMTBIT_S24_LE |
+				SNDRV_PCM_FMTBIT_S24_3LE |
+				SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -139,7 +148,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_playback = {
 				  SNDRV_PCM_RATE_176400 |		\
 				  SNDRV_PCM_RATE_192000),		\
 			.formats = (SNDRV_PCM_FMTBIT_S16_LE |		\
-					SNDRV_PCM_FMTBIT_S24_LE),	\
+					SNDRV_PCM_FMTBIT_S24_LE |	\
+					SNDRV_PCM_FMTBIT_S24_3LE |	\
+					SNDRV_PCM_FMTBIT_S32_LE),	\
 			.channels_min = 1,				\
 			.channels_max = 8,				\
 			.rate_min =     8000,				\
@@ -149,13 +160,17 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_playback = {
 			.stream_name = "MultiMedia"#num" Capture",	\
 			.rates = (SNDRV_PCM_RATE_8000_48000 |		\
 				  SNDRV_PCM_RATE_12000 |		\
-				  SNDRV_PCM_RATE_24000),		\
+				  SNDRV_PCM_RATE_24000 |		\
+				  SNDRV_PCM_RATE_88200 |		\
+				  SNDRV_PCM_RATE_96000 |		\
+				  SNDRV_PCM_RATE_176400 |		\
+				  SNDRV_PCM_RATE_192000),		\
 			.formats = (SNDRV_PCM_FMTBIT_S16_LE |		\
 				    SNDRV_PCM_FMTBIT_S24_LE),		\
 			.channels_min = 1,				\
 			.channels_max = 4,				\
 			.rate_min =     8000,				\
-			.rate_max =	48000,				\
+			.rate_max =	192000,				\
 		},							\
 		.name = "MultiMedia"#num,				\
 		.id = MSM_FRONTEND_DAI_MULTIMEDIA##num,			\
@@ -284,7 +299,7 @@ static int q6asm_dai_prepare(struct snd_soc_component *component,
 		ret = q6asm_media_format_block_multi_ch_pcm(
 				prtd->audio_client, prtd->stream_id,
 				runtime->rate, runtime->channels, NULL,
-				prtd->bits_per_sample);
+				prtd->bits_per_sample, prtd->container_bits);
 	} else if (substream->stream == SNDRV_PCM_STREAM_CAPTURE) {
 		ret = q6asm_enc_cfg_blk_pcm_format_support(prtd->audio_client,
 							   prtd->stream_id,
@@ -509,10 +524,25 @@ static int q6asm_dai_hw_params(struct snd_soc_component *component,
 		prtd->bits_per_sample = 16;
 		break;
 	case SNDRV_PCM_FORMAT_S24_LE:
+	case SNDRV_PCM_FORMAT_S24_3LE:
+		prtd->bits_per_sample = 24;
+		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		/*
+		 * The ADSP ASM rejects bits_per_sample = 32 ("DSP returned
+		 * error[9]"), so a 32-bit container is described to it as 24
+		 * valid bits while the container width still comes from
+		 * params_physical_width().
+		 */
 		prtd->bits_per_sample = 24;
 		break;
 	}
 
+	/* S24_LE -> 32, S16_LE -> 16.  This is what the DSP gets as
+	 * sample_word_size; bits_per_sample stays the valid-bit count.
+	 */
+	prtd->container_bits = params_physical_width(params);
+
 	return 0;
 }
 
diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index 8dde9a3b9..9bd59db6b 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -40,6 +40,7 @@
 #define ASM_PARAM_ID_ENCDEC_ENC_CFG_BLK_V2	0x00010DA3
 #define ASM_SESSION_CMD_RUN_V2			0x00010DAA
 #define ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V2	0x00010DA5
+#define ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V3	0x00010DDC
 #define ASM_MEDIA_FMT_MP3			0x00010BE9
 #define ASM_MEDIA_FMT_FLAC			0x00010C16
 #define ASM_MEDIA_FMT_WMA_V9			0x00010DA8
@@ -95,7 +96,7 @@ struct asm_multi_channel_pcm_fmt_blk_v2 {
 	u16 bits_per_sample;
 	u32 sample_rate;
 	u16 is_signed;
-	u16 reserved;
+	u16 sample_word_size;
 	u8 channel_mapping[PCM_MAX_NUM_CHANNEL];
 } __packed;
 
@@ -955,7 +956,7 @@ int q6asm_open_write(struct audio_client *ac, uint32_t stream_id,
 		open->dec_fmt_id = ASM_MEDIA_FMT_MP3;
 		break;
 	case FORMAT_LINEAR_PCM:
-		open->dec_fmt_id = ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V2;
+		open->dec_fmt_id = ASM_MEDIA_FMT_MULTI_CHANNEL_PCM_V3;
 		break;
 	case SND_AUDIOCODEC_FLAC:
 		open->dec_fmt_id = ASM_MEDIA_FMT_FLAC;
@@ -1085,7 +1086,7 @@ int q6asm_media_format_block_multi_ch_pcm(struct audio_client *ac,
 					  uint32_t stream_id,
 					  uint32_t rate, uint32_t channels,
 					  u8 channel_map[PCM_MAX_NUM_CHANNEL],
-					  uint16_t bits_per_sample)
+					  uint16_t bits_per_sample, uint16_t sample_word_size)
 {
 	struct asm_multi_channel_pcm_fmt_blk_v2 *fmt;
 	struct apr_pkt *pkt;
@@ -1107,6 +1108,7 @@ int q6asm_media_format_block_multi_ch_pcm(struct audio_client *ac,
 	fmt->bits_per_sample = bits_per_sample;
 	fmt->sample_rate = rate;
 	fmt->is_signed = 1;
+	fmt->sample_word_size = sample_word_size;
 
 	channel_mapping = fmt->channel_mapping;
 
diff --git a/sound/soc/qcom/qdsp6/q6asm.h b/sound/soc/qcom/qdsp6/q6asm.h
index 6fafda5bd..bc57140ae 100644
--- a/sound/soc/qcom/qdsp6/q6asm.h
+++ b/sound/soc/qcom/qdsp6/q6asm.h
@@ -114,7 +114,7 @@ int q6asm_media_format_block_multi_ch_pcm(struct audio_client *ac,
 					  uint32_t stream_id,
 					  uint32_t rate, uint32_t channels,
 					  u8 channel_map[PCM_MAX_NUM_CHANNEL],
-					  uint16_t bits_per_sample);
+					  uint16_t bits_per_sample, uint16_t sample_word_size);
 int q6asm_stream_media_format_block_flac(struct audio_client *ac,
 					 uint32_t stream_id,
 					 struct q6asm_flac_cfg *cfg);
-- 
2.43.0

