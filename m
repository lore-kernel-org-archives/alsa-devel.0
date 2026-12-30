Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 023AE606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=srGcyzXx;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KbMqXwje
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2E36C60286;
	Wed, 30 Dec 2026 17:39:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2E36C60286
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648765;
	bh=irbz0Y4SIHqdevXatbABmsA8+GFx8ljp7qbH2EPySlI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=srGcyzXxziYMT5zceh2uNDc2rn+IzBRrbSqAc02QhHz3198x3b4m9aUH+DzvUqzaI
	 eghoBXjXVleClNnkW6RJbHNwizlQiZ7z8tnbk+QmPe9AS0wJuEpJBVmKJvinAvAFc0
	 Hol9Z+GRWC0Fj1ngWaAUiT/CRlojk5w8IDeZFFQ4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1C56FF89806; Wed, 30 Dec 2026 17:32:52 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 040A3F89802;
	Wed, 30 Dec 2026 17:32:52 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0E4C2F80095; Wed, 30 Dec 2026 09:18:56 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798618734;
	b=rVSZAtySrLlEP02LL9TX3jI2egwRqcUaswRiYVqopYQP0jve2+GAmOVW8li5/sFhJLr0
	 txv0l9qBTqIn5Z4f+zPL70NOj/PjNIfnHOI1j35FdhNho7VAO55D7qItroOZak1wpDeuq
	 Rr9X9POXlA7j+ePBpNDCztBVblrl8qJSrz4WMvk3YKT0OFyjG5W4hilePEXTP+fGZpZRN
	 iDE4LeGh9UhbmqijlcGI1WUmt6Ut4M0CeDvuAk4DMVhM7PpODY1tl4pISCp2fuVnXkjmm
	 f6/L0lF+J2vEXkjfd5GY5t20DnGN8XaxTGEwDms9F5Egl4UO0mBKn0UhSAqluwZYpeg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798618734;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=irbz0Y4SIHqdevXatbABmsA8+GFx8ljp7qbH2EPySlI=;
	b=kilA0+5FSXhMbkYCD0mVI+spkKkltJJQ4rsHzsoyAdYYNPQtQ20jX5PDswPLw+5OcI/l
	 fLlKE+nMEjBe98eJIFdnHmeEShQNd8AoIP87s7VEYyOZ5Etkqg4EEP28Aem6yacyqM2eu
	 doTqdo24s2LPTN9qFvvYSWdQxFYhcdBvURs9+t14qvUsPUpftgXdWO4DMq1ZoNMjsX32+
	 1HXvBwXAZmWVXUHl8V7I8ilcOWVtTFKkHFE3H/YZv9yIKVlSu36Orutuy4R7ZQcPJGy43
	 u9Sjg/9YbaVnx5+eUk2FqANBH2zBwMNQBHg6pK5NY/CGPaToD856xCu026H3Fhh56Jw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=KbMqXwje;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A5A4FF80524
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:18:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A5A4FF80524
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=KbMqXwje
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=qfN443L9p2dM/FytkaPpUfMbgW77y672c8x2h/yB/xo=;
	b=KbMqXwje2vALFVDkktkFmbIxbpfjQsTxKWf+EUOzRPyKHCmFDbFShvfa084CAn
	L4gZUXr8FM6+gQDJ9JFcj9xEjag8+VxJPjWPa8VAoSZ0rBimXbvPI5Z/BW2+Y7Y7
	oyAuDDqbvdN5ABGQyjIT5dGRWKMXSjyNsiJhOYgULZ1so=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3O3dmvjRrquIFNQ--.63169S3;
	Wed, 30 Dec 2026 16:18:47 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v3 1/2] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:18:47 +0800
Message-ID: <179861872721.9388.5149747350842272482@163.com>
In-Reply-To: <179861872626.9388.4041115127084787641@163.com>
References: <179861872626.9388.4041115127084787641@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCgvCgA3O3dmvjRrquIFNQ--.63169S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw13Gw4UCr18Jr4kGw17ZFb_yoW8Cr4fpa
	y0kr47ur90qryfXr1Du3W8XF4fZayxJF9xKrZrZ3yIyrn8GFn5Xr17Cr1qgr45tFy7GFW8
	Xw4qq34Y9FsxAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcWrAUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wixtWs0vmgwyQAA3X
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 7ZNROHNC4HYMMU6VNPZUE5P6BGBOOONC
X-Message-ID-Hash: 7ZNROHNC4HYMMU6VNPZUE5P6BGBOOONC
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:03 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7ZNROHNC4HYMMU6VNPZUE5P6BGBOOONC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The q6asm capture DAI and snd_pcm_hardware advertised rates up to 48 kHz
while the lpass-tx-macro already supports 96/192 kHz and the WCD938X TX
rate mask includes 96 kHz. Raise both the DAI capture rates and the
snd_pcm_hardware rates/rate_max so PipeWire/WirePlumber can use the
default 96 kHz/24-bit target for recording. The component hardware still
caps capture at 96 kHz.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-da=
i.c
index 57cbce2..fd87bf4 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -92,9 +92,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_cap=
ture =3D {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S24_3LE),
-	.rates =3D                SNDRV_PCM_RATE_8000_48000,
+	.rates =3D                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =3D             8000,
-	.rate_max =3D             48000,
+	.rate_max =3D             96000,
 	.channels_min =3D         1,
 	.channels_max =3D         4,
 	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
@@ -152,7 +152,11 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_=
playback =3D {
 			.stream_name =3D "MultiMedia"#num" Capture",	\
 			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
 				  SNDRV_PCM_RATE_12000 |		\
-				  SNDRV_PCM_RATE_24000),		\
+				  SNDRV_PCM_RATE_24000 |		\
+				  SNDRV_PCM_RATE_88200 |		\
+				  SNDRV_PCM_RATE_96000 |		\
+				  SNDRV_PCM_RATE_176400 |		\
+				  SNDRV_PCM_RATE_192000),		\
 			.formats =3D (SNDRV_PCM_FMTBIT_S16_LE |		\
 				    SNDRV_PCM_FMTBIT_S24_3LE),		\
 			.channels_min =3D 1,				\
--=20
2.56.0.windows.1

