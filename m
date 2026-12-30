Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9D9606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=gGAWlZ5d;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nO4gMDw/
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2D87C602D3;
	Wed, 30 Dec 2026 17:40:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2D87C602D3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648833;
	bh=CdXZP8hQL1qXGTG2nnneiZULhbuuXcWWUVeZqqcIB+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=gGAWlZ5dmSPdVAg/P3PwwAa/rWFxIfXcA6UogEzcB3GC4DWxjuXBasmX6+h0FOmAI
	 nb0OtT+FdGCd1frP9nvRtyOMLylG5WivUTjUGE/P2rUoq0QZAj3udj/CR/sAv69tOP
	 4vzoYhNSmSYvPqXOnfBvtWvJz7Hj0G/E3Ld2wWj0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 72D30F8987C; Wed, 30 Dec 2026 17:33:03 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1E43AF8069A;
	Wed, 30 Dec 2026 17:33:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 58142F80588; Wed, 30 Dec 2026 09:40:49 +0100 (CET)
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
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798620047;
	b=nRT+VHsJvxEjrsE0KcvyCHbCm/+GLOyahBej7dzOGYGgMaMEORIxcGv7hL/5zFirPzoX
	 yEDBnuFqoARRY1+5/jv7HP5FNpYMZSqvza+GO4sZEP+74B6CWqsBosHX5VzGqFHnK/wZ2
	 Y4fCrlq+HbjsFqs36+hRRg/kgeYcADbqlt/PDZ4NlneKKSi03iHIa66gWIviEdAUz2Peo
	 7BAt1UU5M1NlG708jPI89PO5ukm1oan00uURkM/0E1Ues6QS6Ru+FhRHUuRccy4HaE/X2
	 bie4QREUDOcv5okm0JK9EH7jls2/4JGV0TIPVKrYfDtTQoh97Re3bIJOzZiGxvr811Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798620047;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=CdXZP8hQL1qXGTG2nnneiZULhbuuXcWWUVeZqqcIB+4=;
	b=AFifr6uaHaBKcW/F8LJIgEs4juvtYTir2LByhwBlYi7p9EJImpfkT3/6rH0wZzuQvA69
	 xZ3nsElkvYNK532zy8IiN2djJxMHjYUIP338Avx2fqjgtvwINotblL8OzeFVTD6Jrsy9H
	 zBsGdAAOQMasPj6y11ZB/bBZynXnoZ06u37Yn3s9UR3sR93mUjKEh5A2H68zfZR/afTCM
	 T/86BxSN0+Z/fKCxbVQSSfmF6GPgn603Miy0z5Xbc0966TouNK6Yt9lMzwEw/fOcxmfLo
	 zJSGDWq0W7RKFKWH0dUCz7NK+nV8oy+lZ1P/CTcwTKjffBMN5q+VsVqvrR83e4hRYtw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b="nO4gMDw/";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 63D35F8007E
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:40:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 63D35F8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=nO4gMDw/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=HCIr/ENGkMfg3o/KPqtY9ATwpYsrr/SfaZhINaz+WUc=;
	b=nO4gMDw/pDWkOkl8zNUD13Q1UYEH8tvNShbuZ7TeFWD8c9PREtWAP/iwv9aO4f
	UHPO2n5sjWBlF6Z6PatgaSxnEwUXFbGsX+XasBkWQ5xz/8u/sGo+8f/t31/wtosW
	7X+MMrQSWHHLP3EwX02B5UsgoNmXUbLKPbvOwnc/MZ67g=
Received: from NUCI9.lan (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBn9JeIwzRrIyoIOw--.38538S3;
	Wed, 30 Dec 2026 16:40:42 +0800 (CST)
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
Subject: [PATCH v5 1/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:40:41 +0800
Message-ID: <179862004143.11796.9209166762188058381@163.com>
In-Reply-To: <179862004045.11796.8543406607782416682@163.com>
References: <179862004045.11796.8543406607782416682@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: QCgvCgBn9JeIwzRrIyoIOw--.38538S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr43ur47XF48AFyUuFy7GFg_yoW8tFyxpa
	y0kr42krZ5Jr1rXrnru3W8XF4fJ347GFnxKr42y3yIkr1rGF95XF47C3Wqgr45Kr9rGFW8
	Xw4qv34S9rsxAw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcWrAUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Ar6-ms0w4oYywAA3n
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: S6ZLQRERJDKJ7RQEZC6BJAGDZDAQSG7G
X-Message-ID-Hash: S6ZLQRERJDKJ7RQEZC6BJAGDZDAQSG7G
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:15 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/S6ZLQRERJDKJ7RQEZC6BJAGDZDAQSG7G/>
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
rates/rate_max to 96 kHz. Use SNDRV_PCM_RATE_8000_96000 in both places so
snd_pcm_hw_limit_rates() keeps the 96 kHz ceiling instead of deriving
192 kHz from the mask.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support: 96 kHz S32_LE capture was
recorded to a 768044-byte WAV file. The capture rate mask change was
compile-tested in the Y700 7.3.11 tree; runtime validation of this exact
mask is pending a reboot.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-da=
i.c
index 57cbce2..22418cf 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -92,9 +92,9 @@ static const struct snd_pcm_hardware q6asm_dai_hardware_cap=
ture =3D {
 				SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME),
 	.formats =3D              (SNDRV_PCM_FMTBIT_S16_LE |
 				SNDRV_PCM_FMTBIT_S24_3LE),
-	.rates =3D                SNDRV_PCM_RATE_8000_48000,
+	.rates =3D                SNDRV_PCM_RATE_8000_96000,
 	.rate_min =3D             8000,
-	.rate_max =3D             48000,
+	.rate_max =3D             96000,
 	.channels_min =3D         1,
 	.channels_max =3D         4,
 	.buffer_bytes_max =3D     CAPTURE_MAX_NUM_PERIODS *
@@ -150,15 +150,13 @@ static const struct snd_pcm_hardware q6asm_dai_hardware=
_playback =3D {
 		},							\
 		.capture =3D {						\
 			.stream_name =3D "MultiMedia"#num" Capture",	\
-			.rates =3D (SNDRV_PCM_RATE_8000_48000 |		\
-				  SNDRV_PCM_RATE_12000 |		\
-				  SNDRV_PCM_RATE_24000),		\
+			.rates =3D SNDRV_PCM_RATE_8000_96000,		\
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

