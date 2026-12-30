Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BD0606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=eoUnmdNL;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HThMeI2A
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 609D2602CC;
	Wed, 30 Dec 2026 17:41:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 609D2602CC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648882;
	bh=Tw+J81Vx+U9JNQY0JezUGiifxX8kKa6cPf+GO1RS5Ro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=eoUnmdNLzq/b0zTR+pZ7Ql/Gb8CiDTKZ5GK3xBJpDE6ZLuvWnrl1Ko0S1zj1gdk07
	 PMP9T4h1nzvmkxPZCD3K26sUN/pC8UJtV6C1RMaJt+AlBJjtJScAVTTLEzlSZAddJJ
	 5L/YmsUadRkrQp95EIUJUZLib+YOmwDq8uuJrgww=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 336D5F898D3; Wed, 30 Dec 2026 17:33:11 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E9958F898D4;
	Wed, 30 Dec 2026 17:33:10 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 76AB5F80510; Wed, 30 Dec 2026 09:56:13 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798620972;
	b=ZYO6DbSiahY5tP32QEOxuCph7SeWSh4bwT4NRFfF3lvPMCa7pazKGi95neKgJqHCz+r0
	 tQnVIr9M/g1Fxijyc0k13yZ0Ak+QWHPdB53WyX+O2qZHn8vJosEeBUwVsVR0Qxj+tk/Qj
	 cJMtYWUTrsV0l1htfqdlNe7Z28Fh0cafOi7PelLes/js87YjXlvjzs0NgjH66oX+hFKA1
	 9JqjMWIRLekglgK/8zh6nX10WWkIXoAoVCDveT9y1t+Xd5oEVH5PGrNyLaojKUutjoM8d
	 qWIa1LVM/6fl6Rrm0aDcy5xEXdtnD8bqsg7wNCFQibc05t3qSGGPn4BlA/WbllG3rHw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798620972;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Tw+J81Vx+U9JNQY0JezUGiifxX8kKa6cPf+GO1RS5Ro=;
	b=RqI7KBuXJLtvkHPLByjNlwPIQfEm7t+9JWw7UXRiKR9R+wYqxAXaB2yYcFr9GRUxJG/U
	 sr/c+qloEjduHieerGHYorI3PdohzFq+ORlLDpctmLIEjM2VHQhOoixkkeZzu2QHlqdr8
	 DEJleIGi34El/1cj2JSdC3x2ltYvnQwIlgOQ5tinoq94ufAsDsqyX54nv/c7y0ptV/z3m
	 BUhArYGbU7pqnzYoZ+QstcJxdZITM5j9DNRTz/NsObOCXadRQIgyFD5xHXsu2e35dbIDh
	 IrphJpif8sbYxGaBM4ZaKRg0yifRK+BuK2prH5jbUM4SvVrIsPI/Kc/Gw7KUurOVLBQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=HThMeI2A;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EC03EF80524
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:56:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EC03EF80524
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=HThMeI2A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=hKv8GipSqm/bmwe2zjTgwdJJAQa2OsCuEmJ0wPM34Yg=;
	b=HThMeI2AKYqPFf8D1XRdyPg9TboBLVP3MQM1eyMDfP3pC5aUSWZp2pOkGmuyIg
	BdHKfZNbU95+5u7+4QIMYq3s9LwHm/NFC23ibyjbxtR5uAAJx5cDWN9/zV5T5hu2
	EuiCIDH62BbUOPmVgV7KnOpaojQf5mmQURu5v3Rlfzb6c=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id
 _____wD3nxIkxzRreYCaRQ--.29103S3;
	Wed, 30 Dec 2026 16:56:06 +0800 (CST)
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
Subject: [PATCH v6 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:56:06 +0800
Message-ID: <179862096610.3992.11918646143100123953@163.com>
In-Reply-To: <179862096512.3992.3158524164715507640@163.com>
References: <179862096512.3992.3158524164715507640@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3nxIkxzRreYCaRQ--.29103S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4UKF4xtF1kJrWftry7Jrb_yoW5XF4rpa
	y0krsrCr95Jr1fXrnru3W0qFs3AayxJF9xKrsFk3yIkr15JFn8Xr47A3WvgF45Kr9rGFy8
	Xw4qv34S9FsxA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcWrAUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wfi5ms0xye6owAA3O
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 2AAX6MM2PYOC4CLHRM2EYTDDATVQJ2PW
X-Message-ID-Hash: 2AAX6MM2PYOC4CLHRM2EYTDDATVQJ2PW
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:16 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/2AAX6MM2PYOC4CLHRM2EYTDDATVQJ2PW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The q6asm capture snd_pcm_hardware and Q6ASM_FEDAI_DRIVER capture DAI
advertise only rates up to 48 kHz, while the lpass-tx-macro already
supports 96 kHz and the WCD938X TX rate mask includes 96 kHz. This
prevents PipeWire/WirePlumber from using the default 96 kHz/24-bit
capture target.

Raise the capture snd_pcm_hardware rates/rate_max and the capture DAI
rates/rate_max to 96 kHz. Keep the existing 12 kHz and 24 kHz capture
rates and do not add 64 kHz, which is not supported by the Q6ASM
playback/compress capabilities. The 96 kHz ceiling is kept in both
rate_max fields.

The 4096-byte capture period cap is unchanged. It still allows 10 ms
periods for 96 kHz stereo S16_LE capture; 96 kHz stereo S24_3LE is limited
to 5 ms periods. Raising CAPTURE_MAX_PERIOD_SIZE would change capture
buffer sizing for all rates and is left as a separate change.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: 96 kHz stereo S16_LE capture
was recorded to a 384044-byte WAV file. The capture rate mask change was
compile-tested in the Y700 7.3.11 tree; runtime validation of this exact
mask is pending a reboot.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-da=
i.c
index 57cbce2..ff98047 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -92,9 +92,13 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_ca=
pture =3D {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S24_3LE),
-	.rates =3D                SNDRV_PCM_RATE_8000_48000,
+	.rates =3D                (SNDRV_PCM_RATE_8000_48000 |
+				 SNDRV_PCM_RATE_12000 |
+				 SNDRV_PCM_RATE_24000 |
+				 SNDRV_PCM_RATE_88200 |
+				 SNDRV_PCM_RATE_96000),
 	.rate_min =3D             8000,
-	.rate_max =3D             48000,
+	.rate_max =3D             96000,
 	.channels_min =3D         1,
 	.channels_max =3D         4,
 	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
@@ -152,13 +156,15 @@ static const struct snd_pcm_hardware q6asm_dai_hardware=
_playback =3D {
 			.stream_name =3D "MultiMedia"#num" Capture",	\
 			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
 				  SNDRV_PCM_RATE_12000 |		\
-				  SNDRV_PCM_RATE_24000),		\
+				  SNDRV_PCM_RATE_24000 |		\
+				  SNDRV_PCM_RATE_88200 |		\
+				  SNDRV_PCM_RATE_96000),		\
 			.formats =3D (SNDRV_PCM_FMTBIT_S16_LE |		\
 				    SNDRV_PCM_FMTBIT_S24_3LE),		\
 			.channels_min =3D 1,				\
 			.channels_max =3D 4,				\
 			.rate_min =3D     8000,				\
-			.rate_max =3D	48000,				\
+			.rate_max =3D	96000,				\
 		},							\
 		.name =3D "MultiMedia"#num,				\
 		.id =3D MSM_FRONTEND_DAI_MULTIMEDIA##num,			\
--=20
2.43.0

